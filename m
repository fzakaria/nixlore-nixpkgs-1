From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/74] qgroundcontrol: fix libexif/valijson un-vendoring, fix disable-etc-group-check macro plumbing
Date: Fri, 30 May 2025 07:00:01 +0000
Message-ID: <412266.patch.4acd0f94bb48@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/4acd0f94bb48c03b6fa6492c5ad1537fba0aeb88
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

src/Utilities/Parsing/CMakeLists.txt's libexif block was upstream's own
from-source vendoring (not even a CPMAddPackage - it compiled libexif's
sources directly with a hand-rolled config.h/_stdint.h, skipping
libexif's own autotools build entirely); replace it with the real
pkg-config-discoverable nixpkgs package. Also replace the file's
valijson CPMAddPackage (which existed only to apply a QtJsonAdapter
int64-truncation patch to a vendored copy - that fix now lives on the
real nixpkgs valijson package instead) with a plain find_package. Also
fix a cosmetic qgc_disable_dependency_warnings(ulog_cpp) ->
qgc_disable_dependency_warnings(ulog_cpp::ulog_cpp) target-name mismatch
in the same file.

disable-etc-group-check.patch (renamed from disable-bad-message.patch,
whose name didn't match its actual content) now also adds the real
option()/target_compile_definitions() plumbing in src/CMakeLists.txt
that QGC_DISABLE_ETC_GROUP_CHECKS needs to actually take effect - no
CMakeLists.txt previously consumed it as a real option.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../disable-etc-group-check.patch             |  44 ++++--
 .../use-nixpkgs-libexif-and-valijson.patch    | 135 ++++++++++++++++++
 2 files changed, 165 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-libexif-and-valijson.patch

diff --git a/pkgs/by-name/qg/qgroundcontrol/disable-etc-group-check.patch b/pkgs/by-name/qg/qgroundcontrol/disable-etc-group-check.patch
index f0b2e4ae06c0..74735b441ca7 100644
--- a/pkgs/by-name/qg/qgroundcontrol/disable-etc-group-check.patch
+++ b/pkgs/by-name/qg/qgroundcontrol/disable-etc-group-check.patch
@@ -1,20 +1,36 @@
 diff --git a/src/QGCApplication.cc b/src/QGCApplication.cc
-index dec93db903c..2d36f710cb0 100644
+index 1111111..2222222 100644
 --- a/src/QGCApplication.cc
 +++ b/src/QGCApplication.cc
-@@ -366,6 +366,7 @@ void QGCApplication::_initForNormalAppBoot()
-     #ifdef Q_OS_LINUX
-     #ifndef Q_OS_ANDROID
-     #ifndef QGC_NO_SERIAL_LINK
-+    #ifndef QGC_DISABLE_ETC_GROUP_CHECKS
-         if (!_runningUnitTests) {
-             // Determine if we have the correct permissions to access USB serial devices
-             QFile permFile("/etc/group");
-@@ -389,6 +390,7 @@ void QGCApplication::_initForNormalAppBoot()
-     #endif
-     #endif
-     #endif
-+    #endif
+@@ -322,6 +322,7 @@
+ #ifdef Q_OS_LINUX
+ #ifndef Q_OS_ANDROID
+ #ifndef QGC_NO_SERIAL_LINK
++#ifndef QGC_DISABLE_ETC_GROUP_CHECKS
+     if (!_runningUnitTests) {
+         // Determine if we have the correct permissions to access USB serial devices
+         QFile permFile("/etc/group");
+@@ -345,6 +346,7 @@
+ #endif
+ #endif
+ #endif
++#endif
  
      // Now that main window is up check for lost log files
      MAVLinkProtocol::instance()->checkForLostLogFiles();
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -28,6 +28,11 @@
+     set(QGC_NO_SERIAL_LINK ON CACHE BOOL "Disable serial port communication" FORCE)
+ endif()
+ 
++option(QGC_DISABLE_ETC_GROUP_CHECKS "Skip the /etc/group dialout permission check at startup" OFF)
++if(QGC_DISABLE_ETC_GROUP_CHECKS)
++    target_compile_definitions(${CMAKE_PROJECT_NAME} PUBLIC QGC_DISABLE_ETC_GROUP_CHECKS)
++endif()
++
+ # ============================================================================
+ # Subdirectories
+ # ============================================================================
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-libexif-and-valijson.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-libexif-and-valijson.patch
new file mode 100644
index 000000000000..6892407e98aa
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-libexif-and-valijson.patch
@@ -0,0 +1,135 @@
+diff --git a/src/Utilities/Parsing/CMakeLists.txt b/src/Utilities/Parsing/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/src/Utilities/Parsing/CMakeLists.txt
++++ b/src/Utilities/Parsing/CMakeLists.txt
+@@ -17,88 +17,12 @@
+ )
+ 
+ # ============================================================================
+-# libexif (vendored - autotools, built directly from source)
++# libexif
+ # ============================================================================
+ 
+-set(QGC_LIBEXIF_VERSION 0.6.26)
+-CPMAddPackage(
+-    NAME libexif
+-    VERSION ${QGC_LIBEXIF_VERSION}
+-    GITHUB_REPOSITORY libexif/libexif
+-    GIT_TAG v${QGC_LIBEXIF_VERSION}
+-    DOWNLOAD_ONLY YES
+-)
+-
+-qgc_require_cpm_added(libexif)
+-
+-add_library(exif STATIC
+-    ${libexif_SOURCE_DIR}/libexif/exif-byte-order.c
+-    ${libexif_SOURCE_DIR}/libexif/exif-content.c
+-    ${libexif_SOURCE_DIR}/libexif/exif-data.c
+-    ${libexif_SOURCE_DIR}/libexif/exif-entry.c
+-    ${libexif_SOURCE_DIR}/libexif/exif-format.c
+-    ${libexif_SOURCE_DIR}/libexif/exif-gps-ifd.c
+-    ${libexif_SOURCE_DIR}/libexif/exif-ifd.c
+-    ${libexif_SOURCE_DIR}/libexif/exif-loader.c
+-    ${libexif_SOURCE_DIR}/libexif/exif-log.c
+-    ${libexif_SOURCE_DIR}/libexif/exif-mem.c
+-    ${libexif_SOURCE_DIR}/libexif/exif-mnote-data.c
+-    ${libexif_SOURCE_DIR}/libexif/exif-tag.c
+-    ${libexif_SOURCE_DIR}/libexif/exif-utils.c
+-    ${libexif_SOURCE_DIR}/libexif/canon/exif-mnote-data-canon.c
+-    ${libexif_SOURCE_DIR}/libexif/canon/mnote-canon-entry.c
+-    ${libexif_SOURCE_DIR}/libexif/canon/mnote-canon-tag.c
+-    ${libexif_SOURCE_DIR}/libexif/fuji/exif-mnote-data-fuji.c
+-    ${libexif_SOURCE_DIR}/libexif/fuji/mnote-fuji-entry.c
+-    ${libexif_SOURCE_DIR}/libexif/fuji/mnote-fuji-tag.c
+-    ${libexif_SOURCE_DIR}/libexif/olympus/exif-mnote-data-olympus.c
+-    ${libexif_SOURCE_DIR}/libexif/olympus/mnote-olympus-entry.c
+-    ${libexif_SOURCE_DIR}/libexif/olympus/mnote-olympus-tag.c
+-    ${libexif_SOURCE_DIR}/libexif/pentax/exif-mnote-data-pentax.c
+-    ${libexif_SOURCE_DIR}/libexif/pentax/mnote-pentax-entry.c
+-    ${libexif_SOURCE_DIR}/libexif/pentax/mnote-pentax-tag.c
+-)
+-
+-target_include_directories(exif
+-    PUBLIC
+-        ${libexif_SOURCE_DIR}
+-    PRIVATE
+-        ${libexif_SOURCE_DIR}/libexif
+-)
+-
+-set(LIBEXIF_CONFIG_H "${CMAKE_CURRENT_BINARY_DIR}/Exif/config.h")
+-file(WRITE ${LIBEXIF_CONFIG_H} "
+-#pragma once
+-#define PACKAGE \"libexif\"
+-#define PACKAGE_VERSION \"${QGC_LIBEXIF_VERSION}\"
+-#define VERSION \"${QGC_LIBEXIF_VERSION}\"
+-#define GETTEXT_PACKAGE \"libexif-12\"
+-")
+-
+-set(LIBEXIF_STDINT_DIR "${CMAKE_CURRENT_BINARY_DIR}/Exif/libexif")
+-file(MAKE_DIRECTORY ${LIBEXIF_STDINT_DIR})
+-file(WRITE "${LIBEXIF_STDINT_DIR}/_stdint.h" "
+-#pragma once
+-#include <stdint.h>
+-
+-/* ssize_t is POSIX, not available on Windows/MSVC */
+-#ifdef _MSC_VER
+-#include <BaseTsd.h>
+-typedef SSIZE_T ssize_t;
+-#else
+-#include <sys/types.h>
+-#endif
+-")
+-target_include_directories(exif PUBLIC ${CMAKE_CURRENT_BINARY_DIR}/Exif)
+-
+-target_compile_definitions(exif PRIVATE HAVE_CONFIG_H)
+-set_target_properties(exif
+-    PROPERTIES
+-        C_STANDARD 99
+-        POSITION_INDEPENDENT_CODE ON
+-)
++pkg_check_modules(LibExif REQUIRED IMPORTED_TARGET GLOBAL libexif)
+ 
+-qgc_disable_dependency_warnings(exif)
++add_library(exif ALIAS PkgConfig::LibExif)
+ 
+ # ============================================================================
+ # ulog_cpp (PX4 ULog parsing)
+@@ -110,26 +34,23 @@
+     GIT_TAG v1.0.1
+ )
+ 
+-qgc_disable_dependency_warnings(ulog_cpp)
++qgc_disable_dependency_warnings(ulog_cpp::ulog_cpp)
+ 
+ # ============================================================================
+ # valijson (header-only JSON-Schema validator, native Qt-JSON adapter)
+ # ============================================================================
+ 
+-CPMAddPackage(
+-    NAME valijson
+-    GITHUB_REPOSITORY tristanpenman/valijson
+-    # Pinned to 1.1.0: 1.1.1 calls std::from_chars(double) unguarded, which AppleClang's
+-    # libc++ (macos-15/ios CI, pre-LLVM 20) lacks — valijson#239, fixed in 1.1.2.
+-    GIT_TAG v1.1.0
+-    EXCLUDE_FROM_ALL YES
+-    OPTIONS
+-        "valijson_BUILD_TESTS OFF"
+-        "valijson_BUILD_EXAMPLES OFF"
+-    # QtJsonAdapter isInteger()/getInteger() use 32-bit toInt(), so integral values
+-    # > INT_MAX (e.g. PX4 uint32 fileCrc) fail "type": "integer" checks or truncate.
+-    PATCHES valijson-qtjson-int64.patch
+-)
++# Upstream's own CMake install produces no valijsonConfigVersion.cmake at
++# all, so any version constraint here is unsatisfiable (find_package
++# rejects it as "version: unknown") - omit one; the QtJsonAdapter
++# int64-truncation fix QGC originally pinned >=1.1.2 for is applied
++# directly to the real nixpkgs valijson package instead (see
++# pkgs/by-name/va/valijson), independent of whichever version that is.
++find_package(valijson REQUIRED)
++
++# nixpkgs' valijson installs the bare "valijson" target (no ValiJSON::
++# namespace); alias it to match what QGCParsing links below.
++add_library(ValiJSON::valijson ALIAS valijson)
+ 
+ target_link_libraries(QGCParsing
+     PUBLIC
