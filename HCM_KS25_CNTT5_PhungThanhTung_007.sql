CREATE database hospital_managerment;
USE hospital_managerment;


-- Phần 1 : DDL - Thiết Kế CSDL
-- Bảng Bệnh Nhân
CREATE TABLE Patients (
	patient_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    phone_number VARCHAR(25) UNIQUE,
    gender VARCHAR(25) NOT NULL,
    date_of_birth DATE DEFAULT CURRENT_TIMESTAMP
		-- CONSTRAINT ck_date_of_birth CHECK (date_of_birth < CURRENT_TIMESTAMP)
);

-- Bảng Bác Sĩ

CREATE TABLE Doctors (
		doctor_id INT PRIMARY KEY AUTO_INCREMENT,
        full_name VARCHAR(255) NOT NULL,
        specialty VARCHAR(255) NOT NULL,
        phone_number VARCHAR(15) UNIQUE,
        rating INT DEFAULT 5.0,
        CONSTRAINT ck_rating_doctor CHECK (rating > 0 AND rating <= 5.0)
);

-- Bảng Cuộc Hẹn

CREATE TABLE Appointments (
	appointment_id INT PRIMARY KEY AUTO_INCREMENT,
   
	patient_id INT,
	CONSTRAINT fk_patient_id FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
		ON DELETE CASCADE,
	
    doctor_id INT,
	CONSTRAINT fk_doctor_id  FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
		ON DELETE CASCADE,
        
	apointment_time DATETIME NOT NULL,
    fee INT,
		CONSTRAINT ck_fee CHECK (fee > 0),
	status VARCHAR(55)
);

-- Bảng Lưu Hồ Sơ Đơn Thuốc

CREATE TABLE Medical_Records (
	record_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
	CONSTRAINT fk_appointment_id FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
		ON DELETE CASCADE,
	symptoms VARCHAR(255) NOT NULL,
    dianosis VARCHAR(255) NOT NULL,
    prescription VARCHAR(55),
    record_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Bảng Lưu Lại Lịch Sử Cuộc Hẹn

CREATE TABLE VISIT_LOG (
	log_id INT PRIMARY KEY AUTO_INCREMENT,
    record_id INT,
	CONSTRAINT fk_record_id FOREIGN KEY (record_id) REFERENCES Medical_Records(record_id)
		ON DELETE CASCADE,
	doctor_id INT,
	CONSTRAINT fk_doctor_id_visit_log  FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
		ON DELETE CASCADE,
	log_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    note TEXT
);

-- Phần 2: DML (INSERT, UPDATE, DELETE )

INSERT INTO Patients (
    full_name,
    phone_number,
    gender,
    date_of_birth
)
VALUES (
	('Nguyen Thi Lan','0901234567','Female','1999-3-12'),
	('Tran Van Minh','0902345678','Male','1996-11-25'),
    ('Le Hoai Phuong','0913456789','Female','2001-7-8'),
    ('Pham Duc Anh','0984567890','Male','1998-01-19'),
    ('Hoang Ngoc Mai', '0975678901', 'Female', '2000-09-30')
);