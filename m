From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/74] mavlink-c-library-v2: generate headers from source instead of a vendored snapshot
Date: Fri, 30 May 2025 07:00:29 +0000
Message-ID: <412266.patch.e1710e4fb453@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/e1710e4fb453a075f9b3167e84e07e2784a3a1eb
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mavlink/c_library_v2 is a bot-maintained repo of pre-generated headers with
zero human review on any commit. Generate the same headers ourselves
instead, from the real authoritative sources: mavlink/mavlink's XML message
definitions, run through the C generator (ArduPilot/pymavlink's
generator/mavgen_c.py) at build time. pymavlink is pinned independently
since it's a separate upstream repo with its own release cadence, not
vendored via mavlink/mavlink's own submodule.

Our CMake build now lives in its own nix-build/ subdirectory rather than
patching upstream's unrelated root CMakeLists.txt (which drives mavgen
itself, for every target language, via its own Python/pip tooling).
Generated headers land in their own generated-headers/ directory rather
than the source root, so the install step doesn't sweep up unrelated files
from the rest of the checkout.

17/17 round-trip tests pass; a throwaway find_package() consumer project
links and runs correctly against the installed package-config.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../ma/mavlink-c-library-v2/cmake-build.patch | 55 +++++++-----
 .../ma/mavlink-c-library-v2/package.nix       | 90 +++++++++++++++----
 2 files changed, 102 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/ma/mavlink-c-library-v2/cmake-build.patch b/pkgs/by-name/ma/mavlink-c-library-v2/cmake-build.patch
index 7d6d4d7932fd..c83775aaedc7 100644
--- a/pkgs/by-name/ma/mavlink-c-library-v2/cmake-build.patch
+++ b/pkgs/by-name/ma/mavlink-c-library-v2/cmake-build.patch
@@ -1,13 +1,13 @@
-diff -ruN mavlink-pristine/cmake/mavlink-c-library-v2Config.cmake.in mavlink-new/cmake/mavlink-c-library-v2Config.cmake.in
---- mavlink-pristine/cmake/mavlink-c-library-v2Config.cmake.in	1969-12-31 19:00:00.000000000 -0500
-+++ mavlink-new/cmake/mavlink-c-library-v2Config.cmake.in	2026-10-31 12:38:45.070959163 -0400
+diff -ruN mavlink-pristine/nix-build/cmake/mavlink-c-library-v2Config.cmake.in mavlink-new/nix-build/cmake/mavlink-c-library-v2Config.cmake.in
+--- mavlink-pristine/nix-build/cmake/mavlink-c-library-v2Config.cmake.in	1969-12-31 19:00:00.000000000 -0500
++++ mavlink-new/nix-build/cmake/mavlink-c-library-v2Config.cmake.in	2026-10-31 20:41:53.869924796 -0400
 @@ -0,0 +1,3 @@
 +@PACKAGE_INIT@
 +
 +include("${CMAKE_CURRENT_LIST_DIR}/@PROJECT_NAME@Targets.cmake")
