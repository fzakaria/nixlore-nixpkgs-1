From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/74] qgroundcontrol: rewrite CPM-replacement patches for v5.1.5
Date: Fri, 30 May 2025 06:59:58 +0000
Message-ID: <412266.patch.8997d6d97aeb@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/8997d6d97aeb099531fa76d5f5d7e74af182606c
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mavlink/libevents/geographiclib/shapelib all moved files or changed shape
since v5.0.2; rewrite each patch for the new paths/content. Upstream also
migrated Joystick's vendored SDL2 to SDL3 (and moved it to its own
src/Utilities/SDL/CMakeLists.txt), so use-nixpkgs-sdl2.patch is replaced
with use-nixpkgs-sdl3.patch.

use-nixpkgs-compression.patch is dropped entirely: v5.1.5's
src/Utilities/Compression/CMakeLists.txt already has a proper
if(<name>_ADDED)...elseif(NOT <name>_FOUND) dual path for ZLIB/LibLZMA/
zstd/LibArchive, so once cpm-cmake's own <NAME>_FOUND-propagation bug is
fixed (see the cpm-cmake commit), this resolves automatically with no
patch needed.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../use-nixpkgs-compression.patch             |  75 ----------
 .../use-nixpkgs-geographiclib.patch           |  65 +++++++--
 .../use-nixpkgs-libevents.patch               |  41 +++---
 .../qgroundcontrol/use-nixpkgs-mavlink.patch  |  82 +++++++++--
 .../qg/qgroundcontrol/use-nixpkgs-sdl2.patch  |  74 ----------
 .../qg/qgroundcontrol/use-nixpkgs-sdl3.patch  | 128 ++++++++++++++++++
 .../qgroundcontrol/use-nixpkgs-shapelib.patch |  30 ++--
 7 files changed, 297 insertions(+), 198 deletions(-)
 delete mode 100644 pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-compression.patch
 delete mode 100644 pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-sdl2.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-sdl3.patch

diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-compression.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-compression.patch
deleted file mode 100644
index e9cf1414f31b..000000000000
--- a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-compression.patch
+++ /dev/null
@@ -1,75 +0,0 @@
-diff --git a/src/Utilities/Compression/CMakeLists.txt b/src/Utilities/Compression/CMakeLists.txt
-index 1111111..2222222 100644
---- a/src/Utilities/Compression/CMakeLists.txt
-+++ b/src/Utilities/Compression/CMakeLists.txt
-@@ -12,66 +12,12 @@
- 
- #===========================================================================#
- 
--set(ZLIB_EXTRA_OPTIONS)
--if(WIN32)
--    set(ZLIB_EXTRA_OPTIONS
--        "ZLIB_INSTALL_COMPAT_DLL OFF"
--    )
--endif()
--
--CPMAddPackage(
--    NAME zlib
--    GITHUB_REPOSITORY madler/zlib
--    GIT_TAG develop
--    OPTIONS
--        "ZLIB_BUILD_TESTING OFF"
--        "ZLIB_BUILD_SHARED OFF"
--        "ZLIB_BUILD_STATIC ON"
--        "ZLIB_BUILD_MINIZIP OFF"
--        "ZLIB_INSTALL OFF"
--        "ZLIB_PREFIX OFF"
--        "${ZLIB_EXTRA_OPTIONS}"
--)
-+find_package(ZLIB REQUIRED)
- 
--target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE ZLIB::ZLIBSTATIC)
-+target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE ZLIB::ZLIB)
- 
- #===========================================================================#
- 
--CPMAddPackage(
--    NAME xz-embedded
--    VERSION 2024-12-30
--    GITHUB_REPOSITORY tukaani-project/xz-embedded
--    OPTIONS
--        "BUILD_SHAPELIB_CONTRIB OFF"
--        "BUILD_APPS OFF"
--        "BUILD_TESTING OFF"
--)
--
--qt_add_library(xz STATIC
--    ${xz-embedded_SOURCE_DIR}/linux/include/linux/xz.h
--    ${xz-embedded_SOURCE_DIR}/linux/lib/xz/xz_crc32.c
--    ${xz-embedded_SOURCE_DIR}/linux/lib/xz/xz_crc64.c
--    ${xz-embedded_SOURCE_DIR}/linux/lib/xz/xz_dec_lzma2.c
--    ${xz-embedded_SOURCE_DIR}/linux/lib/xz/xz_dec_stream.c
--    ${xz-embedded_SOURCE_DIR}/linux/lib/xz/xz_lzma2.h
--    ${xz-embedded_SOURCE_DIR}/linux/lib/xz/xz_private.h
--    ${xz-embedded_SOURCE_DIR}/linux/lib/xz/xz_stream.h
--    ${xz-embedded_SOURCE_DIR}/userspace/xz_config.h
--)
--
--target_include_directories(xz
--    PUBLIC
--        ${xz-embedded_SOURCE_DIR}/linux/include/linux
--    PRIVATE
--        ${xz-embedded_SOURCE_DIR}/linux/lib/xz
--        ${xz-embedded_SOURCE_DIR}/userspace
--)
--
--target_compile_definitions(xz
--    PRIVATE
--        XZ_DEC_ANY_CHECK
--    PUBLIC
--        XZ_USE_CRC64
--)
-+find_package(xz-embedded REQUIRED)
- 
--target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE xz)
-+target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE xz-embedded::xz)
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-geographiclib.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-geographiclib.patch
index 4e91830e1779..bb8b6d2af02f 100644
--- a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-geographiclib.patch
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-geographiclib.patch
@@ -2,15 +2,17 @@ diff --git a/src/Utilities/Geo/CMakeLists.txt b/src/Utilities/Geo/CMakeLists.txt
 index 1111111..2222222 100644
 --- a/src/Utilities/Geo/CMakeLists.txt
 +++ b/src/Utilities/Geo/CMakeLists.txt
