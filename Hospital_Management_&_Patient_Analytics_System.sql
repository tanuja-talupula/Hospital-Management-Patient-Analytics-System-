-- Create database
CREATE DATABASE Hospital_Management;
------------------------------------------------------------------------------------------------------------------------------------
-- Use database
USE Hospital_Management;
------------------------------------------------------------------------------------------------------------------------------------
-- Create patient table
CREATE TABLE Patient (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    date_of_birth DATE,
    phone VARCHAR(15),
    city VARCHAR(50)
);
------------------------------------------------------------------------------------------------------------------------------------
-- Create doctor table
CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone VARCHAR(15),
    salary DECIMAL(10,2)
);
------------------------------------------------------------------------------------------------------------------------------------
-- Create appointment table
CREATE TABLE Appointment (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    appointment_time TIME,
    status VARCHAR(20),
    consultation_fee DECIMAL(10,2),

    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
);
------------------------------------------------------------------------------------------------------------------------------------
-- Create treatment table
CREATE TABLE Treatment (
    treatment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
    diagnosis VARCHAR(100),
    treatment_description VARCHAR(255),
    medicine VARCHAR(255),
    treatment_cost DECIMAL(10,2),

    FOREIGN KEY (appointment_id) REFERENCES Appointment(appointment_id)
);
------------------------------------------------------------------------------------------------------------------------------------
-- Insert data into patient table
INSERT INTO Patient
(patient_name, gender, date_of_birth, phone, city)
VALUES
('Ravi Kumar', 'Male', '1998-05-12', '9876543210', 'Vijayawada'),
('Sita Devi', 'Female', '1995-08-20', '9876543211', 'Guntur'),
('Arjun Reddy', 'Male', '2000-01-15', '9876543212', 'Hyderabad'),
('Priya Sharma', 'Female', '1997-11-10', '9876543213', 'Vijayawada'),
('Kiran Rao', 'Male', '1990-03-25', '9876543214', 'Guntur'),
('Anjali Singh', 'Female', '2002-06-18', '9876543215', 'Hyderabad'),
('Rahul Varma', 'Male', '1988-09-05', '9876543216', 'Vijayawada'),
('Lakshmi Devi', 'Female', '1992-12-30', '9876543217', 'Guntur');
------------------------------------------------------------------------------------------------------------------------------------
-- Insert data into doctor table
INSERT INTO Doctor
(doctor_name, specialization, phone, salary)
VALUES
('Dr. Anil Kumar', 'Cardiology', '9000000001', 120000),
('Dr. Meena Rao', 'Neurology', '9000000002', 130000),
('Dr. Suresh Reddy', 'Orthopedics', '9000000003', 110000),
('Dr. Priya Sharma', 'Dermatology', '9000000004', 100000),
('Dr. Ravi Singh', 'General Medicine', '9000000005', 90000);
------------------------------------------------------------------------------------------------------------------------------------
-- Insert data into appointment table
INSERT INTO Appointment
(patient_id, doctor_id, appointment_date, appointment_time, status, consultation_fee)
VALUES
(1, 1, '2026-01-05', '10:00:00', 'Completed', 1000),
(2, 2, '2026-01-06', '11:00:00', 'Completed', 1200),
(3, 3, '2026-01-07', '09:30:00', 'Completed', 900),
(4, 4, '2026-01-08', '14:00:00', 'Completed', 800),
(5, 5, '2026-01-10', '10:30:00', 'Completed', 700),
(6, 1, '2026-01-12', '11:30:00', 'Completed', 1000),
(7, 3, '2026-01-15', '15:00:00', 'Completed', 900),
(8, 2, '2026-01-18', '12:00:00', 'Cancelled', 1200),
(1, 5, '2026-01-20', '10:00:00', 'Completed', 700),
(3, 1, '2026-01-22', '16:00:00', 'Completed', 1000);
------------------------------------------------------------------------------------------------------------------------------------
-- Insert data into treatment table
INSERT INTO Treatment
(appointment_id, diagnosis, treatment_description, medicine, treatment_cost)
VALUES
(1, 'Heart Disease', 'Cardiac evaluation', 'Aspirin', 2500),
(2, 'Migraine', 'Neurological examination', 'Sumatriptan', 1800),
(3, 'Fracture', 'Bone treatment', 'Pain Relief', 3500),
(4, 'Skin Allergy', 'Skin examination', 'Antihistamine', 1200),
(5, 'Fever', 'General examination', 'Paracetamol', 500),
(6, 'Hypertension', 'Blood pressure monitoring', 'Amlodipine', 1000),
(7, 'Back Pain', 'Orthopedic treatment', 'Ibuprofen', 1500),
(9, 'Fever', 'General examination', 'Paracetamol', 500),
(10, 'Heart Disease', 'Cardiac evaluation', 'Aspirin', 2500);
------------------------------------------------------------------------------------------------------------------------------------
-- Display all patients
SELECT * FROM Patient;
------------------------------------------------------------------------------------------------------------------------------------
-- Display all doctors
SELECT * FROM Doctor;
------------------------------------------------------------------------------------------------------------------------------------
-- Find female patients
SELECT *
FROM Patient
WHERE gender = 'Female';
------------------------------------------------------------------------------------------------------------------------------------
-- Find doctors by specialization
SELECT *
FROM Doctor
WHERE specialization = 'Cardiology';
------------------------------------------------------------------------------------------------------------------------------------
-- Patient appointment details
SELECT
    p.patient_name,
    d.doctor_name,
    d.specialization,
    a.appointment_date,
    a.appointment_time,
    a.status
