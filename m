From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: ESP32c3 error, cannot find libstdc++.so.6
Date: Thu, 25 Jan 2024 14:58:15 +0000
Message-ID: <275679.c1910378894@nixpkgs.nixlore.dev>
In-Reply-To: <275679@nixpkgs.nixlore.dev>
References: <275679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275679#issuecomment-1910378894
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here on a ESP32S3.

```
INFO ESPHome 2023.12.8
INFO Reading configuration /var/lib/esphome/basement-sensor.yaml...
INFO Generating C++ source...
INFO Compiling app...
/nix/store/88bhqpv4njzpxjnnw0xzpmnirksjahij-platformio-init: line 17: 34193 Bad system call         (core dumped) ldconfig &> /dev/null
Processing basement-sensor (board: esp32-s3-devkitc-1; framework: arduino; platform: platformio/espressif32@5.4.0)
--------------------------------------------------------------------------------
Library Manager: Installing esphome/AsyncTCP-esphome @ 2.0.1
Unpacking 0% 10% 20% 30% 40% 50% 60% 70% 80% 90% 100%
Library Manager: AsyncTCP-esphome@2.0.1 has been installed!
Library Manager: Installing esphome/ESPAsyncWebServer-esphome @ 3.1.0
Unpacking 0% 10% 20% 30% 40% 50% 60% 70% 80% 90% 100%
Library Manager: ESPAsyncWebServer-esphome@3.1.0 has been installed!
Library Manager: Resolving dependencies...
Library Manager: Installing esphome/noise-c @ 0.1.4
Unpacking 0% 10% 20% 30% 40% 50% 60% 70% 80% 90% 100%
Library Manager: noise-c@0.1.4 has been installed!
Library Manager: Resolving dependencies...
Library Manager: Installing esphome/libsodium @ 1.10018.1
Unpacking 0% 10% 20% 30% 40% 50% 60% 70% 80% 90% 100%
Library Manager: libsodium@1.10018.1 has been installed!
Verbose mode can be enabled via `-v, --verbose` option
CONFIGURATION: https://docs.platformio.org/page/boards/espressif32/esp32-s3-devkitc-1.html
PLATFORM: Espressif 32 (5.4.0) > Espressif ESP32-S3-DevKitC-1-N8 (8 MB QD, No PSRAM)
HARDWARE: ESP32S3 240MHz, 320KB RAM, 8MB Flash
DEBUG: Current (esp-builtin) On-board (esp-builtin) External (cmsis-dap, esp-bridge, esp-prog, iot-bus-jtag, jlink, minimodule, olimex-arm-usb-ocd, olimex-arm-usb-ocd-h, olimex-arm-usb-tiny-h, olimex-jtag-tiny, tumpa)
PACKAGES: 
 - framework-arduinoespressif32 @ 3.20005.220925 (2.0.5) 
 - tool-esptoolpy @ 1.40400.0 (4.4.0) 
 - toolchain-riscv32-esp @ 8.4.0+2021r2-patch5 
 - toolchain-xtensa-esp32s3 @ 8.4.0+2021r2-patch5
LDF: Library Dependency Finder -> https://bit.ly/configure-pio-ldf
LDF Modes: Finder ~ off, Compatibility ~ soft
Found 36 compatible libraries
Scanning dependencies...
Dependency Graph
|-- AsyncTCP-esphome @ 2.0.1
|-- WiFi @ 2.0.0
|-- FS @ 2.0.0
|-- Update @ 2.0.0
|-- ESPAsyncWebServer-esphome @ 3.1.0
|-- DNSServer @ 2.0.0
|-- ESPmDNS @ 2.0.0
|-- noise-c @ 0.1.4
Building in release mode
Compiling /var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/api_connection.cpp.o
Compiling /var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/api_frame_helper.cpp.o
xtensa-esp32s3-elf-g++: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
Compiling /var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/api_pb2.cpp.o
xtensa-esp32s3-elf-g++: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
xtensa-esp32s3-elf-g++: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
Compiling /var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/api_pb2_service.cpp.o
xtensa-esp32s3-elf-g++: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
Compiling /var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/api_server.cpp.o
xtensa-esp32s3-elf-g++: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
Compiling /var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/list_entities.cpp.o
xtensa-esp32s3-elf-g++: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
Compiling /var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/proto.cpp.o
*** [/var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/api_connection.cpp.o] Error 127
*** [/var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/api_frame_helper.cpp.o] Error 127
*** [/var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/api_pb2.cpp.o] Error 127
*** [/var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/api_pb2_service.cpp.o] Error 127
*** [/var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/api_server.cpp.o] Error 127
*** [/var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/list_entities.cpp.o] Error 127
Compiling /var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/subscribe_state.cpp.o
xtensa-esp32s3-elf-g++: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
*** [/var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/subscribe_state.cpp.o] Error 127
xtensa-esp32s3-elf-g++: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
*** [/var/lib/esphome/.esphome/build/basement-sensor/.pioenvs/basement-sensor/src/esphome/components/api/proto.cpp.o] Error 127
========================== [FAILED] Took 2.56 seconds ==========================
```
