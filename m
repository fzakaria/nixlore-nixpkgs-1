From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/74] qgroundcontrol: use real nixpkgs packages instead of CPM vendoring
Date: Fri, 30 May 2025 06:59:39 +0000
Message-ID: <412266.patch.bc1e8b4fc40a@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/bc1e8b4fc40a591f33fdc7b1753592cb1f25ab5a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each of these patches replaces a CPMAddPackage call (which vendors and
recompiles a dependency's sources at build time, requiring network
access and silently drifting from whatever version/overlay nixpkgs
actually has) with find_package against the real nixpkgs derivation:
px4-gpsdrivers, mavlink-c-library-v2, libevents, SDL2 (+ its
game-controller database), xz-embedded/zlib (QGC's "compression"
CPM package), geographiclib and shapelib.

This also drops the perl-based CPMAddPackage-call rewriting for
ulog_cpp and px4-gpsdrivers in favor of cpm-cmake's new setup hook
(CPM_LOCAL_PACKAGES_ONLY), which makes any *remaining*, unpatched
CPMAddPackage call resolve via find_package automatically.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/qg/qgroundcontrol/package.nix    |  54 ++-
 .../use-nixpkgs-compression.patch             |  75 ++++
 .../use-nixpkgs-geographiclib.patch           |  36 ++
 .../use-nixpkgs-libevents.patch               |  24 ++
 .../qgroundcontrol/use-nixpkgs-mavlink.patch  |  27 ++
 .../qg/qgroundcontrol/use-nixpkgs-sdl2.patch  |  74 ++++
 .../qgroundcontrol/use-nixpkgs-shapelib.patch |  19 +
 .../qgroundcontrol/use-px4-gpsdrivers.patch   | 388 ++++++++++++++++++
 8 files changed, 686 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-compression.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-geographiclib.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-libevents.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-mavlink.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-sdl2.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-shapelib.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/use-px4-gpsdrivers.patch

diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index 085e77331d38..952835b1c4b1 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -5,7 +5,13 @@
   cmake,
   cpm-cmake,
   geographiclib,
+  libevents,
+  mavlink-c-library-v2,
+  sdl_gamecontrollerdb,
+  shapelib,
   ulog-cpp,
+  xz-embedded,
+  zlib,
   ninja,
   SDL2,
   gst_all_1,
@@ -13,7 +19,6 @@
   pkg-config,
   nix-update-script,
   px4-gpsdrivers,
-  perl,
   qt6,
 }:
 
@@ -34,24 +39,39 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./disable-bad-message.patch # TODO: Upstream
+    # Each of these replaces a CPMAddPackage call (which vendors+recompiles a
+    # dependency's sources at build time, requiring network access) with the
+    # real nixpkgs package, found via find_package.
+    ./use-px4-gpsdrivers.patch
+    ./use-nixpkgs-mavlink.patch
+    ./use-nixpkgs-libevents.patch
+    ./use-nixpkgs-sdl2.patch
+    ./use-nixpkgs-compression.patch
+    ./use-nixpkgs-geographiclib.patch
+    ./use-nixpkgs-shapelib.patch
   ];
 
-  # Unvendor CPM
+  # Unvendor CPM. cpm-cmake's setup hook sets CPM_LOCAL_PACKAGES_ONLY, which
+  # makes every remaining (unpatched) CPMAddPackage call resolve via
+  # find_package against the real nixpkgs packages below instead of
+  # attempting a network fetch (e.g. ulog_cpp, whose upstream CMake project
+  # name happens to already match what find_package needs).
   postPatch = ''
     rm cmake/modules/CPM.cmake
     ln -s ${cpm-cmake}/share/cpm/CPM.cmake cmake/modules/CPM.cmake
 