-@@ -8,30 +8,6 @@
- 
- #===========================================================================#
+@@ -3,35 +3,48 @@
+     QGCGeo.h
+ )
  
 -CPMAddPackage(
 -    NAME geographiclib
--    VERSION 2.5
+-    VERSION 2.7
 -    GITHUB_REPOSITORY geographiclib/geographiclib
--    GIT_TAG r2.5
+-    GIT_TAG r2.7
+-    # System package installs its config as `GeographicLib`, not `geographiclib`.
+-    FIND_PACKAGE_ARGUMENTS "NAMES GeographicLib"
 -    OPTIONS
 -        "BUILD_BOTH_LIBS OFF"
 -        "BUILD_DOCUMENTATION OFF"
@@ -20,7 +22,7 @@ index 1111111..2222222 100644
 -        "INCDIR OFF"
 -        "BINDIR OFF"
 -        "SBINDIR OFF"
--        "LIBDIR ${CMAKE_INSTALL_LIBDIR}"
+-        "LIBDIR OFF"
 -        "DLLDIR ${CMAKE_INSTALL_BINDIR}"
 -        "MANDIR OFF"
 -        "CMAKEDIR OFF"
@@ -29,8 +31,51 @@ index 1111111..2222222 100644
 -        "EXAMPLEDIR OFF"
 -    PATCHES geographiclib.patch
 -)
