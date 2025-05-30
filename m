From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/74] mavlink-c-library-v2: init at 0-unstable-2026-10-28
Date: Fri, 30 May 2025 06:59:35 +0000
Message-ID: <412266.patch.2bfbe3b9b742@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/2bfbe3b9b7428977ec76a6d744c1af93073e1a8b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pre-generated, header-only C MAVLink message headers for all dialects.
Upstream ships no build system, so the CMake interface library added
here is ours; it just exposes the four include directories (root,
all/, common/, development/) consumers have always reached into
directly.

Bumped past the mavlink/mavlink-generated commit QGroundControl itself
currently vendors, to pick up mavlink_msg_target_field/
mavlink_msg_get_target_system helpers in protocol.h that QGC's MAVLink
handling code needs.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../ma/mavlink-c-library-v2/cmake-build.patch | 64 +++++++++++++++++++
 .../ma/mavlink-c-library-v2/package.nix       | 43 +++++++++++++
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/ma/mavlink-c-library-v2/cmake-build.patch
 create mode 100644 pkgs/by-name/ma/mavlink-c-library-v2/package.nix

diff --git a/pkgs/by-name/ma/mavlink-c-library-v2/cmake-build.patch b/pkgs/by-name/ma/mavlink-c-library-v2/cmake-build.patch
new file mode 100644
index 000000000000..cd3fff9cd298
--- /dev/null
+++ b/pkgs/by-name/ma/mavlink-c-library-v2/cmake-build.patch
@@ -0,0 +1,64 @@
+diff -ruN mavlink-pristine/cmake/mavlink-c-library-v2Config.cmake.in mavlink-new/cmake/mavlink-c-library-v2Config.cmake.in
+--- mavlink-pristine/cmake/mavlink-c-library-v2Config.cmake.in	1969-12-31 19:00:00.000000000 -0500
++++ mavlink-new/cmake/mavlink-c-library-v2Config.cmake.in	2026-10-29 00:56:46.935964812 -0400
+@@ -0,0 +1,3 @@
++@PACKAGE_INIT@
++
++include("${CMAKE_CURRENT_LIST_DIR}/@PROJECT_NAME@Targets.cmake")
+diff -ruN mavlink-pristine/CMakeLists.txt mavlink-new/CMakeLists.txt
+--- mavlink-pristine/CMakeLists.txt	1969-12-31 19:00:00.000000000 -0500
++++ mavlink-new/CMakeLists.txt	2026-10-29 00:56:40.359883794 -0400
+@@ -0,0 +1,53 @@
++cmake_minimum_required(VERSION 3.16)
++project(mavlink-c-library-v2 VERSION 1.0 LANGUAGES C)
++
++add_library(mavlink INTERFACE)
++
++target_include_directories(mavlink
++    INTERFACE
++        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
++        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/all>
++        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/common>
++        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/development>
++        $<INSTALL_INTERFACE:include/${PROJECT_NAME}>
++        $<INSTALL_INTERFACE:include/${PROJECT_NAME}/all>
++        $<INSTALL_INTERFACE:include/${PROJECT_NAME}/common>
++        $<INSTALL_INTERFACE:include/${PROJECT_NAME}/development>
++)
++
++add_library(${PROJECT_NAME}::mavlink ALIAS mavlink)
++
++install(TARGETS mavlink
++    EXPORT ${PROJECT_NAME}Targets
++)
++
++install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/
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
++)
diff --git a/pkgs/by-name/ma/mavlink-c-library-v2/package.nix b/pkgs/by-name/ma/mavlink-c-library-v2/package.nix
new file mode 100644
index 000000000000..a51947b5d94a
--- /dev/null
+++ b/pkgs/by-name/ma/mavlink-c-library-v2/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+}:
+
+# Header-only, pre-generated (by mavlink/mavlink) C MAVLink headers for all
+# dialects. Upstream ships no build system; the CMake interface library here
+# is ours, exposing the same four include directories consumers of this repo
+# have always used directly (root, all/, common/, development/).
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mavlink-c-library-v2";
+  version = "0-unstable-2026-10-28";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  separateDebugInfo = true;
+
+  src = fetchFromGitHub {
+    owner = "mavlink";
+    repo = "c_library_v2";
+    rev = "a2d0ecf011a4aaa7840480e43f4e38d8c9e79d29";
+    hash = "sha256-VYNrnSWkV6xlcp1Bykv5MFexBTIzEAgwgMXAfzZAnro=";
+  };
+
+  patches = [
+    ./cmake-build.patch
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Pre-generated C MAVLink headers for all dialects (common, development, and vendor-specific)";
+    homepage = "https://github.com/mavlink/c_library_v2";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
