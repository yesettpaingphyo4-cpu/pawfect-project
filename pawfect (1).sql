-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 26, 2026 at 07:38 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pawfect`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `admin_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `admin_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`admin_id`, `username`, `email`, `password`, `admin_name`) VALUES
(1, 'crystal', 'crystal@gmail.com', '123', 'Crystal');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `booking_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `specialist_id` int(11) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `pet_name` varchar(100) NOT NULL,
  `service_type` varchar(50) NOT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time DEFAULT NULL,
  `status` enum('Pending','Confirmed','Completed','Cancelled') DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `specialist_note` text DEFAULT NULL,
  `cancel_reason` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`booking_id`, `customer_id`, `specialist_id`, `name`, `pet_name`, `service_type`, `appointment_date`, `appointment_time`, `status`, `created_at`, `specialist_note`, `cancel_reason`) VALUES
(1, 1, NULL, 'Wisdom', 'milo', 'Special Services', '2025-06-08', NULL, 'Confirmed', '2025-06-06 18:42:41', NULL, NULL),
(2, 2, NULL, 'Olivia', 'Lily', 'Special Services', '2025-06-20', NULL, 'Pending', '2025-06-19 14:19:29', NULL, NULL),
(3, 2, 0, 'Ye Sett Paing Phyo', 'joli', 'Basic Service', '2026-02-06', NULL, 'Pending', '2026-02-05 02:55:10', NULL, NULL),
(4, 2, 1, 'Ye Sett Paing Phyo', 'joli', 'Basic Service', '2026-02-07', NULL, 'Confirmed', '2026-02-05 02:57:13', NULL, NULL),
(5, 2, 3, 'Ye Sett Paing Phyo', 'joli', 'Basic Service', '2026-02-06', '09:00:00', 'Confirmed', '2026-02-05 10:37:04', NULL, NULL),
(6, 1, 3, 'Crystal', 'Sweett', 'Basic Service', '2026-02-06', '09:00:00', 'Pending', '2026-02-05 10:47:33', NULL, NULL),
(7, 2, 2, 'Ye Sett Paing Phyo', 'joli', 'Special Services', '2026-02-07', '09:00:00', 'Cancelled', '2026-02-05 12:11:45', NULL, NULL),
(8, 2, 1, 'Ye Sett Paing Phyo', 'joli', 'Basic Service', '2026-03-07', '11:00:00', 'Cancelled', '2026-03-05 02:37:47', NULL, 'I am not free'),
(9, 2, 1, 'Ye Sett Paing Phyo', 'joli', 'Basic Service', '2026-03-05', '10:00:00', 'Completed', '2026-03-05 02:38:16', NULL, NULL),
(10, 2, 1, 'Ye Sett Paing Phyo', 'joli', 'Special Services', '2026-03-05', '13:00:00', 'Completed', '2026-03-05 03:09:06', 'verry good pet using luxury shampoo', NULL),
(11, 2, 1, 'Ye Sett Paing Phyo', 'Sweett', 'Basic Service', '2026-03-05', '14:00:00', 'Cancelled', '2026-03-05 03:24:01', NULL, 'I am not free'),
(12, 2, 1, 'Ye Sett Paing Phyo', 'joli', 'Premium Service', '2026-03-05', '14:00:00', 'Completed', '2026-03-05 12:49:37', 'good', NULL),
(13, 2, 1, 'Ye Sett Paing Phyo', 'Sweett', 'Special Services', '2026-03-25', '09:00:00', 'Pending', '2026-03-24 12:57:49', NULL, NULL),
(14, 2, 1, 'Ye Sett Paing Phyo', 'Sweett', 'Special Services', '2026-03-24', '14:00:00', 'Completed', '2026-03-24 13:04:19', 'Very Good Dog', NULL),
(15, 2, 1, 'Ye Sett Paing Phyo', 'joli', 'Special Services', '2026-03-27', '13:00:00', 'Pending', '2026-03-24 15:51:48', NULL, NULL),
(16, 2, 1, 'Ye Sett Paing Phyo', 'joli', 'Special Services', '2026-03-25', '14:00:00', 'Pending', '2026-03-24 16:00:15', NULL, NULL),
(17, 3, 2, 'Alex', 'Thihan', 'Premium Service', '2026-03-26', '11:00:00', 'Pending', '2026-03-24 16:03:42', NULL, NULL),
(18, 2, 1, 'Marcus', 'Sett Kyee', 'Basic Service', '2026-03-27', '12:00:00', 'Completed', '2026-03-26 17:21:03', 'Sett Kyee Gway sii thay thay lay', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `contact_responses`
--

CREATE TABLE `contact_responses` (
  `response_id` int(11) NOT NULL,
  `contact_id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `response_message` text NOT NULL,
  `response_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_us`
--

CREATE TABLE `contact_us` (
  `id` int(11) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(255) NOT NULL,
  `pet_name_breed` varchar(255) NOT NULL,
  `preferred_service` varchar(255) DEFAULT NULL,
  `special_requests` text DEFAULT NULL,
  `submission_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_us`
--

INSERT INTO `contact_us` (`id`, `full_name`, `phone`, `email`, `pet_name_breed`, `preferred_service`, `special_requests`, `submission_date`) VALUES
(1, 'Wisdom', '09699627899', 'wisdom@gmail.com', 'milo', 'Special service', 'Good', '2025-06-09 14:32:53');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `address` text NOT NULL,
  `password` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`customer_id`, `username`, `email`, `phone_number`, `address`, `password`, `created_at`) VALUES
(1, 'wisdom', 'wisdom@gmail.com', '09699627899', 'POL', '123', '2025-06-06 18:40:27'),
(2, 'Ye Sett', 'yesett@gmail.com', 'skjfkjadsnflnas', 'Yangon', '111', '2025-06-19 14:17:39'),
(3, 'alex', 'alex@gmail.com', '+447557036862', 'hatfield', '111111', '2026-02-05 12:08:54');

-- --------------------------------------------------------

--
-- Table structure for table `customer_orders`
--

CREATE TABLE `customer_orders` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `price` decimal(10,2) NOT NULL,
  `order_status` enum('Pending','Confirmed','Shipped','Delivered','Cancelled') DEFAULT 'Pending',
  `order_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `total_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_orders`
--

INSERT INTO `customer_orders` (`order_id`, `user_id`, `item_name`, `quantity`, `price`, `order_status`, `order_date`, `total_price`) VALUES
(1, 1, 'Chicken Dry', 1, 0.00, 'Cancelled', '2025-06-06 18:41:05', 9.00),
(2, 1, 'Sensitive Chicken Wet', 1, 0.00, 'Confirmed', '2025-06-06 18:41:12', 3.00),
(3, 1, 'Chicken Dhonks:Meaty', 1, 0.00, 'Delivered', '2025-06-06 18:48:41', 4.00),
(4, 2, 'Chicken Dry', 2, 0.00, 'Pending', '2025-06-19 14:20:11', 18.00),
(5, 2, 'Chicken Dry', 1, 0.00, 'Pending', '2026-03-24 01:02:08', 9.00),
(6, 2, 'Sensitive Chicken Wet', 1, 0.00, 'Pending', '2026-03-24 16:01:07', 3.00),
(7, 3, 'Chicken Dhonks:Meaty', 1, 0.00, 'Pending', '2026-03-24 16:03:49', 4.00);

-- --------------------------------------------------------

--
-- Table structure for table `specialists`
--

CREATE TABLE `specialists` (
  `specialist_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `specialization` enum('Dog','Cat','Luxury Spa') NOT NULL,
  `experience` text NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `specialists`
--

INSERT INTO `specialists` (`specialist_id`, `name`, `email`, `password`, `specialization`, `experience`, `photo`, `status`, `created_at`) VALUES
(1, 'Emily Watson', 'emily@gmial.com', '123456', 'Dog', '6+ years experience in dog grooming and breed styling.', 'dog1.jpg', 'Active', '2026-02-05 01:23:55'),
(2, 'Sophia Lee', 'sophia@gmail.com', '123456', 'Cat', 'Expert in stress-free cat grooming and sensitive pets.', 'cat1.jpg', 'Active', '2026-02-05 01:23:55'),
(3, 'James Miller', 'james@gmial.com', '123456', 'Luxury Spa', 'Luxury spa grooming with premium products and care.', 'luxury1.jpg', 'Active', '2026-02-05 01:23:55'),
(6, 'Marcus', NULL, NULL, 'Dog', '6 years Experiences in military', '1774314078_19f070deb9fe00aa43f754013d13d01b.jpg', 'Active', '2026-03-24 01:01:18');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `contact_responses`
--
ALTER TABLE `contact_responses`
  ADD PRIMARY KEY (`response_id`),
  ADD KEY `contact_id` (`contact_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `contact_us`
--
ALTER TABLE `contact_us`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `customer_orders`
--
ALTER TABLE `customer_orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `specialists`
--
ALTER TABLE `specialists`
  ADD PRIMARY KEY (`specialist_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `contact_responses`
--
ALTER TABLE `contact_responses`
  MODIFY `response_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contact_us`
--
ALTER TABLE `contact_us`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `customer_orders`
--
ALTER TABLE `customer_orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `specialists`
--
ALTER TABLE `specialists`
  MODIFY `specialist_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`) ON DELETE CASCADE;

--
-- Constraints for table `contact_responses`
--
ALTER TABLE `contact_responses`
  ADD CONSTRAINT `contact_responses_ibfk_1` FOREIGN KEY (`contact_id`) REFERENCES `contact_us` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `contact_responses_ibfk_2` FOREIGN KEY (`admin_id`) REFERENCES `admin` (`admin_id`) ON DELETE CASCADE;

--
-- Constraints for table `customer_orders`
--
ALTER TABLE `customer_orders`
  ADD CONSTRAINT `customer_orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `customers` (`customer_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