-diff -ruN mavlink-pristine/cmake/mavlink_roundtrip_test.c.in mavlink-new/cmake/mavlink_roundtrip_test.c.in
---- mavlink-pristine/cmake/mavlink_roundtrip_test.c.in	1969-12-31 19:00:00.000000000 -0500
-+++ mavlink-new/cmake/mavlink_roundtrip_test.c.in	2026-10-31 12:42:19.281346044 -0400
+diff -ruN mavlink-pristine/nix-build/cmake/mavlink_roundtrip_test.c.in mavlink-new/nix-build/cmake/mavlink_roundtrip_test.c.in
+--- mavlink-pristine/nix-build/cmake/mavlink_roundtrip_test.c.in	1969-12-31 19:00:00.000000000 -0500
++++ mavlink-new/nix-build/cmake/mavlink_roundtrip_test.c.in	2026-10-31 20:42:06.022355677 -0400
 @@ -0,0 +1,63 @@
 +/* Exercises the pack/unpack round-trip self-test code that mavgen
 + * generates into every dialect's testsuite.h (upstream mavlink/mavlink's
@@ -72,25 +72,32 @@ diff -ruN mavlink-pristine/cmake/mavlink_roundtrip_test.c.in mavlink-new/cmake/m
 +    printf("@MAVLINK_TEST_DIALECT@: all message pack/unpack round-trips OK\n");
 +    return 0;
 +}
-diff -ruN mavlink-pristine/CMakeLists.txt mavlink-new/CMakeLists.txt
---- mavlink-pristine/CMakeLists.txt	1969-12-31 19:00:00.000000000 -0500
-+++ mavlink-new/CMakeLists.txt	2026-10-31 12:42:51.178627812 -0400
-@@ -0,0 +1,93 @@
+diff -ruN mavlink-pristine/nix-build/CMakeLists.txt mavlink-new/nix-build/CMakeLists.txt
+--- mavlink-pristine/nix-build/CMakeLists.txt	1969-12-31 19:00:00.000000000 -0500
++++ mavlink-new/nix-build/CMakeLists.txt	2026-10-31 20:42:44.187279179 -0400
+@@ -0,0 +1,100 @@
 +cmake_minimum_required(VERSION 3.16)
 +project(mavlink-c-library-v2 VERSION 1.0 LANGUAGES C)
 +
++include(GNUInstallDirs)
++
++# mavgen writes the generated headers into generated-headers/ (see
++# postPatch), a sibling of this directory - not the source root, which is
++# the rest of the real mavlink/mavlink checkout.
++set(MAVLINK_HEADER_ROOT "${CMAKE_CURRENT_SOURCE_DIR}/../generated-headers")
++
 +add_library(mavlink INTERFACE)
 +
 +target_include_directories(mavlink
 +    INTERFACE
-+        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
-+        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/all>
-+        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/common>
-+        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/development>
-+        $<INSTALL_INTERFACE:include/${PROJECT_NAME}>
-+        $<INSTALL_INTERFACE:include/${PROJECT_NAME}/all>
-+        $<INSTALL_INTERFACE:include/${PROJECT_NAME}/common>
-+        $<INSTALL_INTERFACE:include/${PROJECT_NAME}/development>
++        $<BUILD_INTERFACE:${MAVLINK_HEADER_ROOT}>
++        $<BUILD_INTERFACE:${MAVLINK_HEADER_ROOT}/all>
++        $<BUILD_INTERFACE:${MAVLINK_HEADER_ROOT}/common>
++        $<BUILD_INTERFACE:${MAVLINK_HEADER_ROOT}/development>
++        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/${PROJECT_NAME}>
++        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/${PROJECT_NAME}/all>
++        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/${PROJECT_NAME}/common>
++        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/${PROJECT_NAME}/development>
 +)
 +
 +add_library(${PROJECT_NAME}::mavlink ALIAS mavlink)
@@ -103,7 +110,7 @@ diff -ruN mavlink-pristine/CMakeLists.txt mavlink-new/CMakeLists.txt
 +include(CTest)
 +
 +if(BUILD_TESTING)
-+    file(GLOB MAVLINK_TESTSUITE_HEADERS RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}" "*/testsuite.h")
++    file(GLOB MAVLINK_TESTSUITE_HEADERS RELATIVE "${MAVLINK_HEADER_ROOT}" "${MAVLINK_HEADER_ROOT}/*/testsuite.h")
 +
 +    foreach(_testsuite_header ${MAVLINK_TESTSUITE_HEADERS})
 +        get_filename_component(MAVLINK_TEST_DIALECT "${_testsuite_header}" DIRECTORY)
@@ -139,15 +146,15 @@ diff -ruN mavlink-pristine/CMakeLists.txt mavlink-new/CMakeLists.txt
 +    EXPORT ${PROJECT_NAME}Targets
 +)
 +
-+install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/
-+    DESTINATION include/${PROJECT_NAME}
++install(DIRECTORY ${MAVLINK_HEADER_ROOT}/
++    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/${PROJECT_NAME}
 +    FILES_MATCHING PATTERN "*.h"
 +)
 +
 +install(EXPORT ${PROJECT_NAME}Targets
 +    FILE ${PROJECT_NAME}Targets.cmake
 +    NAMESPACE ${PROJECT_NAME}::
-+    DESTINATION lib/cmake/${PROJECT_NAME}
++    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME}
 +)
 +
 +include(CMakePackageConfigHelpers)
@@ -161,11 +168,11 @@ diff -ruN mavlink-pristine/CMakeLists.txt mavlink-new/CMakeLists.txt
 +configure_package_config_file(
 +    "${CMAKE_CURRENT_SOURCE_DIR}/cmake/${PROJECT_NAME}Config.cmake.in"
 +    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
-+    INSTALL_DESTINATION lib/cmake/${PROJECT_NAME}
++    INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME}
 +)
 +
 +install(FILES
 +    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
 +    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
-+    DESTINATION lib/cmake/${PROJECT_NAME}
++    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME}
 +)
diff --git a/pkgs/by-name/ma/mavlink-c-library-v2/package.nix b/pkgs/by-name/ma/mavlink-c-library-v2/package.nix
index 39cc610cacb8..ea173b457557 100644
--- a/pkgs/by-name/ma/mavlink-c-library-v2/package.nix
+++ b/pkgs/by-name/ma/mavlink-c-library-v2/package.nix
@@ -2,25 +2,35 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  python3,
   cmake,
   nix-update-script,
 }:
 
-# Header-only, pre-generated (by mavlink/mavlink) C MAVLink headers for all
-# dialects. Upstream ships no build system; the CMake interface library here
-# is ours, exposing the same four include directories consumers of this repo
-# have always used directly (root, all/, common/, development/).
+# Generates the same C MAVLink headers mavlink/c_library_v2 ships, but from
+# the real authoritative sources instead of depending on that repo's
+# periodic bot-authored snapshot commits (every commit there is machine-
+# generated - "autogenerated headers for rev <mavlink/mavlink commit>" -
+# with zero review, so track the two real upstreams directly): the XML
+# message definitions in mavlink/mavlink, run through the C generator
+# (generator/mavgen_c.py) that lives in mavlink/mavlink's own pymavlink
+# submodule, pinned here independently since it's a separate upstream repo
+# (ArduPilot/pymavlink) with its own release cadence.
 #