FROM Appointment a
JOIN Patient p
    ON a.patient_id = p.patient_id
JOIN Doctor d
    ON a.doctor_id = d.doctor_id;
------------------------------------------------------------------------------------------------------------------------------------
-- Patient treatment details
SELECT
    p.patient_name,
    d.doctor_name,
    t.diagnosis,
    t.treatment_description,
    t.medicine,
    t.treatment_cost
FROM Treatment t
JOIN Appointment a
    ON t.appointment_id = a.appointment_id
JOIN Patient p
    ON a.patient_id = p.patient_id
JOIN Doctor d
    ON a.doctor_id = d.doctor_id;
------------------------------------------------------------------------------------------------------------------------------------
-- Complete hospital report
SELECT
    p.patient_name,
    d.doctor_name,
    d.specialization,
    a.appointment_date,
    a.status,
    t.diagnosis,
    t.medicine,
    a.consultation_fee,
    t.treatment_cost
FROM Patient p
JOIN Appointment a
    ON p.patient_id = a.patient_id
JOIN Doctor d
    ON a.doctor_id = d.doctor_id
LEFT JOIN Treatment t
    ON a.appointment_id = t.appointment_id;
------------------------------------------------------------------------------------------------------------------------------------
-- Number of appointments handled by each doctor
SELECT
    d.doctor_name,
    COUNT(a.appointment_id) AS total_appointments
FROM Doctor d
LEFT JOIN Appointment a
    ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name;
------------------------------------------------------------------------------------------------------------------------------------
-- Completed appointments per doctor
SELECT
    d.doctor_name,
    COUNT(a.appointment_id) AS completed_appointments
FROM Doctor d
JOIN Appointment a
    ON d.doctor_id = a.doctor_id
WHERE a.status = 'Completed'
GROUP BY d.doctor_id, d.doctor_name;
------------------------------------------------------------------------------------------------------------------------------------
-- Total revenue generated by each doctor
SELECT
    d.doctor_name,
    SUM(a.consultation_fee + COALESCE(t.treatment_cost, 0))
        AS total_revenue
FROM Doctor d
JOIN Appointment a
    ON d.doctor_id = a.doctor_id
LEFT JOIN Treatment t
    ON a.appointment_id = t.appointment_id
WHERE a.status = 'Completed'
GROUP BY d.doctor_id, d.doctor_name;
------------------------------------------------------------------------------------------------------------------------------------
-- Average treatment cost by diagnosis
SELECT
    diagnosis,
    AVG(treatment_cost) AS average_treatment_cost
FROM Treatment
GROUP BY diagnosis;
------------------------------------------------------------------------------------------------------------------------------------
-- Number of patients by city
SELECT
    city,
    COUNT(patient_id) AS total_patients
FROM Patient
GROUP BY city;
------------------------------------------------------------------------------------------------------------------------------------
-- Number of patients by gender
SELECT
    gender,
    COUNT(patient_id) AS total_patients
FROM Patient
GROUP BY gender;
------------------------------------------------------------------------------------------------------------------------------------
-- Number of appointments for each patient
SELECT
    p.patient_name,
    COUNT(a.appointment_id) AS total_visits
FROM Patient p
LEFT JOIN Appointment a
    ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.patient_name;
------------------------------------------------------------------------------------------------------------------------------------
-- Patients with more than one visit
SELECT
    p.patient_name,
    COUNT(a.appointment_id) AS total_visits
FROM Patient p
JOIN Appointment a
    ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.patient_name
HAVING COUNT(a.appointment_id) > 1;
------------------------------------------------------------------------------------------------------------------------------------
-- Most common diseases
SELECT
    diagnosis,
    COUNT(*) AS number_of_cases
FROM Treatment
GROUP BY diagnosis
ORDER BY number_of_cases DESC;
------------------------------------------------------------------------------------------------------------------------------------
-- Highest treatment cost
SELECT
    MAX(treatment_cost) AS highest_treatment_cost
FROM Treatment;
------------------------------------------------------------------------------------------------------------------------------------
-- Average treatment cost
SELECT
    AVG(treatment_cost) AS average_treatment_cost
FROM Treatment;
------------------------------------------------------------------------------------------------------------------------------------
-- Total treatment revenue
SELECT
    SUM(treatment_cost) AS total_treatment_revenue
FROM Treatment;
------------------------------------------------------------------------------------------------------------------------------------
-- Total consultation revenue
SELECT
    SUM(consultation_fee) AS total_consultation_revenue