--
--target_compile_options(GeographicLib_STATIC PRIVATE $<$<CXX_COMPILER_ID:MSVC>:/wd9025>)
-+find_package(GeographicLib REQUIRED)
++# Try the real package directly first: CPM's own NAMES override
++# (FIND_PACKAGE_ARGUMENTS below) finds GeographicLib's real config file, but
++# GeographicLib's own *-config-version.cmake defensively rejects any match
++# whose CMAKE_FIND_PACKAGE_NAME is not literally "GeographicLib" - which it
++# never is when found via CPM, since CPM's own NAME positional argument
++# (lowercase "geographiclib") is what actually sets that variable. Finding it
++# ourselves first means CPM_LOCAL_PACKAGES_ONLY never falls through to its
++# own (also broken for this exact case, and in the sandbox, fatal)
++# network-fetch fallback below.
++find_package(GeographicLib 2.7 QUIET)
++
++if(NOT GeographicLib_FOUND)
++    CPMAddPackage(
++        NAME geographiclib
++        VERSION 2.7
++        GITHUB_REPOSITORY geographiclib/geographiclib
++        GIT_TAG r2.7
++        # System package installs its config as `GeographicLib`, not `geographiclib`.
++        FIND_PACKAGE_ARGUMENTS "NAMES GeographicLib"
++        OPTIONS
++            "BUILD_BOTH_LIBS OFF"
++            "BUILD_DOCUMENTATION OFF"
++            "BUILD_MANPAGES OFF"
++            "PACKAGE_DEBUG_LIBS OFF"
++            "APPLE_MULTIPLE_ARCHITECTURES OFF"
++            "INCDIR OFF"
++            "BINDIR OFF"
++            "SBINDIR OFF"
++            "LIBDIR OFF"
++            "DLLDIR ${CMAKE_INSTALL_BINDIR}"
++            "MANDIR OFF"
++            "CMAKEDIR OFF"
++            "PKGDIR OFF"
++            "DOCDIR OFF"
++            "EXAMPLEDIR OFF"
++        PATCHES geographiclib.patch
++    )
++endif()
+ 
+-# geographiclib_ADDED is set only when CPM downloads; geographiclib_FOUND when
+-# resolved via find_package (QGC_USE_SYSTEM_LIBS). Either is success.
+-if(NOT geographiclib_ADDED AND NOT geographiclib_FOUND)
++# geographiclib_ADDED is set only when CPM downloads; GeographicLib_FOUND when
++# resolved via find_package (either the direct attempt above or CPM's own).
++if(NOT geographiclib_ADDED AND NOT GeographicLib_FOUND)
+     message(FATAL_ERROR "QGC: geographiclib (required dependency) was not resolved")
+ endif()
  
- target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE GeographicLib::GeographicLib)
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-libevents.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-libevents.patch
index bcfa9653a222..34eaac2be0ff 100644
--- a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-libevents.patch
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-libevents.patch
@@ -2,23 +2,24 @@ diff --git a/src/MAVLink/LibEvents/CMakeLists.txt b/src/MAVLink/LibEvents/CMakeL
 index 1111111..2222222 100644
 --- a/src/MAVLink/LibEvents/CMakeLists.txt
 +++ b/src/MAVLink/LibEvents/CMakeLists.txt
-@@ -11,12 +11,11 @@
- 
- #===========================================================================#
- 
--CPMAddPackage(
--    NAME libevents
--    GITHUB_REPOSITORY mavlink/libevents
--    GIT_TAG main
--    SOURCE_SUBDIR libs/cpp
--)
-+find_package(libevents REQUIRED)
- 
--target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE libevents)
--target_include_directories(${CMAKE_PROJECT_NAME} PRIVATE ${libevents_SOURCE_DIR}/libs/cpp)
-+target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE LibEvents::LibEvents)
-+
-+# QGC's own libevents_includes.h uses paths like "parse/parser.h" relative to
-+# libs/cpp, so (in addition to the libevents include dir itself, brought in
-+# by the LibEvents::LibEvents target above) we need .../include/libevents.
-+target_include_directories(${CMAKE_PROJECT_NAME} PRIVATE @LIBEVENTS_INCLUDE_DIR@/libevents)
+@@ -21,13 +21,11 @@
+ # LibEvents Library Integration
+ # ============================================================================
+ 
+-CPMAddPackage(
+-    NAME libevents
+-    GITHUB_REPOSITORY mavlink/libevents
+-    GIT_TAG 840a88ea226d4eb0fd4c391ce860317422756435
+-    SOURCE_SUBDIR libs/cpp
+-    EXCLUDE_FROM_ALL YES
+-)
++find_package(libevents REQUIRED)
+ 
+-target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE libevents)
+-target_include_directories(${CMAKE_PROJECT_NAME} SYSTEM PRIVATE ${libevents_SOURCE_DIR}/libs/cpp)
++target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE LibEvents::LibEvents)
++
++# QGC's own libevents_includes.h uses paths like "parse/parser.h" relative to
++# libs/cpp, so (in addition to the libevents include dir itself, brought in
++# by the LibEvents::LibEvents target above) we need .../include/libevents.
++target_include_directories(${CMAKE_PROJECT_NAME} SYSTEM PRIVATE @LIBEVENTS_INCLUDE_DIR@/libevents)
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-mavlink.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-mavlink.patch
index 14e69123b1bd..98800133da1d 100644
--- a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-mavlink.patch
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-mavlink.patch
@@ -2,26 +2,86 @@ diff --git a/src/MAVLink/CMakeLists.txt b/src/MAVLink/CMakeLists.txt
 index 1111111..2222222 100644
 --- a/src/MAVLink/CMakeLists.txt
 +++ b/src/MAVLink/CMakeLists.txt
