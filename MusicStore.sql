USE musicsales;

# 1 Senior Employee
SELECT 
first_name,last_name ,levels FROM
employee 
ORDER BY  levels DESC;

# 2 
SELECT country ,COUNT(invoice_id) FROM customer JOIN invoice 
ON customer.customer_id = invoice.customer_id
GROUP BY country
ORDER BY COUNT(invoice_id) DESC;

#3
SELECT DISTINCT(total) FROM invoice ORDER BY total DESC LIMIT 3;

#4 
SELECT city ,SUM(total) AS total_invoice  FROM 
customer JOIN invoice
ON customer.customer_id = invoice.customer_id
 GROUP BY city 
ORDER BY SUM(total) DESC LIMIT 1  ;

#5 
SELECT  first_name ,last_name ,SUM(total) as total_invoice FROM 
customer JOIN invoice 
ON customer.customer_id = invoice.customer_id
GROUP BY   first_name ,last_name 
ORDER BY total_invoice DESC ;

#M 1 
SELECT distinct customer.email ,customer.first_name ,customer.last_name ,genre.name
FROM customer 
JOIN invoice ON customer.customer_id = invoice.customer_id
JOIN invoice_line ON invoice.invoice_id =invoice_line.invoice_id
JOIN track ON invoice_line.track_id =track.track_id
JOIN genre ON track.genre_id =genre.genre_id
WHERE genre.name ='Rock'
ORDER BY customer.email ;

# M2

SELECT 
artist.name,COUNT(track_id)
FROM 
artist 
JOIN album2 ON artist.artist_id =album2.artist_id
JOIN track ON album2.album_id = track.album_id 
JOIN genre ON  track.genre_id = genre.genre_id
WHERE genre.name ="Rock"
GROUP BY artist.name,genre.genre_id
ORDER BY 
COUNT(track_id)
DESC LIMIT 10;

#M3

SELECT 
name ,milliseconds 
FROM track 
WHERE track.milliseconds > (SELECT
AVG(milliseconds) FROM track 
)
ORDER BY milliseconds DESC ;

#H 1
SELECT 
    customer.first_name,
    customer.last_name,
    artist.name AS artist_name,
    invoice.total
FROM customer
JOIN invoice ON customer.customer_id = invoice.customer_id
JOIN invoice_line ON invoice.invoice_id = invoice_line.invoice_id
JOIN track ON invoice_line.track_id = track.track_id
JOIN album2 ON track.album_id = album2.album_id
JOIN artist ON album2.artist_id = artist.artist_id
GROUP BY   customer.first_name,
    customer.last_name,
    artist.name ,
    invoice.total
ORDER BY invoice.total DESC,customer.first_name  ;