FROM Appointment
WHERE status = 'Completed';
------------------------------------------------------------------------------------------------------------------------------------
-- Total hospital revenue
SELECT
    SUM(a.consultation_fee + COALESCE(t.treatment_cost, 0))
        AS total_hospital_revenue
FROM Appointment a
LEFT JOIN Treatment t
    ON a.appointment_id = t.appointment_id
WHERE a.status = 'Completed';
------------------------------------------------------------------------------------------------------------------------------------
-- Revenue by month
SELECT
    MONTHNAME(a.appointment_date) AS month,
    SUM(a.consultation_fee + COALESCE(t.treatment_cost, 0))
        AS monthly_revenue
FROM Appointment a
LEFT JOIN Treatment t
    ON a.appointment_id = t.appointment_id
WHERE a.status = 'Completed'
GROUP BY MONTH(a.appointment_date), MONTHNAME(a.appointment_date)
ORDER BY MONTH(a.appointment_date);
------------------------------------------------------------------------------------------------------------------------------------
-- Doctor with the highest number of appointments
SELECT
    d.doctor_name,
    COUNT(a.appointment_id) AS total_appointments
FROM Doctor d
JOIN Appointment a
    ON d.doctor_id = a.doctor_id
WHERE a.status = 'Completed'
GROUP BY d.doctor_id, d.doctor_name
ORDER BY total_appointments DESC
LIMIT 1;
------------------------------------------------------------------------------------------------------------------------------------
-- Doctor generating highest revenue
SELECT
    d.doctor_name,
    SUM(a.consultation_fee + COALESCE(t.treatment_cost, 0))
        AS total_revenue
FROM Doctor d
JOIN Appointment a
    ON d.doctor_id = a.doctor_id
LEFT JOIN Treatment t
    ON a.appointment_id = t.appointment_id
WHERE a.status = 'Completed'
GROUP BY d.doctor_id, d.doctor_name
ORDER BY total_revenue DESC
LIMIT 1;
------------------------------------------------------------------------------------------------------------------------------------
-- Doctors with revenue greater than 3000
SELECT
    d.doctor_name,
    SUM(a.consultation_fee + COALESCE(t.treatment_cost, 0))
        AS total_revenue
FROM Doctor d
JOIN Appointment a
    ON d.doctor_id = a.doctor_id
LEFT JOIN Treatment t
    ON a.appointment_id = t.appointment_id
WHERE a.status = 'Completed'
GROUP BY d.doctor_id, d.doctor_name
HAVING total_revenue > 3000;
------------------------------------------------------------------------------------------------------------------------------------
-- Completed vs cancelled appointments
SELECT
    status,
    COUNT(*) AS total_appointments
FROM Appointment
GROUP BY status;
------------------------------------------------------------------------------------------------------------------------------------
-- Appointments by specialization
SELECT
    d.specialization,
    COUNT(a.appointment_id) AS total_appointments
FROM Doctor d
JOIN Appointment a
    ON d.doctor_id = a.doctor_id
GROUP BY d.specialization;
------------------------------------------------------------------------------------------------------------------------------------
-- Cancelled appointments
SELECT
    p.patient_name,
    d.doctor_name,
    a.appointment_date,
    a.status
FROM Appointment a
JOIN Patient p
    ON a.patient_id = p.patient_id
JOIN Doctor d
    ON a.doctor_id = d.doctor_id
WHERE a.status = 'Cancelled';
------------------------------------------------------------------------------------------------------------------------------------
-- Patients who visited a cardiologist
SELECT patient_name
FROM Patient
WHERE patient_id IN (
    SELECT a.patient_id
    FROM Appointment a
    JOIN Doctor d
        ON a.doctor_id = d.doctor_id
    WHERE d.specialization = 'Cardiology'
);
------------------------------------------------------------------------------------------------------------------------------------
-- Patients whose treatment cost is above average
SELECT
    p.patient_name,
    t.diagnosis,
    t.treatment_cost
FROM Patient p
JOIN Appointment a
    ON p.patient_id = a.patient_id
JOIN Treatment t
    ON a.appointment_id = t.appointment_id
WHERE t.treatment_cost > (
    SELECT AVG(treatment_cost)
    FROM Treatment
);
------------------------------------------------------------------------------------------------------------------------------------
-- Create an analytical VIEW
CREATE VIEW Patient_Analytics AS
SELECT
    p.patient_id,
    p.patient_name,
    d.doctor_name,
    d.specialization,
    a.appointment_date,
    a.status,
    t.diagnosis,
    a.consultation_fee,
    COALESCE(t.treatment_cost, 0) AS treatment_cost,
    a.consultation_fee + COALESCE(t.treatment_cost, 0)
        AS total_cost
FROM Patient p
JOIN Appointment a
    ON p.patient_id = a.patient_id
JOIN Doctor d
    ON a.doctor_id = d.doctor_id
LEFT JOIN Treatment t
    ON a.appointment_id = t.appointment_id;

SELECT *
FROM Patient_Analytics;
------------------------------------------------------------------------------------------------------------------------------------
