From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/74] px4-gpsdrivers: init at 0-unstable-2025-03-25
Date: Fri, 30 May 2025 06:59:23 +0000
Message-ID: <412266.patch.c7d285f09370@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/c7d285f09370d7b8123746c1b10430aef70e2450
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../px/px4-gpsdrivers/build-overhaul.patch    | 111 ++++++++++++++++++
 pkgs/by-name/px/px4-gpsdrivers/package.nix    |  43 +++++++
 2 files changed, 154 insertions(+)
 create mode 100644 pkgs/by-name/px/px4-gpsdrivers/build-overhaul.patch
 create mode 100644 pkgs/by-name/px/px4-gpsdrivers/package.nix

diff --git a/pkgs/by-name/px/px4-gpsdrivers/build-overhaul.patch b/pkgs/by-name/px/px4-gpsdrivers/build-overhaul.patch
new file mode 100644
index 000000000000..238aab6a5447
--- /dev/null
+++ b/pkgs/by-name/px/px4-gpsdrivers/build-overhaul.patch
@@ -0,0 +1,111 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index ec078d6..f9816d0 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,30 +1,84 @@
+ cmake_minimum_required(VERSION 3.16)
++project(px4-gpsdrivers VERSION 1.0 LANGUAGES CXX)
+ 
+-project(gps-parser-test CXX)
++option(BUILD_SHARED_LIBS "Build shared libraries" OFF)
+ 
+ set(CMAKE_CXX_STANDARD 17)
+ set(CMAKE_CXX_STANDARD_REQUIRED ON)
+ 
+-add_executable(gps-parser-test
+-    gps-parser-test.cpp
+-    src/unicore.cpp
++set(GPS_SOURCES
++    src/ashtech.cpp
+     src/crc.cpp
++    src/emlid_reach.cpp
++    src/femtomes.cpp
++    src/gps_helper.cpp
++    src/mtk.cpp
++    src/nmea.cpp
++    src/rtcm.cpp
++    src/sbf.cpp
++    src/ubx.cpp
++    src/unicore.cpp
+ )
++if(BUILD_SHARED_LIBS)
++    add_library(gps SHARED ${GPS_SOURCES})
++else()
++    add_library(gps STATIC ${GPS_SOURCES})
++endif()
+ 
+-target_compile_options(gps-parser-test
+-    PRIVATE
+-    -Wall
+-    -Wextra
+-    -Wconversion
+-    -Wpedantic
++target_include_directories(gps
++    PUBLIC
++        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/src>
++        $<INSTALL_INTERFACE:include/${PROJECT_NAME}>
+ )
+ 
+-target_include_directories(gps-parser-test
+-    PRIVATE
+-    src/
++set_target_properties(gps PROPERTIES POSITION_INDEPENDENT_CODE ON)
++
++add_library(${PROJECT_NAME}::gps ALIAS gps)
++
++install(TARGETS gps
++    EXPORT ${PROJECT_NAME}Targets
++    ARCHIVE DESTINATION lib
++    LIBRARY DESTINATION lib
++    RUNTIME DESTINATION bin
++)
++
++install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/src/
++    DESTINATION include/${PROJECT_NAME}
++    FILES_MATCHING PATTERN "*.h"
++)
++
++install(EXPORT ${PROJECT_NAME}Targets
++    FILE ${PROJECT_NAME}Targets.cmake
++    NAMESPACE ${PROJECT_NAME}::
++    DESTINATION lib/cmake/${PROJECT_NAME}
++)
++
++include(CMakePackageConfigHelpers)
++
++write_basic_package_version_file(
++    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
++    VERSION ${PROJECT_VERSION}
++    COMPATIBILITY AnyNewerVersion
++)
++
++configure_package_config_file(
++    "${CMAKE_CURRENT_SOURCE_DIR}/cmake/${PROJECT_NAME}Config.cmake.in"
++    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
++    INSTALL_DESTINATION lib/cmake/${PROJECT_NAME}
++)
++
++install(FILES
++    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
++    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
++    DESTINATION lib/cmake/${PROJECT_NAME}
+ )
+ 
+ include(CTest)
+ enable_testing()
+ 
++add_executable(gps-parser-test
++    gps-parser-test.cpp
++)
++
++target_link_libraries(gps-parser-test PRIVATE ${PROJECT_NAME}::gps)
+ add_test(NAME GPSParserTest COMMAND gps-parser-test)
+diff --git a/cmake/px4-gpsdriversConfig.cmake.in b/cmake/px4-gpsdriversConfig.cmake.in
+new file mode 100644
+index 0000000..1497c36
+--- /dev/null
++++ b/cmake/px4-gpsdriversConfig.cmake.in
+@@ -0,0 +1,3 @@
++@PACKAGE_INIT@
++
++include("${CMAKE_CURRENT_LIST_DIR}/${PROJECT_NAME}Targets.cmake")
diff --git a/pkgs/by-name/px/px4-gpsdrivers/package.nix b/pkgs/by-name/px/px4-gpsdrivers/package.nix
new file mode 100644
index 000000000000..d94096110386
--- /dev/null
+++ b/pkgs/by-name/px/px4-gpsdrivers/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qgroundcontrol,
+  cmake,
+  nix-update-script,
+}:
+
+# TODO: This seems QGC specific; need to perform another overhaul to make it build independently
+stdenv.mkDerivation (finalAttrs: {
+  pname = "px4-gpsdrivers";
+  version = "0-unstable-2025-03-25";
+
+  src = fetchFromGitHub {
+    owner = "PX4";
+    repo = "PX4-GPSDrivers";
+    rev = "4cea5de87ce7e2a52e5289bd3639fd8eb770eafa";
+    hash = "sha256-4wqbfcbZvxBEaCPxA1hSxKTWE8tH/fkCJ+lcuPKCPsU=";
+  };
+
+  qgcSrc = (qgroundcontrol.override { px4-gpsdrivers = null; }).src;
+
+  patches = [
+    ./build-overhaul.patch # TODO: Upstream
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Platform independent GPS drivers";
+    homepage = "https://github.com/PX4/PX4-GPSDrivers";
+    platforms = lib.platforms.all;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