-# Upstream's own C-generator (mavgen) also generates a pack/unpack round-trip
+# mavgen'ing just the top-level "all.xml" meta-dialect (which <include>s
+# every other dialect XML) produces every dialect subdirectory in one pass -
+# confirmed empirically to reproduce c_library_v2's exact directory layout
+# (one dir per dialect, plus the shared root headers mavgen copies in).
+#
+# Upstream's own C-generator also generates a pack/unpack round-trip
 # self-test (testsuite.h, built on a MAVLINK_ASSERT macro) into every
-# dialect, right alongside its message headers - but c_library_v2 vendors
-# only the generated headers, not the generator's own test driver or a real
-# MAVLINK_ASSERT (protocol.h's shipped default is a no-op). cmake-build.patch
-# supplies both, so these round-trip checks actually run, one dialect at a
-# time, against the headers this derivation packages (the "all" meta-dialect
-# is skipped: its testsuite.h has an upstream mavgen bug - see the patch -
-# and every message it contains is already covered via its 18 constituent
-# dialects).
+# dialect, right alongside its message headers - cmake-build.patch supplies
+# the missing test driver and a real MAVLINK_ASSERT, so these checks
+# actually run, one dialect at a time (the "all" meta-dialect is skipped:
+# its generated testsuite.h has an upstream mavgen bug, independently found,
+# fixed, and pushed to a fork this session but not yet merged - see the
+# patch - and every message it contains is already covered via its 18
+# constituent dialects).
 stdenv.mkDerivation (finalAttrs: {
   pname = "mavlink-c-library-v2";
   version = "0-unstable-2026-10-28";
@@ -31,24 +41,66 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "mavlink";
-    repo = "c_library_v2";
-    rev = "a2d0ecf011a4aaa7840480e43f4e38d8c9e79d29";
-    hash = "sha256-VYNrnSWkV6xlcp1Bykv5MFexBTIzEAgwgMXAfzZAnro=";
+    repo = "mavlink";
+    rev = "6bf60db460579d3e98c40b8581a51f579ec1b33c";
+    hash = "sha256-uik0y8LW4HCbMzYRNfkC/WZ4ED6Ompin3ICZS5kYgIg=";
+  };
+
+  # Only the generator (generator/mavgen_c.py et al) is needed from this -
+  # pinned separately from the XML definitions above since it's a distinct
+  # upstream repo (not vendored as mavlink/mavlink's pymavlink submodule
+  # here, to avoid an unnecessary fetchSubmodules + needing network access
+  # to resolve it at fetch time).
+  pymavlinkSrc = fetchFromGitHub {
+    owner = "ArduPilot";
+    repo = "pymavlink";
+    rev = "03af8c2d476c2c83c3db9a95506f31b80bf0b898";
+    hash = "sha256-odDN44kit+EWZPdNRdbcXYXd7g8gUKIHTqAxSUhsl6M=";
   };
 
   patches = [
     ./cmake-build.patch
   ];
 
+  postPatch = ''
+    # tools/mavgen.py does `from pymavlink.generator import mavgen`, so a
+    # directory literally named pymavlink/ needs to be on PYTHONPATH (true
+    # in mavlink/mavlink's own checkout, where it's a submodule at that
+    # exact path - recreate that here since pymavlinkSrc is fetched
+    # separately).
+    pythonpath_dir=$(mktemp -d)
+    ln -s ${finalAttrs.pymavlinkSrc} "$pythonpath_dir/pymavlink"
+
+    # Generated into its own directory (not the source root, which is the
+    # rest of the real mavlink/mavlink checkout) so nix-build/CMakeLists.txt
+    # can install exactly these headers, not sweep up unrelated files.
+    mkdir -p generated-headers
+    PYTHONPATH="$pythonpath_dir" python3 ${finalAttrs.pymavlinkSrc}/tools/mavgen.py \
+      --lang=C --wire-protocol=2.0 -o generated-headers message_definitions/v1.0/all.xml
+    rm -rf "$pythonpath_dir"
+  '';
+
+  # Our CMake build lives in its own subdirectory rather than patching
+  # upstream's own, unrelated root CMakeLists.txt (which drives mavgen
+  # itself, for every target language, via its own Python/pip tooling).
+  cmakeDir = "../nix-build";
+
   doCheck = true;
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    python3
+    cmake
+  ];
 
+  # Only tracks the mavlink/mavlink XML definitions above - pymavlinkSrc
+  # needs bumping by hand alongside it, since it's a second, independent
+  # upstream with its own release cadence nix-update-script can't drive at
+  # the same time.
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
-    description = "Pre-generated C MAVLink headers for all dialects (common, development, and vendor-specific)";
-    homepage = "https://github.com/mavlink/c_library_v2";
+    description = "C MAVLink headers for all dialects (common, development, and vendor-specific), generated from mavlink/mavlink's own XML message definitions";
+    homepage = "https://github.com/mavlink/mavlink";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ pandapip1 ];