-@@ -33,20 +33,10 @@
- #         "MAVLINK_VERSION 2.0"
- # )
+@@ -30,27 +30,13 @@
+ 
+ message(STATUS "QGC: Building MAVLink")
  
 -CPMAddPackage(
 -    NAME mavlink
 -    GIT_REPOSITORY ${QGC_MAVLINK_GIT_REPO}
 -    GIT_TAG ${QGC_MAVLINK_GIT_TAG}
+-    EXCLUDE_FROM_ALL YES
+-    OPTIONS
+-        "MAVLINK_DIALECT ${QGC_MAVLINK_DIALECT}"
+-        "MAVLINK_VERSION ${QGC_MAVLINK_VERSION}"
+-    # mavgen embeds Python's salted hash() in MAVLINK_*_XML_HASH, making the
+-    # generated headers differ on every run; pin PYTHONHASHSEED for
+-    # deterministic output (keeps moccache/ccache effective).
+-    PATCHES mavlink-deterministic-mavgen.patch
 -)
+-
+-qgc_require_cpm_added(mavlink)
++# The upstream CPMAddPackage here vendors the mavlink/mavlink *source* repo and
++# runs mavgen (Python code generation) against it at configure time; swap it for
++# the real nixpkgs mavlink-c-library-v2 package (mavgen's own pre-generated
++# output, same dialect/dialect.h layout) instead of recompiling/regenerating it.
 +find_package(mavlink-c-library-v2 REQUIRED)
  
- # For QGC all dialects means common and development. Though use of development mavlink code should be restricted to debug builds only.
+-add_dependencies(${CMAKE_PROJECT_NAME} mavlink)
 -target_include_directories(${CMAKE_PROJECT_NAME}
--    PRIVATE
--        ${mavlink_SOURCE_DIR}
--        ${mavlink_SOURCE_DIR}/all
--        ${mavlink_SOURCE_DIR}/common
--        ${mavlink_SOURCE_DIR}/development
+-                           PRIVATE ${mavlink_BINARY_DIR}/include/mavlink
+-                                   ${mavlink_BINARY_DIR}/include/mavlink/${QGC_MAVLINK_DIALECT}
 -)
 +target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE mavlink-c-library-v2::mavlink)
  
