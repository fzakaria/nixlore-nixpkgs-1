From: "angaz" <angaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: klipper-firmware-mcu build is broken
Date: Mon, 19 Aug 2024 20:13:58 +0000
Message-ID: <335176.c2297368335@nixpkgs.nixlore.dev>
In-Reply-To: <335176@nixpkgs.nixlore.dev>
References: <335176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335176#issuecomment-2297368335
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it is the same issue. I ran the `klipper-genconf` command and it gave me extra configuration lines, now it's compiling. Thanks.

```diff
@@ -28,6 +28,7 @@ CONFIG_STM32_SELECT=y
 # CONFIG_MACH_STM32F407 is not set
 # CONFIG_MACH_STM32F429 is not set
 CONFIG_MACH_STM32F446=y
+# CONFIG_MACH_STM32F765 is not set
 # CONFIG_MACH_STM32F031 is not set
 # CONFIG_MACH_STM32F042 is not set
 # CONFIG_MACH_STM32F070 is not set
@@ -37,6 +38,7 @@ CONFIG_MACH_STM32F446=y
 # CONFIG_MACH_STM32G0B0 is not set
 # CONFIG_MACH_STM32G0B1 is not set
 # CONFIG_MACH_STM32G431 is not set
+# CONFIG_MACH_STM32G474 is not set
 # CONFIG_MACH_STM32H723 is not set
 # CONFIG_MACH_STM32H743 is not set
 # CONFIG_MACH_STM32H750 is not set
@@ -55,6 +57,7 @@ CONFIG_STM32_FLASH_START_8000=y
 CONFIG_STM32_CLOCK_REF_12M=y
 # CONFIG_STM32_CLOCK_REF_16M is not set
 # CONFIG_STM32_CLOCK_REF_20M is not set
+# CONFIG_STM32_CLOCK_REF_24M is not set
 # CONFIG_STM32_CLOCK_REF_25M is not set
 # CONFIG_STM32_CLOCK_REF_INTERNAL is not set
 CONFIG_CLOCK_REF_FREQ=12000000
@@ -85,7 +88,17 @@ CONFIG_USB_SERIAL_NUMBER="12345"
 #
 # end of USB ids

-CONFIG_CANBUS_FREQUENCY=500000
+CONFIG_WANT_GPIO_BITBANGING=y
+CONFIG_WANT_DISPLAYS=y
+CONFIG_WANT_SENSORS=y
+CONFIG_WANT_LIS2DW=y
+CONFIG_WANT_LDC1612=y
+CONFIG_WANT_HX71X=y
+CONFIG_WANT_ADS1220=y
+CONFIG_WANT_SOFTWARE_I2C=y
+CONFIG_WANT_SOFTWARE_SPI=y
+CONFIG_NEED_SENSOR_BULK=y
+CONFIG_CANBUS_FREQUENCY=1000000
 CONFIG_INITIAL_PINS=""
 CONFIG_HAVE_GPIO=y
 CONFIG_HAVE_GPIO_ADC=y
@@ -93,7 +106,6 @@ CONFIG_HAVE_GPIO_SPI=y
 CONFIG_HAVE_GPIO_SDIO=y
 CONFIG_HAVE_GPIO_I2C=y
 CONFIG_HAVE_GPIO_HARD_PWM=y
-CONFIG_HAVE_GPIO_BITBANGING=y
 CONFIG_HAVE_STRICT_TIMING=y
 CONFIG_HAVE_CHIPID=y
 CONFIG_HAVE_STEPPER_BOTH_EDGE=y
```
