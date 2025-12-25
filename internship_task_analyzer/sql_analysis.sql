SELECT 
  COUNT(*) AS total_tasks,
  SUM(CASE WHEN c14 = 'Delayed' THEN 1 ELSE 0 END) AS delayed_tasks
FROM internship_tasks;

SELECT 
  ROUND(
    100.0 * SUM(CASE WHEN c14 = 'Delayed' THEN 1 ELSE 0 END) / COUNT(*),
    2
  ) AS delay_percentage
FROM internship_tasks;

SELECT c4 AS task_category,
       ROUND(AVG(c13), 2) AS avg_delay_hours
FROM internship_tasks
GROUP BY c4
ORDER BY avg_delay_hours DESC;

SELECT c14 AS completion_flag, COUNT(*) AS total_tasks
FROM internship_tasks
GROUP BY c14;

SELECT c11 AS priority,
       ROUND(AVG(c13), 2) AS avg_delay_hours
FROM internship_tasks
GROUP BY c11;

SELECT c4 AS task_category,
       ROUND(AVG(c9), 2) AS avg_estimated_hours,
       ROUND(AVG(c10), 2) AS avg_actual_hours
FROM internship_tasks
GROUP BY c4;

SELECT c3 AS task_title, c13 AS delay_hours
FROM internship_tasks
WHERE c13 > 0
ORDER BY c13 DESC
LIMIT 10;

SELECT c3 AS task_title, c13 AS delay_hours
FROM internship_tasks
ORDER BY c13 DESC
LIMIT 5;

SELECT c4 AS task_category,
       ROUND(AVG(c10 - c9), 2) AS avg_underestimation
FROM internship_tasks
GROUP BY c4
ORDER BY avg_underestimation DESC;

SELECT 
  c4 AS task_category,
  ROUND(AVG(c9 / c10), 2) AS productivity_score
FROM internship_tasks
GROUP BY c4;