- # if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
- #   target_compile_options(comm PRIVATE -Wno-address-of-packed-member)
+ # Generate lightweight MAVLinkEnums.h (enum typedefs only, no message pack/unpack code)
+ # plus MAVLinkEnumsQml.{h,cc} exposing every enum via Q_NAMESPACE/Q_ENUM_NS for QML.
+@@ -58,11 +44,14 @@
+ set(MAVLINK_ENUMS_QML_H "${CMAKE_BINARY_DIR}/MAVLinkEnumsQml.h")
+ set(MAVLINK_ENUMS_QML_CC "${CMAKE_BINARY_DIR}/MAVLinkEnumsQml.cc")
+ set(MAVLINK_ENUMS_GENERATOR "${CMAKE_SOURCE_DIR}/tools/generators/mavlink_enums.py")
++# mavlink-c-library-v2 installs the same mavgen-generated dialect/dialect.h tree
++# the generator expects, just under its own include prefix rather than a CPM
++# build dir.
+ add_custom_command(
+     OUTPUT "${MAVLINK_ENUMS_H}" "${MAVLINK_ENUMS_QML_H}" "${MAVLINK_ENUMS_QML_CC}"
+-    COMMAND Python3::Interpreter "${MAVLINK_ENUMS_GENERATOR}" "${mavlink_BINARY_DIR}/include/mavlink"
++    COMMAND Python3::Interpreter "${MAVLINK_ENUMS_GENERATOR}" "@MAVLINK_C_LIBRARY_INCLUDE_DIR@"
+             "${MAVLINK_ENUMS_H}" "${MAVLINK_ENUMS_QML_H}" "${MAVLINK_ENUMS_QML_CC}"
+-    DEPENDS mavlink "${MAVLINK_ENUMS_GENERATOR}"
++    DEPENDS "${MAVLINK_ENUMS_GENERATOR}"
+     COMMENT "Generating MAVLinkEnums.h + MAVLinkEnumsQml.{h,cc}"
+     VERBATIM
+ )
+@@ -83,21 +72,26 @@
+ # Generate MAVLinkInstanceFields.h (message ID → instance field name mapping)
+ set(MAVLINK_INSTANCE_FIELDS_H "${CMAKE_BINARY_DIR}/MAVLinkInstanceFields.h")
+ set(MAVLINK_INSTANCE_FIELDS_GENERATOR "${CMAKE_SOURCE_DIR}/tools/generators/mavlink_instance_fields.py")
+-set(MAVLINK_XML_DIR "${mavlink_SOURCE_DIR}/message_definitions/v1.0")
++# message_definitions/v1.0 is XML data from the mavlink/mavlink *source* repo, not
++# part of any C library find_package could discover; our package.nix fetches just
++# that (plus component_metadata below) directly from the pinned QGC_MAVLINK_GIT_TAG
++# commit instead of letting CPM fetch the whole repo over the network at build time.
++set(MAVLINK_XML_DIR "@MAVLINK_XML_DIR@")
+ add_custom_command(
+     OUTPUT "${MAVLINK_INSTANCE_FIELDS_H}"
+     COMMAND Python3::Interpreter "${MAVLINK_INSTANCE_FIELDS_GENERATOR}"
+             "${MAVLINK_XML_DIR}" "${QGC_MAVLINK_DIALECT}" "${MAVLINK_INSTANCE_FIELDS_H}"
+-    DEPENDS mavlink "${MAVLINK_INSTANCE_FIELDS_GENERATOR}"
++    DEPENDS "${MAVLINK_INSTANCE_FIELDS_GENERATOR}"
+     COMMENT "Generating MAVLinkInstanceFields.h"
+     VERBATIM
+ )
+ add_custom_target(mavlink_instance_fields DEPENDS "${MAVLINK_INSTANCE_FIELDS_H}")
+ add_dependencies(${CMAKE_PROJECT_NAME} mavlink_instance_fields)
+ 
+-# Bundle the upstream component_metadata JSON schemas (referenced from the CPM dir, never
+-# vendored) so ComponentInformation validates metadata against the pinned QGC_MAVLINK_GIT_TAG.
+-set(MAVLINK_COMPONENT_METADATA_DIR "${mavlink_SOURCE_DIR}/component_metadata")
++# Bundle the upstream component_metadata JSON schemas so ComponentInformation
++# validates metadata against the pinned QGC_MAVLINK_GIT_TAG (see MAVLINK_XML_DIR
++# above - same reasoning, fetched directly rather than via CPM).
++set(MAVLINK_COMPONENT_METADATA_DIR "@MAVLINK_COMPONENT_METADATA_DIR@")
+ set(MAVLINK_SCHEMA_FILES
+     "${MAVLINK_COMPONENT_METADATA_DIR}/parameter.schema.json"
+     "${MAVLINK_COMPONENT_METADATA_DIR}/general.schema.json"
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-sdl2.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-sdl2.patch
deleted file mode 100644
index 1e6806fc311b..000000000000
--- a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-sdl2.patch
+++ /dev/null
@@ -1,74 +0,0 @@
-diff --git a/src/Joystick/CMakeLists.txt b/src/Joystick/CMakeLists.txt
-index 1111111..2222222 100644
---- a/src/Joystick/CMakeLists.txt
-+++ b/src/Joystick/CMakeLists.txt
-@@ -27,65 +27,14 @@
- 
- #===========================================================================#
- 
--CPMAddPackage(
--    NAME sdl_gamecontrollerdb
--    GITHUB_REPOSITORY mdqinc/SDL_GameControllerDB
--    GIT_TAG master
--)
--
--set(SDL_GAMECONTROLLERDB_PATH "${sdl_gamecontrollerdb_SOURCE_DIR}/gamecontrollerdb.txt" CACHE FILEPATH "SDL GameControllerDB Path")
-+set(SDL_GAMECONTROLLERDB_PATH "@SDL_GAMECONTROLLERDB_FILE@" CACHE FILEPATH "SDL GameControllerDB Path")
- 
- #===========================================================================#
- 
--set(SDL2_EXTRA_OPTIONS)
--if(WIN32)
--    set(SDL2_EXTRA_OPTIONS
--        "SDL_DIRECTX OFF"
--        "SDL_XINPUT ON"
--    )
--endif()
--
--CPMAddPackage(
--    NAME SDL2
--    VERSION 2.32.4
--    GITHUB_REPOSITORY libsdl-org/SDL
--    GIT_TAG release-2.32.4
--    OPTIONS
--        "SDL2_DISABLE_INSTALL ON"
--        "SDL2_DISABLE_INSTALL ON"
--        "SDL2_DISABLE_UNINSTALL ON"
--        "SDL2_DISABLE_SDL2MAIN ON"
--        "SDL_SHARED OFF"
--        "SDL_STATIC ON"
--        "SDL_TEST OFF"
--        "SDL_ATOMIC ON"
--        "SDL_AUDIO OFF"
--        "SDL_CPUINFO ON"
--        "SDL_EVENTS ON"
--        "SDL_FILE OFF"
--        "SDL_FILESYSTEM OFF"
--        "SDL_HAPTIC ON"
--        "SDL_HIDAPI ON"
--        "SDL_JOYSTICK ON"
--        "SDL_LOADSO ON"
--        "SDL_LOCALE OFF"
--        "SDL_MISC OFF"
--        "SDL_POWER ON"
--        "SDL_RENDER OFF"
--        "SDL_SENSOR OFF"
--        "SDL_THREADS ON"
--        "SDL_TIMERS OFF"
--        "SDL_VIDEO OFF"
--        "SDL_3DNOW OFF"
--        "SDL_DBUS OFF"
--        "SDL_IBUS OFF"
--        "SDL_MMX OFF"
--        "SDL_VIRTUAL_JOYSTICK ON"
--        "${SDL2_EXTRA_OPTIONS}"
--)
-+find_package(SDL2 REQUIRED)
- 
--target_compile_definitions(SDL2-static PRIVATE SDL_MAIN_HANDLED)
--target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE SDL2::SDL2-static)
-+target_compile_definitions(${CMAKE_PROJECT_NAME} PRIVATE SDL_MAIN_HANDLED)
-+target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE SDL2::SDL2)
- 
- # Default list of config overrides - TODO: Add to Custom Build Options
- # set(ENV{SDL_GAMECONTROLLERCONFIG}
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-sdl3.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-sdl3.patch
new file mode 100644
index 000000000000..c9d66ebdefa3
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-sdl3.patch
@@ -0,0 +1,128 @@
+diff --git a/src/Utilities/SDL/CMakeLists.txt b/src/Utilities/SDL/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/src/Utilities/SDL/CMakeLists.txt
++++ b/src/Utilities/SDL/CMakeLists.txt
+@@ -8,99 +8,15 @@
+ # SDL3 Library Integration
+ # ============================================================================
+ 
+-set(SDL_EXTRA_OPTIONS "")
+-if(WIN32)
+-    set(SDL_EXTRA_OPTIONS
+-        ${SDL_EXTRA_OPTIONS}
+-        "SDL_DIRECTX OFF"
+-        "SDL_XINPUT ON"
+-    )
+-elseif(UNIX AND NOT ANDROID)
+-    set(SDL_EXTRA_OPTIONS
+-        ${SDL_EXTRA_OPTIONS}
+-        "SDL_UNIX_CONSOLE_BUILD ON"
+-    )
+-endif()
+-
+-if(MACOS OR IOS OR ANDROID)
+-    set(SDL_VIDEO_FLAG "ON")
+-else()
+-    set(SDL_VIDEO_FLAG "OFF")
+-endif()
+-
+-if(ANDROID)
+-    set(SDL_SHARED_FLAG "ON")
+-    set(SDL_STATIC_FLAG "OFF")
+-    set(SDL_EXTRA_OPTIONS
+-        ${SDL_EXTRA_OPTIONS}
+-        "SDL_ANDROID_JAR OFF"
+-        "SDL_HIDAPI_LIBUSB OFF"
+-    )
+-else()
+-    set(SDL_SHARED_FLAG "OFF")
+-    set(SDL_STATIC_FLAG "ON")
+-endif()
+-
+-# Pinned to 3.4.2: SDL 3.4.3+ changed the onNativePad{Down,Up} JNI signature, breaking the
+-# customized Java glue vendored in android/src/org/libsdl/app/ (NoSuchMethodError at runtime).
+-CPMAddPackage(
+-    NAME SDL3
+-    VERSION 3.4.2
+-    GITHUB_REPOSITORY libsdl-org/SDL
+-    GIT_TAG release-3.4.2
+-    OPTIONS
+-        "SDL_INSTALL OFF"
+-        "SDL_UNINSTALL OFF"
+-        "SDL_SHARED ${SDL_SHARED_FLAG}"
+-        "SDL_STATIC ${SDL_STATIC_FLAG}"
+-        "SDL_TEST_LIBRARY OFF"
+-        "SDL_EXAMPLES OFF"
+-        "SDL_AUDIO OFF"
+-        "SDL_VIDEO ${SDL_VIDEO_FLAG}"
+-        "SDL_GPU OFF"
+-        "SDL_RENDER OFF"
+-        "SDL_CAMERA OFF"
+-        "SDL_JOYSTICK ON"
+-        "SDL_HAPTIC ON"
+-        "SDL_HIDAPI ON"
+-        "SDL_POWER ON"
+-        "SDL_SENSOR ON"
+-        "SDL_DIALOG OFF"
+-        "SDL_CCACHE ON"
+-        "SDL_DBUS OFF"
+-        "SDL_IBUS OFF"
+-        "SDL_MMX OFF"
+-        "SDL_VIRTUAL_JOYSTICK ON"
+-        "${SDL_EXTRA_OPTIONS}"
+-)
+-
+-qgc_require_cpm_added(SDL3)
+-
+-if(ANDROID)
+-    set(_qgc_sdl3_target SDL3-shared)
+-else()
+-    set(_qgc_sdl3_target SDL3-static)
+-endif()
+-
+-qgc_disable_dependency_warnings(${_qgc_sdl3_target})
+-
+-set_target_properties(${_qgc_sdl3_target} PROPERTIES
+-    AUTOMOC OFF
+-    AUTOUIC OFF
+-    AUTORCC OFF
+-)
++# Swap the CPMAddPackage that vendors+recompiles SDL3's own sources for the
++# real nixpkgs sdl3 package, found via find_package. nixpkgs' sdl3 only builds
++# the shared target (no SDL3-static), so QGC_SDL3_TARGET is SDL3::SDL3-shared
++# unconditionally here; the ANDROID branch upstream distinguishes (its own
++# JNI glue, SDL_MAIN_NOIMPL handling, static-vs-shared choice) is dead code on
++# this Linux-only build.
++find_package(SDL3 REQUIRED)
+ 
+-# SDL3's subdir-scoped LibUSB::LibUSB target breaks qt_add_translations' top-level scan.
+-set_property(DIRECTORY "${SDL3_SOURCE_DIR}" PROPERTY QT_EXCLUDE_FROM_TRANSLATION ON)
+-
+-if(ANDROID)
+-    target_compile_definitions(SDL3-shared PRIVATE SDL_MAIN_NOIMPL SDL_MAIN_HANDLED)
+-    target_link_libraries(SDL3-shared PRIVATE log android)
+-    set(QGC_SDL3_TARGET SDL3::SDL3-shared)
+-else()
+-    target_compile_definitions(SDL3-static PRIVATE SDL_MAIN_NOIMPL SDL_MAIN_HANDLED)
+-    set(QGC_SDL3_TARGET SDL3::SDL3-static)
+-endif()
++set(QGC_SDL3_TARGET SDL3::SDL3-shared)
+ 
+ # ============================================================================
+ # QGCSDL static library
+@@ -128,14 +44,7 @@
+ # Loaded at runtime from the Qt resource system.
+ # ============================================================================
+ 
+-CPMAddPackage(
+-    NAME sdl_gamecontrollerdb
+-    GITHUB_REPOSITORY mdqinc/SDL_GameControllerDB
+-    GIT_TAG 513c72e34569e0f471dde7aa26eecb23946c3ef7
+-    DOWNLOAD_ONLY YES
+-)
+-
+-set(SDL_GAMECONTROLLERDB_PATH "${sdl_gamecontrollerdb_SOURCE_DIR}/gamecontrollerdb.txt")
++set(SDL_GAMECONTROLLERDB_PATH "@SDL_GAMECONTROLLERDB_FILE@")
+ qgc_set_qt_resource_alias("${SDL_GAMECONTROLLERDB_PATH}")
+ 
+ qt_add_resources(QGCSDL "qgcresources_sdl"
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-shapelib.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-shapelib.patch
index d887009f6b51..03aea0024afa 100644
--- a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-shapelib.patch
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-shapelib.patch
@@ -1,19 +1,33 @@
-diff --git a/src/Utilities/Shape/CMakeLists.txt b/src/Utilities/Shape/CMakeLists.txt
+diff --git a/src/Utilities/Geo/Formats/CMakeLists.txt b/src/Utilities/Geo/Formats/CMakeLists.txt
 index 1111111..2222222 100644
---- a/src/Utilities/Shape/CMakeLists.txt
-+++ b/src/Utilities/Shape/CMakeLists.txt
-@@ -14,14 +14,4 @@
- 
- #===========================================================================#
+--- a/src/Utilities/Geo/Formats/CMakeLists.txt
++++ b/src/Utilities/Geo/Formats/CMakeLists.txt
+@@ -25,21 +25,13 @@
+         ogckml22.xsd
+ )
  
 -CPMAddPackage(
 -    NAME Shapelib
--    VERSION 1.6.1
+-    VERSION 1.6.3
 -    GITHUB_REPOSITORY OSGeo/shapelib
+-    GIT_TAG v1.6.3
+-    EXCLUDE_FROM_ALL YES
 -    OPTIONS
 -        "BUILD_SHAPELIB_CONTRIB OFF"
 -        "BUILD_APPS OFF"
 -        "BUILD_TESTING OFF"
 -)
 -
- target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE shp)
+-qgc_require_cpm_added(Shapelib)
+-
+-qgc_disable_dependency_warnings(shp)
++# Shapelib ships no CMake package config (just a shapelib.pc), so find_package
++# can't discover it directly; go through pkg-config instead (same approach
++# use-nixpkgs-gstreamer-root.patch uses) and alias the result onto the "shp"
++# target name QGC's own code below expects.
++find_package(PkgConfig REQUIRED)
++pkg_check_modules(Shapelib REQUIRED IMPORTED_TARGET GLOBAL shapelib)
++add_library(shp ALIAS PkgConfig::Shapelib)
+ 
+ target_link_libraries(QGCGeoFormats
+     PUBLIC
