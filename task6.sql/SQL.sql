SQL> CREATE TABLE online_sales (
  2      order_id NUMBER,
  3      order_date DATE,
  4      amount NUMBER,
  5      product_id NUMBER
  6  );

Table created.

SQL> INSERT INTO online_sales VALUES (1, DATE '2024-01-15', 500, 101);

1 row created.

SQL> INSERT INTO online_sales VALUES (2, DATE '2024-01-20', 300, 102);

1 row created.

SQL> INSERT INTO online_sales VALUES (3, DATE '2024-02-10', 700, 103);

1 row created.

SQL> INSERT INTO online_sales VALUES (4, DATE '2024-02-15', 200, 104);

1 row created.

SQL> INSERT INTO online_sales VALUES (5, DATE '2024-03-05', 900, 105);

1 row created.

SQL> 
SQL> COMMIT;

Commit complete.

SQL> SELECT * FROM online_sales;

  ORDER_ID ORDER_DAT     AMOUNT PRODUCT_ID
---------- --------- ---------- ----------
         1 15-JAN-24        500        101
         2 20-JAN-24        300        102
         3 10-FEB-24        700        103
         4 15-FEB-24        200        104
         5 05-MAR-24        900        105


QL> SELECT 
 2      order_id,
 3      order_date,
 4      EXTRACT(YEAR FROM order_date) AS year,
 5      EXTRACT(MONTH FROM order_date) AS month
 6  FROM online_sales;

 ORDER_ID ORDER_DAT       YEAR      MONTH
--------- --------- ---------- ----------
        1 15-JAN-24       2024          1
        2 20-JAN-24       2024          1
        3 10-FEB-24       2024          2
        4 15-FEB-24       2024          2
        5 05-MAR-24       2024          3

QL> SELECT SUM(amount) AS total_revenue
 2  FROM online_sales;

OTAL_REVENUE
------------
        2600

QL> SELECT COUNT(DISTINCT order_id) AS total_orders
 2  FROM online_sales;

OTAL_ORDERS
-----------
          5

QL> SELECT 
 2      EXTRACT(YEAR FROM order_date) AS year,
 3      EXTRACT(MONTH FROM order_date) AS month,
 4      SUM(amount) AS total_revenue,
 5      COUNT(DISTINCT order_id) AS total_orders
 6  FROM online_sales
 7  GROUP BY 
 8      EXTRACT(YEAR FROM order_date),
 9      EXTRACT(MONTH FROM order_date)
10  ORDER BY 
11      EXTRACT(YEAR FROM order_date),
12      EXTRACT(MONTH FROM order_date);

     YEAR      MONTH TOTAL_REVENUE TOTAL_ORDERS
--------- ---------- ------------- ------------
     2024          1           800            2
     2024          2           900            2
     2024          3           900            1



SQL> SELECT * FROM (
  2      SELECT 
  3          EXTRACT(YEAR FROM order_date) AS year,
  4          EXTRACT(MONTH FROM order_date) AS month,
  5          SUM(amount) AS total_revenue
  6      FROM online_sales
  7      GROUP BY 
  8          EXTRACT(YEAR FROM order_date),
  9          EXTRACT(MONTH FROM order_date)
 10      ORDER BY total_revenue DESC
 11  )
 12  WHERE ROWNUM <= 3;

      YEAR      MONTH TOTAL_REVENUE
---------- ---------- -------------
      2024          2           900
      2024          3           900
      2024          1           800

SQL> SPOOL result.txt
SQL> SELECT 
  2      EXTRACT(YEAR FROM order_date) AS year,
  3      EXTRACT(MONTH FROM order_date) AS month,
  4      SUM(amount) AS total_revenue,
  5      COUNT(DISTINCT order_id) AS total_orders
  6  FROM online_sales
  7  GROUP BY 
  8      EXTRACT(YEAR FROM order_date),
  9      EXTRACT(MONTH FROM order_date)
 10  ORDER BY 
 11      EXTRACT(YEAR FROM order_date),
 12      EXTRACT(MONTH FROM order_date);

      YEAR      MONTH TOTAL_REVENUE TOTAL_ORDERS
---------- ---------- ------------- ------------
      2024          1           800            2
      2024          2           900            2
      2024          3           900            1




SQL> SELECT * FROM (
  2      SELECT 
  3          EXTRACT(YEAR FROM order_date) AS year,
  4          EXTRACT(MONTH FROM order_date) AS month,
  5          SUM(amount) AS total_revenue
  6      FROM online_sales
  7      GROUP BY 
  8          EXTRACT(YEAR FROM order_date),
  9          EXTRACT(MONTH FROM order_date)
 10      ORDER BY total_revenue DESC
 11  )
 12  WHERE ROWNUM <= 3;

      YEAR      MONTH TOTAL_REVENUE
---------- ---------- -------------
      2024          2           900
      2024          3           900
      2024          1           800

SQL> SPOOL result.txt
SQL> SELECT 
  2      EXTRACT(YEAR FROM order_date) AS year,
  3      EXTRACT(MONTH FROM order_date) AS month,
  4      SUM(amount) AS total_revenue,
  5      COUNT(DISTINCT order_id) AS total_orders
  6  FROM online_sales
  7  GROUP BY 
  8      EXTRACT(YEAR FROM order_date),
  9      EXTRACT(MONTH FROM order_date)
 10  ORDER BY 
 11      EXTRACT(YEAR FROM order_date),
 12      EXTRACT(MONTH FROM order_date);


      YEAR      MONTH TOTAL_REVENUE TOTAL_ORDERS
---------- ---------- ------------- ------------
      2024          1           800            2
      2024          2           900            2
      2024          3           900            1


SQL> SPOOL OFF