-    # Replace CPM finds with find_packages
-    # TODO: Find a way to make this substitution that *doesn't* require bringing in perl
-    perl -0777 -i.original -pe 's|CPMAddPackage\([^)]*ulog_cpp[^)]*\)|find_package(ulog_cpp REQUIRED)|' src/AnalyzeView/CMakeLists.txt
-    perl -0777 -i.original -pe 's|CPMAddPackage\([^)]*px4-gpsdrivers[^)]*\)|find_package(px4-gpsdrivers REQUIRED)|' src/GPS/CMakeLists.txt
+    substituteInPlace src/Joystick/CMakeLists.txt \
+      --replace-fail '@SDL_GAMECONTROLLERDB_FILE@' "${sdl_gamecontrollerdb}/share/gamecontrollerdb.txt"
+
+    substituteInPlace src/MAVLink/LibEvents/CMakeLists.txt \
+      --replace-fail '@LIBEVENTS_INCLUDE_DIR@' "${libevents}/include"
   '';
 
   nativeBuildInputs = [
     cmake
+    cpm-cmake
     ninja
     pkg-config
-    perl # TODO: Used for temporary patching
   ] ++ (with qt6; [
     qttools
     wrapQtAppsHook
@@ -79,16 +99,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL2
-    geographiclib # TODO: Investigate why this does not require a patch to the CPMAddPackage
+    geographiclib
+    libevents
+    mavlink-c-library-v2
+    shapelib
     ulog-cpp
     px4-gpsdrivers
-  ] ++ finalAttrs.gstInputs ++ finalAttrs.propagatedBuildInputs;
+    xz-embedded
+    zlib
+  ]
+  ++ finalAttrs.gstInputs
+  ++ finalAttrs.propagatedBuildInputs;
 
   cmakeFlags = [
     # TODO: This needs rationale.
     (lib.cmakeBool "QGC_BUILD_STABLE" true)
-    # Override maximum version to always accept the packaged qr6
-    # TODO: Confirm this is still the case
+    # Override maximum version to always accept the packaged qt6
     (lib.cmakeFeature "QGC_QT_MAXIMUM_VERSION" qt6.qtbase.version)
     # Default install tries to copy Qt files into package
     # TODO: Confirm this is still the case
@@ -98,6 +124,12 @@ stdenv.mkDerivation (finalAttrs: {
     # Tries to download x86_64-only prebuilt binaries
     # TODO: Confirm this is still the case
     (lib.cmakeBool "DISABLE_AIRMAP" true)
+    # Qt's AUTOGEN machinery tries to add_dependencies() on every directly
+    # linked library for its timestamp-tracking target, which fails for any
+    # of them that's a plain IMPORTED target (as find_package Config-mode
+    # targets are, e.g. GeographicLib::GeographicLib) since those have no
+    # build step to depend on. AUTOGEN doesn't need this to work correctly.
+    (lib.cmakeBool "CMAKE_AUTOGEN_ORIGIN_DEPENDS" false)
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-compression.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-compression.patch
new file mode 100644
index 000000000000..e9cf1414f31b
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-compression.patch
@@ -0,0 +1,75 @@
+diff --git a/src/Utilities/Compression/CMakeLists.txt b/src/Utilities/Compression/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/src/Utilities/Compression/CMakeLists.txt
++++ b/src/Utilities/Compression/CMakeLists.txt
+@@ -12,66 +12,12 @@
+ 
+ #===========================================================================#
+ 
+-set(ZLIB_EXTRA_OPTIONS)
+-if(WIN32)
+-    set(ZLIB_EXTRA_OPTIONS
+-        "ZLIB_INSTALL_COMPAT_DLL OFF"
+-    )
+-endif()
+-
+-CPMAddPackage(
+-    NAME zlib
+-    GITHUB_REPOSITORY madler/zlib
+-    GIT_TAG develop
+-    OPTIONS
+-        "ZLIB_BUILD_TESTING OFF"
+-        "ZLIB_BUILD_SHARED OFF"
+-        "ZLIB_BUILD_STATIC ON"
+-        "ZLIB_BUILD_MINIZIP OFF"
+-        "ZLIB_INSTALL OFF"
+-        "ZLIB_PREFIX OFF"
+-        "${ZLIB_EXTRA_OPTIONS}"
+-)
++find_package(ZLIB REQUIRED)
+ 
+-target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE ZLIB::ZLIBSTATIC)
++target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE ZLIB::ZLIB)
+ 
+ #===========================================================================#
+ 
+-CPMAddPackage(
+-    NAME xz-embedded
+-    VERSION 2024-12-30
+-    GITHUB_REPOSITORY tukaani-project/xz-embedded
+-    OPTIONS
+-        "BUILD_SHAPELIB_CONTRIB OFF"
+-        "BUILD_APPS OFF"
+-        "BUILD_TESTING OFF"
+-)
+-
+-qt_add_library(xz STATIC
+-    ${xz-embedded_SOURCE_DIR}/linux/include/linux/xz.h
+-    ${xz-embedded_SOURCE_DIR}/linux/lib/xz/xz_crc32.c
+-    ${xz-embedded_SOURCE_DIR}/linux/lib/xz/xz_crc64.c
+-    ${xz-embedded_SOURCE_DIR}/linux/lib/xz/xz_dec_lzma2.c
+-    ${xz-embedded_SOURCE_DIR}/linux/lib/xz/xz_dec_stream.c
+-    ${xz-embedded_SOURCE_DIR}/linux/lib/xz/xz_lzma2.h
+-    ${xz-embedded_SOURCE_DIR}/linux/lib/xz/xz_private.h
+-    ${xz-embedded_SOURCE_DIR}/linux/lib/xz/xz_stream.h
+-    ${xz-embedded_SOURCE_DIR}/userspace/xz_config.h
+-)
+-
+-target_include_directories(xz
+-    PUBLIC
+-        ${xz-embedded_SOURCE_DIR}/linux/include/linux
+-    PRIVATE
+-        ${xz-embedded_SOURCE_DIR}/linux/lib/xz
+-        ${xz-embedded_SOURCE_DIR}/userspace
+-)
+-
+-target_compile_definitions(xz
+-    PRIVATE
+-        XZ_DEC_ANY_CHECK
+-    PUBLIC
+-        XZ_USE_CRC64
+-)
++find_package(xz-embedded REQUIRED)
+ 
+-target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE xz)
++target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE xz-embedded::xz)
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-geographiclib.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-geographiclib.patch
new file mode 100644
index 000000000000..4e91830e1779
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-geographiclib.patch
@@ -0,0 +1,36 @@
+diff --git a/src/Utilities/Geo/CMakeLists.txt b/src/Utilities/Geo/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/src/Utilities/Geo/CMakeLists.txt
++++ b/src/Utilities/Geo/CMakeLists.txt
+@@ -8,30 +8,6 @@
+ 
+ #===========================================================================#
+ 
+-CPMAddPackage(
+-    NAME geographiclib
+-    VERSION 2.5
+-    GITHUB_REPOSITORY geographiclib/geographiclib
+-    GIT_TAG r2.5
+-    OPTIONS
+-        "BUILD_BOTH_LIBS OFF"
+-        "BUILD_DOCUMENTATION OFF"
+-        "BUILD_MANPAGES OFF"
+-        "PACKAGE_DEBUG_LIBS OFF"
+-        "APPLE_MULTIPLE_ARCHITECTURES OFF"
+-        "INCDIR OFF"
+-        "BINDIR OFF"
+-        "SBINDIR OFF"
+-        "LIBDIR ${CMAKE_INSTALL_LIBDIR}"
+-        "DLLDIR ${CMAKE_INSTALL_BINDIR}"
+-        "MANDIR OFF"
+-        "CMAKEDIR OFF"
+-        "PKGDIR OFF"
+-        "DOCDIR OFF"
+-        "EXAMPLEDIR OFF"
+-    PATCHES geographiclib.patch
+-)
+-
+-target_compile_options(GeographicLib_STATIC PRIVATE $<$<CXX_COMPILER_ID:MSVC>:/wd9025>)
++find_package(GeographicLib REQUIRED)
+ 
+ target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE GeographicLib::GeographicLib)
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-libevents.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-libevents.patch
new file mode 100644
index 000000000000..bcfa9653a222
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-libevents.patch
@@ -0,0 +1,24 @@
+diff --git a/src/MAVLink/LibEvents/CMakeLists.txt b/src/MAVLink/LibEvents/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/src/MAVLink/LibEvents/CMakeLists.txt
++++ b/src/MAVLink/LibEvents/CMakeLists.txt
+@@ -11,12 +11,11 @@
+ 
+ #===========================================================================#
+ 
+-CPMAddPackage(
+-    NAME libevents
+-    GITHUB_REPOSITORY mavlink/libevents
+-    GIT_TAG main
+-    SOURCE_SUBDIR libs/cpp
+-)
++find_package(libevents REQUIRED)
+ 
+-target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE libevents)
+-target_include_directories(${CMAKE_PROJECT_NAME} PRIVATE ${libevents_SOURCE_DIR}/libs/cpp)
++target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE LibEvents::LibEvents)
++
++# QGC's own libevents_includes.h uses paths like "parse/parser.h" relative to
++# libs/cpp, so (in addition to the libevents include dir itself, brought in
++# by the LibEvents::LibEvents target above) we need .../include/libevents.
++target_include_directories(${CMAKE_PROJECT_NAME} PRIVATE @LIBEVENTS_INCLUDE_DIR@/libevents)
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-mavlink.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-mavlink.patch
new file mode 100644
index 000000000000..14e69123b1bd
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-mavlink.patch
@@ -0,0 +1,27 @@
+diff --git a/src/MAVLink/CMakeLists.txt b/src/MAVLink/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/src/MAVLink/CMakeLists.txt
++++ b/src/MAVLink/CMakeLists.txt
+@@ -33,20 +33,10 @@
+ #         "MAVLINK_VERSION 2.0"
+ # )
+ 
+-CPMAddPackage(
+-    NAME mavlink
+-    GIT_REPOSITORY ${QGC_MAVLINK_GIT_REPO}
+-    GIT_TAG ${QGC_MAVLINK_GIT_TAG}
+-)
++find_package(mavlink-c-library-v2 REQUIRED)
+ 
+ # For QGC all dialects means common and development. Though use of development mavlink code should be restricted to debug builds only.
+-target_include_directories(${CMAKE_PROJECT_NAME}
+-    PRIVATE
+-        ${mavlink_SOURCE_DIR}
+-        ${mavlink_SOURCE_DIR}/all
+-        ${mavlink_SOURCE_DIR}/common
+-        ${mavlink_SOURCE_DIR}/development
+-)
++target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE mavlink-c-library-v2::mavlink)
+ 
+ # if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
+ #   target_compile_options(comm PRIVATE -Wno-address-of-packed-member)
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-sdl2.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-sdl2.patch
new file mode 100644
index 000000000000..1e6806fc311b
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-sdl2.patch
@@ -0,0 +1,74 @@
+diff --git a/src/Joystick/CMakeLists.txt b/src/Joystick/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/src/Joystick/CMakeLists.txt
++++ b/src/Joystick/CMakeLists.txt
+@@ -27,65 +27,14 @@
+ 
+ #===========================================================================#
+ 
+-CPMAddPackage(
+-    NAME sdl_gamecontrollerdb
+-    GITHUB_REPOSITORY mdqinc/SDL_GameControllerDB
+-    GIT_TAG master
+-)
+-
+-set(SDL_GAMECONTROLLERDB_PATH "${sdl_gamecontrollerdb_SOURCE_DIR}/gamecontrollerdb.txt" CACHE FILEPATH "SDL GameControllerDB Path")
++set(SDL_GAMECONTROLLERDB_PATH "@SDL_GAMECONTROLLERDB_FILE@" CACHE FILEPATH "SDL GameControllerDB Path")
+ 
+ #===========================================================================#
+ 
+-set(SDL2_EXTRA_OPTIONS)
+-if(WIN32)
+-    set(SDL2_EXTRA_OPTIONS
+-        "SDL_DIRECTX OFF"
+-        "SDL_XINPUT ON"
+-    )
+-endif()
+-
+-CPMAddPackage(
+-    NAME SDL2
+-    VERSION 2.32.4
+-    GITHUB_REPOSITORY libsdl-org/SDL
+-    GIT_TAG release-2.32.4
+-    OPTIONS
+-        "SDL2_DISABLE_INSTALL ON"
+-        "SDL2_DISABLE_INSTALL ON"
+-        "SDL2_DISABLE_UNINSTALL ON"
+-        "SDL2_DISABLE_SDL2MAIN ON"
+-        "SDL_SHARED OFF"
+-        "SDL_STATIC ON"
+-        "SDL_TEST OFF"
+-        "SDL_ATOMIC ON"
+-        "SDL_AUDIO OFF"
+-        "SDL_CPUINFO ON"
+-        "SDL_EVENTS ON"
+-        "SDL_FILE OFF"
+-        "SDL_FILESYSTEM OFF"
+-        "SDL_HAPTIC ON"
+-        "SDL_HIDAPI ON"
+-        "SDL_JOYSTICK ON"
+-        "SDL_LOADSO ON"
+-        "SDL_LOCALE OFF"
+-        "SDL_MISC OFF"
+-        "SDL_POWER ON"
+-        "SDL_RENDER OFF"
+-        "SDL_SENSOR OFF"
+-        "SDL_THREADS ON"
+-        "SDL_TIMERS OFF"
+-        "SDL_VIDEO OFF"
+-        "SDL_3DNOW OFF"
+-        "SDL_DBUS OFF"
+-        "SDL_IBUS OFF"
+-        "SDL_MMX OFF"
+-        "SDL_VIRTUAL_JOYSTICK ON"
+-        "${SDL2_EXTRA_OPTIONS}"
+-)
++find_package(SDL2 REQUIRED)
+ 
+-target_compile_definitions(SDL2-static PRIVATE SDL_MAIN_HANDLED)
+-target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE SDL2::SDL2-static)
++target_compile_definitions(${CMAKE_PROJECT_NAME} PRIVATE SDL_MAIN_HANDLED)
++target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE SDL2::SDL2)
+ 
+ # Default list of config overrides - TODO: Add to Custom Build Options
+ # set(ENV{SDL_GAMECONTROLLERCONFIG}
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-shapelib.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-shapelib.patch
new file mode 100644
index 000000000000..d887009f6b51
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-shapelib.patch
@@ -0,0 +1,19 @@
+diff --git a/src/Utilities/Shape/CMakeLists.txt b/src/Utilities/Shape/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/src/Utilities/Shape/CMakeLists.txt
++++ b/src/Utilities/Shape/CMakeLists.txt
+@@ -14,14 +14,4 @@
+ 
+ #===========================================================================#
+ 
+-CPMAddPackage(
+-    NAME Shapelib
+-    VERSION 1.6.1
+-    GITHUB_REPOSITORY OSGeo/shapelib
+-    OPTIONS
+-        "BUILD_SHAPELIB_CONTRIB OFF"
+-        "BUILD_APPS OFF"
+-        "BUILD_TESTING OFF"
+-)
+-
+ target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE shp)
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-px4-gpsdrivers.patch b/pkgs/by-name/qg/qgroundcontrol/use-px4-gpsdrivers.patch
new file mode 100644
index 000000000000..2c6cf9ab83f2
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/use-px4-gpsdrivers.patch
@@ -0,0 +1,388 @@
+diff --git a/src/GPS/CMakeLists.txt b/src/GPS/CMakeLists.txt
+index 4b75ad4..7e558ef 100644
+--- a/src/GPS/CMakeLists.txt
++++ b/src/GPS/CMakeLists.txt
+@@ -14,9 +14,6 @@
+         GPSRTKFactGroup.h
+         RTCMMavlink.cc
+         RTCMMavlink.h
+-        satellite_info.h
+-        sensor_gnss_relative.h
+-        sensor_gps.h
+ )
+ 
+ target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE Qt6::Core)
+@@ -25,20 +22,6 @@
+ 
+ #===========================================================================#
+ 
+-CPMAddPackage(
+-    NAME px4-gpsdrivers
+-    GITHUB_REPOSITORY PX4/PX4-GPSDrivers
+-    GIT_TAG main
+-    SOURCE_SUBDIR src
+-)
+-
+-file(GLOB GPS_DRIVERS_SOURCES "${px4-gpsdrivers_SOURCE_DIR}/src/*")
+-target_sources(${CMAKE_PROJECT_NAME}
+-    PRIVATE
+-        definitions.h
+-        ${GPS_DRIVERS_SOURCES}
+-)
+-
+-target_compile_definitions(${CMAKE_PROJECT_NAME} PRIVATE GPS_DEFINITIONS_HEADER=<${CMAKE_CURRENT_SOURCE_DIR}/definitions.h>)
++find_package(px4-gpsdrivers REQUIRED)
+ 
+-target_include_directories(${CMAKE_PROJECT_NAME} PRIVATE ${px4-gpsdrivers_SOURCE_DIR}/src)
++target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE px4-gpsdrivers::gps)
+diff --git a/src/GPS/GPSProvider.h b/src/GPS/GPSProvider.h
+index 1111111..2222222 100644
+--- a/src/GPS/GPSProvider.h
++++ b/src/GPS/GPSProvider.h
+@@ -11,16 +11,13 @@
+ 
+ #include <QtCore/QByteArray>
+ #include <QtCore/QLoggingCategory>
+-#include <QtCore/QMetaType>
+ #include <QtCore/QObject>
+ #include <QtCore/QString>
+ #include <QtCore/QThread>
+ 
+ #include <gps_helper.h>
+ 
+-#include "satellite_info.h"
+-#include "sensor_gnss_relative.h"
+-#include "sensor_gps.h"
++#include "GPSMetaTypes.h"
+ 
+ Q_DECLARE_LOGGING_CATEGORY(GPSProviderLog)
+ 
+diff --git a/src/GPS/GPSRtk.h b/src/GPS/GPSRtk.h
+index 4e69c84..83a4220 100644
+--- a/src/GPS/GPSRtk.h
++++ b/src/GPS/GPSRtk.h
+@@ -13,9 +13,7 @@
+ #include <QtCore/QObject>
+ #include <QtCore/QString>
+ 
+-#include "satellite_info.h"
+-#include "sensor_gnss_relative.h"
+-#include "sensor_gps.h"
++#include "GPSMetaTypes.h"
+ 
+ Q_DECLARE_LOGGING_CATEGORY(GPSRtkLog)
+ 
+diff --git a/src/GPS/GPSMetaTypes.h b/src/GPS/GPSMetaTypes.h
+new file mode 100644
+index 0000000..1111111
+--- /dev/null
++++ b/src/GPS/GPSMetaTypes.h
+@@ -0,0 +1,20 @@
++/****************************************************************************
++ *
++ * (c) 2009-2024 QGROUNDCONTROL PROJECT <http://www.qgroundcontrol.org>
++ *
++ * QGroundControl is licensed according to the terms in the file
++ * COPYING.md in the root of the source code directory.
++ *
++ ****************************************************************************/
++
++#pragma once
++
++#include "satellite_info.h"
++#include "sensor_gnss_relative.h"
++#include "sensor_gps.h"
++
++#include <QtCore/QMetaType>
++
++Q_DECLARE_METATYPE(satellite_info_s)
++Q_DECLARE_METATYPE(sensor_gnss_relative_s)
++Q_DECLARE_METATYPE(sensor_gps_s)
+diff --git a/src/GPS/definitions.h b/src/GPS/definitions.h
+deleted file mode 100644
+index 1111111..0000000
+--- a/src/GPS/definitions.h
++++ /dev/null
+@@ -1,94 +0,0 @@
+-/****************************************************************************
+- *
+- * (c) 2009-2024 QGROUNDCONTROL PROJECT <http://www.qgroundcontrol.org>
+- *
+- * QGroundControl is licensed according to the terms in the file
+- * COPYING.md in the root of the source code directory.
+- *
+- ****************************************************************************/
+-
+-/****************************************************************************
+- *
+- *   Copyright (c) 2016 PX4 Development Team. All rights reserved.
+- *
+- * Redistribution and use in source and binary forms, with or without
+- * modification, are permitted provided that the following conditions
+- * are met:
+- *
+- * 1. Redistributions of source code must retain the above copyright
+- *    notice, this list of conditions and the following disclaimer.
+- * 2. Redistributions in binary form must reproduce the above copyright
+- *    notice, this list of conditions and the following disclaimer in
+- *    the documentation and/or other materials provided with the
+- *    distribution.
+- * 3. Neither the name PX4 nor the names of its contributors may be
+- *    used to endorse or promote products derived from this software
+- *    without specific prior written permission.
+- *
+- * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
+- * "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
+- * LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
+- * FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE
+- * COPYRIGHT OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT,
+- * INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING,
+- * BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS
+- * OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED
+- * AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
+- * LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN
+- * ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
+- * POSSIBILITY OF SUCH DAMAGE.
+- *
+- ****************************************************************************/
+-
+-/**
+- * @file definitions.h
+- * common platform-specific definitions & abstractions for gps
+- * @author Beat Küng <beat-kueng@gmx.net>
+- */
+-
+-#pragma once
+-
+-#include <QtCore/QtGlobal>
+-#include <QtCore/QDateTime>
+-#include <QtCore/QLoggingCategory>
+-#include <QtCore/QThread>
+-
+-#include "sensor_gps.h"
+-#include "sensor_gnss_relative.h"
+-#include "satellite_info.h"
+-
+-Q_DECLARE_LOGGING_CATEGORY(GPSDriversLog)
+-
+-#define GPS_INFO(...) qCInfo(GPSDriversLog, __VA_ARGS__)
+-#define GPS_WARN(...) qCWarning(GPSDriversLog, __VA_ARGS__)
+-#define GPS_ERR(...) qCCritical(GPSDriversLog, __VA_ARGS__)
+-
+-#define M_DEG_TO_RAD (M_PI / 180.0)
+-#define M_RAD_TO_DEG (180.0 / M_PI)
+-#define M_DEG_TO_RAD_F 0.0174532925f
+-#define M_RAD_TO_DEG_F 57.2957795f
+-
+-#define M_PI_2_F 0.63661977f
+-
+-#ifdef _WIN32
+-#if (_MSC_VER < 1900)
+-struct timespec
+-{
+-    time_t tv_sec;
+-    long tv_nsec;
+-};
+-#else
+-#include <time.h>
+-#endif
+-#endif
+-
+-static inline void gps_usleep(unsigned long usecs)
+-{
+-    QThread::usleep(usecs);
+-}
+-
+-typedef uint64_t gps_abstime;
+-static inline gps_abstime gps_absolute_time()
+-{
+-    return (QDateTime::currentMSecsSinceEpoch() * 1000);
+-}
+diff --git a/src/GPS/sensor_gps.h b/src/GPS/sensor_gps.h
+deleted file mode 100644
+index 1111111..0000000
+--- a/src/GPS/sensor_gps.h
++++ /dev/null
+@@ -1,90 +0,0 @@
+-/****************************************************************************
+- *
+- * (c) 2009-2024 QGROUNDCONTROL PROJECT <http://www.qgroundcontrol.org>
+- *
+- * QGroundControl is licensed according to the terms in the file
+- * COPYING.md in the root of the source code directory.
+- *
+- ****************************************************************************/
+-
+-/* https://github.com/PX4/Firmware/blob/master/msg/SensorGps.msg */
+-
+-#pragma once
+-
+-#include <stdint.h>
+-
+-#include <QtCore/QMetaType>
+-
+-struct sensor_gps_s
+-{
+-	uint64_t timestamp;
+-	uint64_t timestamp_sample;
+-
+-	uint32_t device_id;
+-
+-	double latitude_deg;
+-	double longitude_deg;
+-	double altitude_msl_m;
+-	double altitude_ellipsoid_m;
+-
+-	float s_variance_m_s;
+-	float c_variance_rad;
+-
+-	static constexpr uint8_t FIX_TYPE_NONE = 1;
+-	static constexpr uint8_t FIX_TYPE_2D = 2;
+-	static constexpr uint8_t FIX_TYPE_3D = 3;
+-	static constexpr uint8_t FIX_TYPE_RTCM_CODE_DIFFERENTIAL = 4;
+-	static constexpr uint8_t FIX_TYPE_RTK_FLOAT = 5;
+-	static constexpr uint8_t FIX_TYPE_RTK_FIXED = 6;
+-	static constexpr uint8_t FIX_TYPE_EXTRAPOLATED = 8;
+-	uint8_t fix_type;
+-
+-	float eph;
+-	float epv;
+-
+-	float hdop;
+-	float vdop;
+-
+-	int32_t noise_per_ms;
+-	uint16_t automatic_gain_control;
+-
+-	static constexpr uint8_t JAMMING_STATE_UNKNOWN = 0;
+-	static constexpr uint8_t JAMMING_STATE_OK = 1;
+-	static constexpr uint8_t JAMMING_STATE_WARNING = 2;
+-	static constexpr uint8_t JAMMING_STATE_CRITICAL = 3;
+-	uint8_t jamming_state;
+-	int32_t jamming_indicator;
+-
+-	static constexpr uint8_t SPOOFING_STATE_UNKNOWN = 0;
+-	static constexpr uint8_t SPOOFING_STATE_NONE = 1;
+-	static constexpr uint8_t SPOOFING_STATE_INDICATED = 2;
+-	static constexpr uint8_t SPOOFING_STATE_MULTIPLE = 3;
+-	uint8_t spoofing_state;
+-
+-	float vel_m_s;
+-	float vel_n_m_s;
+-	float vel_e_m_s;
+-	float vel_d_m_s;
+-	float cog_rad;
+-	bool vel_ned_valid;
+-
+-	int32_t timestamp_time_relative;
+-	uint64_t time_utc_usec;
+-
+-	uint8_t satellites_used;
+-
+-	float heading;
+-	float heading_offset;
+-	float heading_accuracy;
+-
+-	float rtcm_injection_rate;
+-	uint8_t selected_rtcm_instance;
+-
+-	bool rtcm_crc_failed;
+-
+-	static constexpr uint8_t RTCM_MSG_USED_UNKNOWN = 0;
+-	static constexpr uint8_t RTCM_MSG_USED_NOT_USED = 1;
+-	static constexpr uint8_t RTCM_MSG_USED_USED = 2;
+-	uint8_t rtcm_msg_used;
+-};
+-Q_DECLARE_METATYPE(sensor_gps_s);
+diff --git a/src/GPS/satellite_info.h b/src/GPS/satellite_info.h
+deleted file mode 100644
+index 1111111..0000000
+--- a/src/GPS/satellite_info.h
++++ /dev/null
+@@ -1,31 +0,0 @@
+-/****************************************************************************
+- *
+- * (c) 2009-2024 QGROUNDCONTROL PROJECT <http://www.qgroundcontrol.org>
+- *
+- * QGroundControl is licensed according to the terms in the file
+- * COPYING.md in the root of the source code directory.
+- *
+- ****************************************************************************/
+-
+-/* https://github.com/PX4/Firmware/blob/master/msg/SatelliteInfo.msg */
+-
+-#pragma once
+-
+-#include <stdint.h>
+-
+-#include <QtCore/QMetaType>
+-
+-struct satellite_info_s
+-{
+-	uint64_t timestamp;
+-	static constexpr uint8_t SAT_INFO_MAX_SATELLITES = 20;
+-
+-	uint8_t count;
+-	uint8_t svid[20];
+-	uint8_t used[20];
+-	uint8_t elevation[20];
+-	uint8_t azimuth[20];
+-	uint8_t snr[20];
+-	uint8_t prn[20];
+-};
+-Q_DECLARE_METATYPE(satellite_info_s);
+diff --git a/src/GPS/sensor_gnss_relative.h b/src/GPS/sensor_gnss_relative.h
+deleted file mode 100644
+index 1111111..0000000
+--- a/src/GPS/sensor_gnss_relative.h
++++ /dev/null
+@@ -1,49 +0,0 @@
+-/****************************************************************************
+- *
+- * (c) 2009-2024 QGROUNDCONTROL PROJECT <http://www.qgroundcontrol.org>
+- *
+- * QGroundControl is licensed according to the terms in the file
+- * COPYING.md in the root of the source code directory.
+- *
+- ****************************************************************************/
+-
+-/* https://github.com/PX4/Firmware/blob/master/msg/SensorGnssRelative.msg */
+-
+-#pragma once
+-
+-#include <stdint.h>
+-
+-#include <QtCore/QMetaType>
+-
+-struct sensor_gnss_relative_s
+-{
+-	uint64_t timestamp;
+-	uint64_t timestamp_sample;
+-
+-	uint32_t device_id;
+-
+-	uint64_t time_utc_usec;
+-
+-	uint16_t reference_station_id;
+-
+-	float position[3];
+-	float position_accuracy[3];
+-
+-	float heading;
+-	float heading_accuracy;
+-
+-	float position_length;
+-	float accuracy_length;
+-
+-	bool gnss_fix_ok;
+-	bool differential_solution;
+-	bool relative_position_valid;
+-	bool carrier_solution_floating;
+-	bool carrier_solution_fixed;
+-	bool moving_base_mode;
+-	bool reference_position_miss;
+-	bool reference_observations_miss;
+-	bool heading_valid;
+-	bool relative_position_normalized;
+-};
+-Q_DECLARE_METATYPE(sensor_gnss_relative_s);
