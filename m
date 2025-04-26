From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] depthai-core: init at 3.0.0-beta.1
Date: Sat, 26 Apr 2025 13:10:38 +0000
Message-ID: <402019.patch.61bb2e6c709f@nixpkgs.nixlore.dev>
In-Reply-To: <402019@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019/commits/61bb2e6c709f6cdfceccc0661a255b5d9566c950
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-nixos-specific-patches.patch         | 255 ++++++++++++++
 ...tion-to-enable-3rdparty-dependencies.patch |  81 +++++
 .../0003-fix-include-directory-tests.patch    |  22 ++
 .../0007-we-still-need-thirdparty.patch       |  16 +
 .../de/depthai-core/0009-build-errors.patch   |  36 ++
 .../001-Ws-protocol-add-missing-libs.patch    |  13 +
 .../001-Xlink-Remove-Hunter.patch             |  23 ++
 pkgs/by-name/de/depthai-core/package.nix      | 325 ++++++++++++++++++
 pkgs/by-name/de/depthai-core/samples.nix      |  37 ++
 9 files changed, 808 insertions(+)
 create mode 100644 pkgs/by-name/de/depthai-core/0001-nixos-specific-patches.patch
 create mode 100644 pkgs/by-name/de/depthai-core/0002-cmake-Add-option-to-enable-3rdparty-dependencies.patch
 create mode 100644 pkgs/by-name/de/depthai-core/0003-fix-include-directory-tests.patch
 create mode 100644 pkgs/by-name/de/depthai-core/0007-we-still-need-thirdparty.patch
 create mode 100644 pkgs/by-name/de/depthai-core/0009-build-errors.patch
 create mode 100644 pkgs/by-name/de/depthai-core/001-Ws-protocol-add-missing-libs.patch
 create mode 100644 pkgs/by-name/de/depthai-core/001-Xlink-Remove-Hunter.patch
 create mode 100644 pkgs/by-name/de/depthai-core/package.nix
 create mode 100644 pkgs/by-name/de/depthai-core/samples.nix

