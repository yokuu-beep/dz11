SELECT order_id, customer_id, order_date, order_total
ROW NUMBER() OVER (
    PARTITION BY customer_id
    ORDER BY order_total DESC 
) AS order_rank
FROM OE.ORDERS;