diff --git a/pkgs/by-name/de/depthai-core/0001-nixos-specific-patches.patch b/pkgs/by-name/de/depthai-core/0001-nixos-specific-patches.patch
new file mode 100644
index 000000000000..43c7accecd1c
--- /dev/null
+++ b/pkgs/by-name/de/depthai-core/0001-nixos-specific-patches.patch
@@ -0,0 +1,255 @@
+From 2a30d778794bf5a1e6ca1ddac231a214294dd0b0 Mon Sep 17 00:00:00 2001
+From: Petr Hodina <petr.hodina@luxonis.com>
+Date: Wed, 28 May 2025 11:02:03 +0200
+Subject: [PATCH 1/3] nixos specific patches
+
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 91dddd03d..531553f27 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -118,6 +118,7 @@ set(PROJECT_EXPORT_GROUP "${PROJECT_NAME}Targets")
+ 
+ ## Check if cloned or sources
+ find_package(Git)
++find_package(foxglove-websocket)
+ if(GIT_FOUND)
+     execute_process(
+         COMMAND ${GIT_EXECUTABLE} rev-parse --show-toplevel
+@@ -407,8 +408,8 @@ if(DEPTHAI_BUILD_ZOO_HELPER)
+         nlohmann_json::nlohmann_json
+         fmt::fmt
+         yaml-cpp::yaml-cpp
+-        CURL::libcurl
+-        cpr::cpr
++        curl
++        cpr
+     )
+     target_compile_definitions(zoo_helper PRIVATE DEPTHAI_ENABLE_CURL)
+     add_executable(zoo_helper ${ZOO_HELPER_SOURCES})
+@@ -679,9 +680,6 @@ endif()
+ target_link_libraries(${TARGET_CORE_NAME}
+     PUBLIC
+         nlohmann_json::nlohmann_json
+-        libnop
+-    INTERFACE
+-        XLinkPublic
+     PRIVATE
+         fmt::fmt
+         yaml-cpp::yaml-cpp
+@@ -692,10 +690,8 @@ target_link_libraries(${TARGET_CORE_NAME}
+         LibArchive::LibArchive
+         ZLIB::ZLIB
+         httplib::httplib
+-        semver::semver
+         magic_enum::magic_enum
+-        liblzma::liblzma
+-        lz4::lz4
++        lz4
+ )
+ 
+ if(DEPTHAI_ENABLE_MP4V2)
+@@ -713,9 +709,9 @@ if(DEPTHAI_ENABLE_PROTOBUF)
+ endif()
+ 
+ if(DEPTHAI_ENABLE_REMOTE_CONNECTION)
+-    target_link_libraries(${TARGET_CORE_NAME} PRIVATE
+-        foxglove-websocket::foxglove-websocket
+-    )
++	target_link_libraries(${TARGET_CORE_NAME} PRIVATE
++	    foxglove_websocket
++	)
+     target_compile_definitions(${TARGET_CORE_NAME} PRIVATE DEPTHAI_ENABLE_REMOTE_CONNECTION)
+ endif()
+ 
+@@ -727,8 +723,8 @@ endif()
+ 
+ if(DEPTHAI_ENABLE_CURL)
+     target_link_libraries(${TARGET_CORE_NAME} PRIVATE
+-        CURL::libcurl
+-        cpr::cpr
++        curl
++        cpr
+     )
+     target_compile_definitions(${TARGET_CORE_NAME} PRIVATE DEPTHAI_ENABLE_CURL)
+ endif()
+@@ -750,12 +746,12 @@ target_compile_definitions(${TARGET_CORE_NAME}
+ if(DEPTHAI_ENABLE_LIBUSB)
+     target_compile_definitions(${TARGET_CORE_NAME} PRIVATE DEPTHAI_ENABLE_LIBUSB)
+     target_compile_definitions(${TARGET_CORE_NAME} PRIVATE DEPTHAI_HAVE_LIBUSB_SUPPORT)
++    target_link_libraries(depthai-core PRIVATE PkgConfig::LIBUSB)
+     set(DEPTHAI_HAVE_LIBUSB_SUPPORT ON)
+ endif()
+ 
+ if(DEPTHAI_XTENSOR_SUPPORT)
+     target_compile_definitions(${TARGET_CORE_NAME} PUBLIC DEPTHAI_XTENSOR_SUPPORT)
+-    target_link_libraries(${TARGET_CORE_NAME} PUBLIC xtensor)
+ endif()
+ 
+ # Specify available FW
+@@ -813,7 +809,7 @@ macro(add_runtime_dependencies depending_target dependency)
+     endif()
+ endmacro()
+ # Add libusb dll in build time
+-add_runtime_dependencies(${TARGET_CORE_NAME} usb-1.0)
++add_runtime_dependencies(${TARGET_CORE_NAME} PkgConfig::LIBUSB)
+ 
+ ########################
+ # OpenCV Support 2
+@@ -1048,7 +1044,7 @@ if(DEPTHAI_SANITIZE)
+     if(DEPTHAI_XLINK_LOCAL)
+         add_sanitizers(XLink)
+         if(XLINK_LIBUSB_LOCAL)
+-            add_sanitizers(usb-1.0)
++            add_sanitizers(PkgConfig::LIBUSB)
+         endif()
+     endif()
+ endif()
+@@ -1144,12 +1140,11 @@ include(CMakePackageConfigHelpers)
+ 
+ # Add additional targets to export group
+ if(NOT BUILD_SHARED_LIBS)
+-    list(APPEND targets_to_export ${DEPTHAI_RESOURCE_LIBRARY_NAME} cmrc-base XLink)
++    list(APPEND targets_to_export ${DEPTHAI_RESOURCE_LIBRARY_NAME} cmrc-base)
+     if(DEPTHAI_ENABLE_PROTOBUF)
+         list(APPEND targets_to_export messages)
+     endif()
+     if(DEPTHAI_ENABLE_REMOTE_CONNECTION)
+-        list(APPEND targets_to_export foxglove_websocket)
+     endif()
+ endif()
+ 
+diff --git a/cmake/depthaiDependencies.cmake b/cmake/depthaiDependencies.cmake
+index 3a44e70f2..01d39912a 100644
+--- a/cmake/depthaiDependencies.cmake
++++ b/cmake/depthaiDependencies.cmake
+@@ -47,7 +47,6 @@ if(NOT CONFIG_MODE OR (CONFIG_MODE AND NOT DEPTHAI_SHARED_LIBS))
+     endif()
+     # libarchive for firmware packages
+     find_package(LibArchive ${_QUIET}  REQUIRED)
+-    find_package(liblzma ${_QUIET} CONFIG REQUIRED)
+     # httplib for Gate communication
+     find_package(httplib ${_QUIET} CONFIG REQUIRED)
+     # ZLIB for compressing Apps
+@@ -168,24 +167,13 @@ set(BUILD_SHARED_LIBS OFF)
+ set(XLINK_ENABLE_LIBUSB ${DEPTHAI_ENABLE_LIBUSB} CACHE BOOL "Enable libusb" FORCE)
+ set(XLINK_INSTALL_PUBLIC_ONLY ON CACHE BOOL "Install only public headers" FORCE)
+ if(DEPTHAI_ENABLE_LIBUSB)
+-    find_package(usb-1.0 ${_QUIET} CONFIG REQUIRED)
++    find_package(PkgConfig REQUIRED)
++    pkg_check_modules(LIBUSB REQUIRED IMPORTED_TARGET libusb-1.0)
+ endif()
+ if(DEPTHAI_XLINK_LOCAL AND (NOT CONFIG_MODE))
+     add_subdirectory("${DEPTHAI_XLINK_LOCAL}" ${CMAKE_CURRENT_BINARY_DIR}/XLink)
+ else()
+-    FetchContent_Declare(
+-        XLink
+-        GIT_REPOSITORY https://github.com/luxonis/XLink.git
+-        GIT_TAG        87785828fabdb1718760bb0a044405d5bbfbb3a2
+-    )
+-
+-    FetchContent_MakeAvailable(
+-        XLink
+-    )
+ endif()
+-set(BUILD_SHARED_LIBS "${_BUILD_SHARED_LIBS_SAVED}")
+-unset(_BUILD_SHARED_LIBS_SAVED)
+-list(APPEND targets_to_export XLinkPublic)
+ 
+ # OpenCV 4 - (optional)
+ message("DEPTHAI_OPENCV_SUPPORT: ${DEPTHAI_OPENCV_SUPPORT}")
+diff --git a/examples/cpp/CMakeLists.txt b/examples/cpp/CMakeLists.txt
+index 37894c5ea..e3e093b96 100644
+--- a/examples/cpp/CMakeLists.txt
++++ b/examples/cpp/CMakeLists.txt
+@@ -34,7 +34,7 @@ function(dai_add_example example_name example_src enable_test use_pcl)
+     elseif(NOT DEPTHAI_MERGED_TARGET)
+         set(DEPTHAI_TARGET depthai::opencv)
+     endif()
+-    target_link_libraries(${example_name} PRIVATE utility ${DEPTHAI_TARGET} ${OpenCV_LIBS} Threads::Threads)
++    target_link_libraries(${example_name} PRIVATE utility ${DEPTHAI_TARGET} ${OpenCV_LIBS} PkgConfig::LIBUSB Threads::Threads)
+     # Set compiler features (c++17), and disables extensions (g++17)
+     set_property(TARGET ${example_name} PROPERTY CXX_STANDARD 17)
+     set_property(TARGET ${example_name} PROPERTY CXX_STANDARD_REQUIRED ON)
+diff --git a/src/pipeline/node/NeuralNetwork.cpp b/src/pipeline/node/NeuralNetwork.cpp
+index 17dc177ea..30791dac4 100644
+--- a/src/pipeline/node/NeuralNetwork.cpp
++++ b/src/pipeline/node/NeuralNetwork.cpp
+@@ -1,6 +1,6 @@
+ #include "depthai/pipeline/node/NeuralNetwork.hpp"
+ 
+-#include <magic_enum.hpp>
++#include <magic_enum/magic_enum.hpp>
+ #include <stdexcept>
+ 
+ #include "common/ModelType.hpp"
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index b02900cd1..258d6e05b 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -21,6 +21,8 @@ set(test_env
+ 
+ include(CMakeParseArguments)
+ 
++include_directories(${CMAKE_SOURCE_DIR}/src)
++
+ # Function for adding new tests
+ function(dai_add_test test_name test_src)
+     # Parse arguments
+@@ -54,7 +56,7 @@ function(dai_add_test test_name test_src)
+     if(NOT DEPTHAI_MERGED_TARGET)
+         set(DEPTHAI_TARGET depthai::opencv)
+     endif()
+-    target_link_libraries(${test_name} PRIVATE ${DEPTHAI_TARGET} ${OpenCV_LIBS} Catch2::Catch2WithMain Threads::Threads spdlog::spdlog)
++    target_link_libraries(${test_name} PRIVATE ${DEPTHAI_TARGET} ${OpenCV_LIBS} PkgConfig::LIBUSB Catch2::Catch2WithMain Threads::Threads spdlog::spdlog)
+ 
+     # Add sanitizers for tests as well
+     if(COMMAND add_sanitizers)
+diff --git a/tests/integration/CMakeLists.txt b/tests/integration/CMakeLists.txt
+index 178f9fa0e..0a721a527 100644
+--- a/tests/integration/CMakeLists.txt
++++ b/tests/integration/CMakeLists.txt
+@@ -45,13 +45,13 @@ enable_testing()
+ # Create target dependant on depthai::core
+ add_executable(integration-test-core src/main.cpp)
+ target_link_libraries(integration-test-core PRIVATE depthai::core)
+-add_runtime_dependencies(integration-test-core usb-1.0)
++add_runtime_dependencies(integration-test-core PkgConfig::LIBUSB)
+ add_test(integration-test-core integration-test-core)
+ 
+ # Create target dependant on depthai::opencv (if available)
+ if(TARGET depthai::opencv)
+     add_executable(integration-test-opencv src/main.cpp)
+     target_link_libraries(integration-test-opencv PRIVATE depthai::opencv)
+-    add_runtime_dependencies(integration-test-opencv usb-1.0)
++    add_runtime_dependencies(integration-test-opencv PkgConfig::LIBUSB)
+     add_test(integration-test-opencv integration-test-opencv)
+ endif()
+diff --git a/tests/src/ondevice_tests/pipeline/node/neural_network_node_test.cpp b/tests/src/ondevice_tests/pipeline/node/neural_network_node_test.cpp
+index 3d43ef80a..b01026511 100644
+--- a/tests/src/ondevice_tests/pipeline/node/neural_network_node_test.cpp
++++ b/tests/src/ondevice_tests/pipeline/node/neural_network_node_test.cpp
+@@ -1,6 +1,6 @@
+ #include <catch2/catch_all.hpp>
+ #include <catch2/catch_test_macros.hpp>
+-#include <magic_enum.hpp>
++#include <magic_enum/magic_enum.hpp>
+ #include <opencv2/videoio.hpp>
+ 
+ #include "depthai/common/CameraBoardSocket.hpp"
+diff --git a/tests/src/onhost_tests/naming_test.cpp b/tests/src/onhost_tests/naming_test.cpp
+index d4ab66f33..19eb5615a 100644
+--- a/tests/src/onhost_tests/naming_test.cpp
++++ b/tests/src/onhost_tests/naming_test.cpp
+@@ -1,6 +1,7 @@
+ #include <catch2/catch_all.hpp>
+ 
+-#include "../../src/utility/EepromDataParser.hpp"
++#include <utility/Environment.hpp>
++#include <utility/EepromDataParser.hpp>
+ 
+ struct ProductDevice {
+     std::string oldProductName, productName, deviceName;
+-- 
+2.49.0
+
diff --git a/pkgs/by-name/de/depthai-core/0002-cmake-Add-option-to-enable-3rdparty-dependencies.patch b/pkgs/by-name/de/depthai-core/0002-cmake-Add-option-to-enable-3rdparty-dependencies.patch
new file mode 100644
index 000000000000..37a2f6737a98
--- /dev/null
+++ b/pkgs/by-name/de/depthai-core/0002-cmake-Add-option-to-enable-3rdparty-dependencies.patch
@@ -0,0 +1,81 @@
+From cfa98aeb77f3b0a5a21be67f476afde6495e8905 Mon Sep 17 00:00:00 2001
+From: Petr Hodina <petr.hodina@luxonis.com>
+Date: Wed, 28 May 2025 11:03:18 +0200
+Subject: [PATCH 2/3] cmake: Add option to enable 3rdparty dependencies
+
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 531553f27..f8208c238 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -162,9 +162,12 @@ set(THREADS_PREFER_PTHREAD_FLAG ON)
+ 
+ 
+ # TODO Remove shared naming
++if(DEPTHAI_ENABLE_3RDPARTY)
+ set(DEPTHAI_SHARED_3RDPARTY_INCLUDE
+     ${CMAKE_CURRENT_LIST_DIR}/include/3rdparty/
+ )
++endif()
++
+ # Add depthai-bootloader-shared
+ include(${CMAKE_CURRENT_LIST_DIR}/shared/depthai-bootloader-shared.cmake)
+ 
+diff --git a/cmake/depthaiDependencies.cmake b/cmake/depthaiDependencies.cmake
+index 01d39912a..c901d56fd 100644
+--- a/cmake/depthaiDependencies.cmake
++++ b/cmake/depthaiDependencies.cmake
+@@ -104,7 +104,7 @@ if(DEPTHAI_XTENSOR_SUPPORT)
+     endif()
+ endif()
+ 
+-if(DEPTHAI_ENABLE_REMOTE_CONNECTION)
++if(DEPTHAI_ENABLE_REMOTE_CONNECTION AND DEPTHAI_ENABLE_3RDPARTY)
+     get_filename_component(PARENT_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/.. ABSOLUTE)
+     add_subdirectory("${PARENT_DIRECTORY}/3rdparty/foxglove/ws-protocol/cpp/foxglove-websocket" foxglove-websocket)
+ endif()
+diff --git a/cmake/depthaiOptions.cmake b/cmake/depthaiOptions.cmake
+index 297f12ecd..5a5beb7b6 100644
+--- a/cmake/depthaiOptions.cmake
++++ b/cmake/depthaiOptions.cmake
+@@ -18,6 +18,7 @@ option(DEPTHAI_ENABLE_PROTOBUF "Enable Protobuf support" ON)
+ option(DEPTHAI_ENABLE_CURL "Enable CURL support" ${DEPTHAI_DEFAULT_CURL_SUPPORT})
+ option(DEPTHAI_ENABLE_KOMPUTE "Enable Kompute support" OFF)
+ option(DEPTHAI_ENABLE_MP4V2 "Enable video recording using the MP4V2 library" ON)
++option(DEPTHAI_ENABLE_3RDPARTY "Build 3rdparty dependencies" ON)
+ 
+ # ---------- Optional Features (public) -------------
+ option(DEPTHAI_OPENCV_SUPPORT "Enable optional OpenCV support" ON)
+diff --git a/shared/depthai-shared.cmake b/shared/depthai-shared.cmake
+index 24ce9b383..650119273 100644
+--- a/shared/depthai-shared.cmake
++++ b/shared/depthai-shared.cmake
+@@ -4,7 +4,9 @@ else()
+     set(DEPTHAI_SHARED_FOLDER ${CMAKE_CURRENT_LIST_DIR}/depthai-shared)
+ endif()
+ 
+-set(DEPTHAI_SHARED_3RDPARTY_HEADERS_PATH "depthai-shared/3rdparty")
++if(DEPTHAI_ENABLE_3RDPARTY)
++    set(DEPTHAI_SHARED_3RDPARTY_HEADERS_PATH "depthai-shared/3rdparty")
++endif()
+ 
+ set(DEPTHAI_SHARED_SOURCES
+     ${DEPTHAI_SHARED_FOLDER}/src/datatype/DatatypeEnum.cpp
+@@ -17,9 +19,11 @@ set(DEPTHAI_SHARED_PUBLIC_INCLUDE
+     ${DEPTHAI_SHARED_FOLDER}/include
+ )
+ 
+-set(DEPTHAI_SHARED_3RDPARTY_INCLUDE
+-    ${DEPTHAI_SHARED_FOLDER}/3rdparty
+-)
++if(DEPTHAI_ENABLE_3RDPARTY)
++    set(DEPTHAI_SHARED_3RDPARTY_INCLUDE
++        ${DEPTHAI_SHARED_FOLDER}/3rdparty
++    )
++endif()
+ 
+ set(DEPTHAI_SHARED_INCLUDE
+     ${DEPTHAI_SHARED_FOLDER}/src
+-- 
+2.49.0
+
diff --git a/pkgs/by-name/de/depthai-core/0003-fix-include-directory-tests.patch b/pkgs/by-name/de/depthai-core/0003-fix-include-directory-tests.patch
new file mode 100644
index 000000000000..e3d6f88f5f06
--- /dev/null
+++ b/pkgs/by-name/de/depthai-core/0003-fix-include-directory-tests.patch
@@ -0,0 +1,22 @@
+From e0ff1705800f007117a07134e761ab815c0cbcf2 Mon Sep 17 00:00:00 2001
+From: Petr Hodina <petr.hodina@luxonis.com>
+Date: Wed, 28 May 2025 11:25:50 +0200
+Subject: [PATCH 3/3] fix include directory tests
+
+
+diff --git a/tests/src/onhost_tests/env_test.cpp b/tests/src/onhost_tests/env_test.cpp
+index ce5b860ad..e1ae1690a 100644
+--- a/tests/src/onhost_tests/env_test.cpp
++++ b/tests/src/onhost_tests/env_test.cpp
+@@ -3,7 +3,7 @@
+ #include <string>
+ #include <vector>
+ 
+-#include "../../../src/utility/Environment.hpp"
++#include <utility/Environment.hpp>
+ 
+ using namespace dai::utility;
+ 
+-- 
+2.49.0
+
diff --git a/pkgs/by-name/de/depthai-core/0007-we-still-need-thirdparty.patch b/pkgs/by-name/de/depthai-core/0007-we-still-need-thirdparty.patch
new file mode 100644
index 000000000000..661abbe3cefe
--- /dev/null
+++ b/pkgs/by-name/de/depthai-core/0007-we-still-need-thirdparty.patch
@@ -0,0 +1,16 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 4115bc1f1..1e4104cc0 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -162,11 +162,9 @@ set(THREADS_PREFER_PTHREAD_FLAG ON)
+ 
+ 
+ # TODO Remove shared naming
+-if(DEPTHAI_ENABLE_3RDPARTY)
+ set(DEPTHAI_SHARED_3RDPARTY_INCLUDE
+     ${CMAKE_CURRENT_LIST_DIR}/include/3rdparty/
+ )
+-endif()
+ 
+ # Add depthai-bootloader-shared
+ include(${CMAKE_CURRENT_LIST_DIR}/shared/depthai-bootloader-shared.cmake)
diff --git a/pkgs/by-name/de/depthai-core/0009-build-errors.patch b/pkgs/by-name/de/depthai-core/0009-build-errors.patch
new file mode 100644
index 000000000000..8efc69126d88
--- /dev/null
+++ b/pkgs/by-name/de/depthai-core/0009-build-errors.patch
@@ -0,0 +1,36 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 5786ebe08..f8208c238 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -693,7 +693,6 @@ target_link_libraries(${TARGET_CORE_NAME}
+         LibArchive::LibArchive
+         ZLIB::ZLIB
+         httplib::httplib
+-        semver
+         magic_enum::magic_enum
+         lz4
+ )
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index 258d6e05b..1452fb183 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -22,6 +22,7 @@ set(test_env
+ include(CMakeParseArguments)
+ 
+ include_directories(${CMAKE_SOURCE_DIR}/src)
++include_directories(${CMAKE_SOURCE_DIR}/include)
+ 
+ # Function for adding new tests
+ function(dai_add_test test_name test_src)
+diff --git a/tests/src/onhost_tests/naming_test.cpp b/tests/src/onhost_tests/naming_test.cpp
+index 2d31e9987..19eb5615a 100644
+--- a/tests/src/onhost_tests/naming_test.cpp
++++ b/tests/src/onhost_tests/naming_test.cpp
+@@ -1,6 +1,7 @@
+ #include <catch2/catch_all.hpp>
+ 
+ #include <utility/Environment.hpp>
++#include <utility/EepromDataParser.hpp>
+ 
+ struct ProductDevice {
+     std::string oldProductName, productName, deviceName;
diff --git a/pkgs/by-name/de/depthai-core/001-Ws-protocol-add-missing-libs.patch b/pkgs/by-name/de/depthai-core/001-Ws-protocol-add-missing-libs.patch
new file mode 100644
index 000000000000..9ab46517fb2c
--- /dev/null
+++ b/pkgs/by-name/de/depthai-core/001-Ws-protocol-add-missing-libs.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 1a8b393..7cb4870 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -11,7 +11,7 @@ target_include_directories(foxglove_websocket
+     ${nlohmann_json_INCLUDE_DIRS}
+     ${websocketpp_INCLUDE_DIRS}
+ )
+-target_link_libraries(foxglove_websocket nlohmann_json::nlohmann_json websocketpp::websocketpp)
++target_link_libraries(foxglove_websocket nlohmann_json::nlohmann_json websocketpp::websocketpp ssl crypto z)
+ set_target_properties(foxglove_websocket PROPERTIES CXX_STANDARD 17 CXX_STANDARD_REQUIRED ON)
+ 
+ if (MSVC)
diff --git a/pkgs/by-name/de/depthai-core/001-Xlink-Remove-Hunter.patch b/pkgs/by-name/de/depthai-core/001-Xlink-Remove-Hunter.patch
new file mode 100644
index 000000000000..7afbc4473f3c
--- /dev/null
+++ b/pkgs/by-name/de/depthai-core/001-Xlink-Remove-Hunter.patch
@@ -0,0 +1,23 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 3161667..2f5cd8a 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -4,12 +4,12 @@
+ 
+ cmake_minimum_required(VERSION 3.2)
+ 
+-include("cmake/HunterGate.cmake")
+-HunterGate(
+-    URL "https://github.com/cpp-pm/hunter/archive/v0.23.320.tar.gz"
+-    SHA1 "9b4e732afd22f40482c11ad6342f7d336634226f"
+-    LOCAL # Local config for dependencies
+-)
++#include("cmake/HunterGate.cmake")
++#HunterGate(
++#    URL "https://github.com/cpp-pm/hunter/archive/v0.23.320.tar.gz"
++#    SHA1 "9b4e732afd22f40482c11ad6342f7d336634226f"
++#    LOCAL # Local config for dependencies
++#)
+ 
+ ### Constants
+ set(TARGET_NAME "XLink")
diff --git a/pkgs/by-name/de/depthai-core/package.nix b/pkgs/by-name/de/depthai-core/package.nix
new file mode 100644
index 000000000000..7b6e1878db2a
--- /dev/null
+++ b/pkgs/by-name/de/depthai-core/package.nix
@@ -0,0 +1,325 @@
+{
+  lib,
+  pkgs,
+  stdenv,
+  fetchpatch,
+  fetchurl,
+  fetchzip,
+  fetchFromGitHub,
+  cmake,
+  gcc,
+  gcc-unwrapped,
+  clang-tools,
+  pkg-config,
+  libusb1,
+  opencv4,
+  boost186,
+  libpng,
+  libarchive,
+  httplib,
+  openssl,
+  protobuf,
+  protobuf_21,
+  xtensor,
+  cproto,
+  eigen,
+  yaml-cpp,
+  jsoncpp,
+  spdlog,
+  argparse,
+  nlohmann_json,
+  libnop,
+  mcap,
+  websocketpp,
+  mp4v2,
+  neargye-semver,
+  backward-cpp,
+  pcl,
+  python3,
+  python3Packages,
+  catch2_3,
+  xorg,
+  git,
+  bzip2,
+  lz4,
+  xz,
+  apriltag,
+  xlink,
+  magic-enum,
+  nanorpc,
+  fp16,
+  curl,
+  cpr,
+  xtl,
+  fmt,
+  zlib,
+  depthai-data,
+  ws-protocol,
+}:
+
+let
+  arch = builtins.elemAt (builtins.split "-" stdenv.hostPlatform.system) 0;
+
+  catch2_3WithSharedLibs = catch2_3.overrideAttrs (oldAttrs: {
+    cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
+      "-DBUILD_SHARED_LIBS=ON"
+    ];
+  });
+
+  # Latest commits are not compatible, use older version
+  ws-protocolCompat = ws-protocol.overrideAttrs (old: {
+    src = fetchFromGitHub {
+      owner = "foxglove";
+      repo = "ws-protocol";
+      rev = "e8440dbc988efb42ad206fd3e2e46f4eb2e5f5c0";
+      hash = "sha256-jPFSN2edGE0ge8AWFvIeXfoXn9JcAcLOTfsBcJq+dUo=";
+    };
+
+    patches = [ ./001-Ws-protocol-add-missing-libs.patch ];
+  });
+
+  prefixVar = "\${" + "prefix}";
+  # Latest commits are not compatible, use older version
+  xtensorCompat = xtensor.overrideAttrs (old: {
+    src = fetchFromGitHub {
+      owner = "xtensor-stack";
+      repo = "xtensor";
+      rev = "825c0fd8a465049c06ad89fa3911b342dbffcabf";
+      hash = "sha256-gg1R/4ykdOQOpNzKUViaCdybvIXosJobduIagRv/15E=";
+    };
+
+    preConfigure = ''
+      echo "Fixing xtensor.pc.in for Nix compatibility..."
+      find . -name xtensor.pc.in -exec sed -i 's|${prefixVar}/@CMAKE_INSTALL_LIBDIR@|@CMAKE_INSTALL_FULL_LIBDIR@|g' {} \;
+    '';
+  });
+
+  # Latest commits are not compatible, use older version
+  xlinkCompat = xlink.overrideAttrs (old: {
+    src = fetchFromGitHub {
+      owner = "Luxonis";
+      repo = "xlink";
+      rev = "7f5633ab542df632acaf4ccaf5e98d30f984e6e4";
+      hash = "sha256-jZQhH4xZgwM/439GkOr28Xrh1D18vh3jMPiRJR8WdD0=";
+    };
+
+    patches = [ ./001-Xlink-Remove-Hunter.patch ];
+
+    postInstall = ''
+      mkdir -p $out/include
+      mkdir -p $share/examples
+      mkdir -p $share/tests
+
+      cp -r $src/include/* $out/include/
+
+      examples=(
+        "boot_firmware"
+        "list_devices"
+        "boot_bootloader"
+        "search_devices"
+        "Makefile"
+        "device_connect_reset"
+      )
+
+      find $buildDir
+      for file in "''${examples[@]}"; do
+        cp examples/$file $share/examples/$file
+      done
+    '';
+  });
+
+  opencv4WithGtk = opencv4.override {
+    enableGtk2 = true; # For GTK2 support
+    enableGtk3 = true; # For GTK3 support
+  };
+
+  pyOpencv4WithGtk = python3Packages.opencv4.override {
+    enableGtk2 = true; # For GTK2 support
+    enableGtk3 = true; # For GTK3 support
+  };
+
+  rerun_sdk = fetchzip {
+    url = "https://github.com/rerun-io/rerun/releases/download/0.16.1/rerun_cpp_sdk.zip";
+    hash = "sha256-tYwcRjlU8m+OHkwdbQeM+X5outF0NFbj8Ee3y5h9+l0=";
+    stripRoot = false; # Important for zip files to preserve the directory structure
+  };
+
+  samplesLib = pkgs.callPackage ./samples.nix { };
+
+  inherit (python3Packages)
+    numpy
+    mypy
+    docformatter
+    pybind11
+    pybind11-stubgen
+    ;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "depthai-core";
+  version = "3.0.0-beta.1";
+
+  src = fetchFromGitHub {
+    owner = "luxonis";
+    repo = "depthai-core";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I8R+sdF0QWvJEQxaP8b9sncW3fOooyv8LKmRqRAX42c=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # Offine build
+    (fetchpatch {
+      url = "https://github.com/luxonis/depthai-core/pull/1303/commits/5340a086445282f121dfe25966e00bf13dd4ef67.patch";
+      hash = "sha256-JoNaYJ4j7upBLvf2tfQE5Fh7KRr2FO+is0eselzqwIE=";
+    })
+    # CMake system install and fix RPATH
+    (fetchpatch {
+      url = "https://github.com/luxonis/depthai-core/pull/1309/commits/3caf449df59ea245797f4363da53149ef2978897.patch";
+      hash = "sha256-J2NrGjWMeH4ks9cSfa+vtm4UTRM7Wp//0F/q+u/aKCs=";
+    })
+
+    ./0001-nixos-specific-patches.patch
+    ./0002-cmake-Add-option-to-enable-3rdparty-dependencies.patch
+
+    # NOTE: Already merged in 'v3_develop' https://github.com/luxonis/depthai-core/pull/1329
+    ./0003-fix-include-directory-tests.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    clang-tools
+    git
+    pkg-config
+  ];
+
+  buildInputs = [
+    gcc-unwrapped.lib # provides libstdc++.so.6
+    argparse
+    boost186
+    libusb1.dev
+    libpng
+    magic-enum
+    opencv4WithGtk
+    xorg.libX11
+    httplib
+    openssl
+    protobuf_21
+    cproto
+    xtensorCompat
+    xtl
+    samplesLib
+    nlohmann_json
+    libnop
+    websocketpp
+    mp4v2
+    neargye-semver
+    backward-cpp
+    spdlog
+    yaml-cpp
+    apriltag
+    xlinkCompat
+    cpr
+    fp16
+    nanorpc
+    curl.dev
+    mp4v2
+    pcl
+    eigen
+    jsoncpp
+    fmt
+    mcap
+    libarchive
+    bzip2
+    lz4
+    xz
+    zlib
+    depthai-data
+    ws-protocolCompat
+    catch2_3WithSharedLibs
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    pybind11
+    pybind11-stubgen
+    docformatter
+    mypy
+    pyOpencv4WithGtk
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "DEPTHAI_ENABLE_LIBUSB" true)
+    (lib.cmakeBool "DEPTHAI_XLINK_LOCAL" false)
+    (lib.cmakeBool "DEPTHAI_FETCH_ARTIFACTS" false)
+    (lib.cmakeBool "DEPTHAI_ENABLE_3RDPARTY" false)
+    (lib.cmakeBool "DEPTHAI_ENABLE_FW_DOWNLOAD" false)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_RERUN_SDK" "${rerun_sdk}")
+    (lib.cmakeFeature "CMAKE_INCLUDE_PATH" "include/3rdparty")
+    (lib.cmakeBool "DEPTHAI_BOOTSTRAP_VCPKG" false)
+    (lib.cmakeBool "DEPTHAI_BOOTSTRAP_VCPKG" false)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "DEPTHAI_PCL_SUPPORT" true)
+    (lib.cmakeBool "DEPTHAI_XTENSOR_SUPPORT" true)
+    (lib.cmakeBool "DEPTHAI_XTENSOR_EXTERNAL" true)
+    (lib.cmakeBool "DEPTHAI_JSON_EXTERNAL" true)
+    (lib.cmakeBool "DEPTHAI_LIBNOP_EXTERNAL" true)
+    (lib.cmakeBool "DEPTHAI_BUILD_PYTHON" true)
+    (lib.cmakeBool "DEPTHAI_PYTHON_ENABLE_TESTS" true)
+    (lib.cmakeBool "DEPTHAI_INSTALL" true)
+
+    (lib.cmakeBool "DEPTHAI_ENABLE_MP4V2" false)
+
+    # NOTE: Not yet packaged
+    (lib.cmakeBool "DEPTHAI_BASALT_SUPPORT" false)
+
+    # NOTE: MR to fix the broken package
+    (lib.cmakeBool "DEPTHAI_RTABMAP_SUPPORT" false)
+
+    # NOTE: Does not have CMake file under /lib
+    (lib.cmakeBool "DEPTHAI_ENABLE_CURL" false)
+
+    (lib.cmakeBool "DEPTHAI_ENABLE_BACKWARD" true)
+
+    # Note: as they run in parallel they require lot of RAM
+    (lib.cmakeBool "DEPTHAI_BUILD_TESTS" true)
+    (lib.cmakeBool "DEPTHAI_TEST_EXAMPLES" true)
+
+    # Fixme: requires 'rerun.hpp' which is part of rerun_cpp_sdk.zip
+    (lib.cmakeBool "DEPTHAI_BUILD_EXAMPLES" false)
+  ];
+
+  postPatch =
+    if stdenv.isDarwin then
+      ''
+        name=$(basename $TMP)
+        #substituteInPlace CMakeLists.txt --replace-fail "@NIX_PATH@" "/tmp/$name/source/build/resources/"
+
+        mkdir -p /tmp/$name/source/build/resources
+         # NOTE: Replace with symlink?
+        cp ${depthai-data}/share/resources/* /tmp/$name/source/build/resources
+
+        # Remove all but nanorpc in 3rdparty directory
+        find 3rdparty -maxdepth 1 -type d -not -name "." -not -name "nanorpc" -exec rm -rf {} \;
+      ''
+    else
+      ''
+        #substituteInPlace CMakeLists.txt --replace-fail "@NIX_PATH@" "/build/source/build/resources/"
+
+        mkdir -p /build/source/build/resources
+        # NOTE: Replace with symlink?
+        cp ${depthai-data}/share/resources/* /build/source/build/resources
+
+        # Remove all but nanorpc in 3rdparty directory
+        cd include/3rdparty
+        find . -maxdepth 1 -type d -not -name "." -not -name "nanorpc" -exec rm -rf {} \;
+        cd ../..
+      '';
+
+  meta = {
+    description = "Core C++ library for Luxonis OAK devices";
+    homepage = "https://github.com/luxonis/depthai-core";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ phodina ];
+  };
+})
diff --git a/pkgs/by-name/de/depthai-core/samples.nix b/pkgs/by-name/de/depthai-core/samples.nix
new file mode 100644
index 000000000000..48861b43a439
--- /dev/null
+++ b/pkgs/by-name/de/depthai-core/samples.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "samples";
+  version = "unstable-2025-01-23";
+
+  src = fetchFromGitHub {
+    owner = "oliora";
+    repo = "samples";
+    rev = "58dead450bdac418fc55dfc512b8411556f51c0e";
+    sha256 = "sha256-9rLG4Kg+YrGUCeIUys52oNQ+eTTycHtO81u9SQiOxEE=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/include/
+
+    cp spimpl.h $out/include/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Header-only C++ library for various samples";
+    homepage = "https://github.com/oliora/samples";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ phodina ];
+  };
+})
