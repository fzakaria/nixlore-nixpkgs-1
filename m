From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/74] xz-embedded: init at 2024-12-30
Date: Fri, 30 May 2025 06:59:37 +0000
Message-ID: <412266.patch.c35756cc3e32@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/c35756cc3e322148a602a43a660d727dff645939
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tiny XZ decompressor for embedded use (e.g. decompressing PX4 firmware
images in QGroundControl's firmware upgrade flow). Upstream ships no
build system at all, meant to be vendored piecemeal; the CMake build
added here mirrors exactly the subset of files and compile
definitions QGroundControl itself used to assemble ad hoc.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/xz/xz-embedded/cmake-build.patch | 80 +++++++++++++++++++
 pkgs/by-name/xz/xz-embedded/package.nix       | 59 ++++++++++++++
 2 files changed, 139 insertions(+)
 create mode 100644 pkgs/by-name/xz/xz-embedded/cmake-build.patch
 create mode 100644 pkgs/by-name/xz/xz-embedded/package.nix

diff --git a/pkgs/by-name/xz/xz-embedded/cmake-build.patch b/pkgs/by-name/xz/xz-embedded/cmake-build.patch
new file mode 100644
index 000000000000..1e2e9379411b
--- /dev/null
+++ b/pkgs/by-name/xz/xz-embedded/cmake-build.patch
@@ -0,0 +1,80 @@
+diff -ruN xz-embedded-pristine/cmake/xz-embeddedConfig.cmake.in xz-embedded-src/cmake/xz-embeddedConfig.cmake.in
+--- xz-embedded-pristine/cmake/xz-embeddedConfig.cmake.in	1969-12-31 19:00:00.000000000 -0500
++++ xz-embedded-src/cmake/xz-embeddedConfig.cmake.in	2026-10-29 00:52:05.744026125 -0400
+@@ -0,0 +1,3 @@
++@PACKAGE_INIT@
++
++include("${CMAKE_CURRENT_LIST_DIR}/@PROJECT_NAME@Targets.cmake")
+diff -ruN xz-embedded-pristine/CMakeLists.txt xz-embedded-src/CMakeLists.txt
+--- xz-embedded-pristine/CMakeLists.txt	1969-12-31 19:00:00.000000000 -0500
++++ xz-embedded-src/CMakeLists.txt	2026-10-29 00:51:58.335906573 -0400
+@@ -0,0 +1,69 @@
++cmake_minimum_required(VERSION 3.16)
++project(xz-embedded VERSION 1.0 LANGUAGES C)
++
++set(CMAKE_C_STANDARD 99)
++set(CMAKE_C_STANDARD_REQUIRED ON)
++
++add_library(xz STATIC
++    linux/lib/xz/xz_crc32.c
++    linux/lib/xz/xz_crc64.c
++    linux/lib/xz/xz_dec_lzma2.c
++    linux/lib/xz/xz_dec_stream.c
++)
++
++target_include_directories(xz
++    PUBLIC
++        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/linux/include/linux>
++        $<INSTALL_INTERFACE:include/${PROJECT_NAME}>
++    PRIVATE
++        linux/lib/xz
++        userspace
++)
++
++target_compile_definitions(xz
++    PRIVATE
++        XZ_DEC_ANY_CHECK
++    PUBLIC
++        XZ_USE_CRC64
++)
++
++set_target_properties(xz PROPERTIES POSITION_INDEPENDENT_CODE ON)
++
++add_library(${PROJECT_NAME}::xz ALIAS xz)
++
++install(TARGETS xz
++    EXPORT ${PROJECT_NAME}Targets
++    ARCHIVE DESTINATION lib
++    LIBRARY DESTINATION lib
++    RUNTIME DESTINATION bin
++)
++
++install(FILES linux/include/linux/xz.h
++    DESTINATION include/${PROJECT_NAME}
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
diff --git a/pkgs/by-name/xz/xz-embedded/package.nix b/pkgs/by-name/xz/xz-embedded/package.nix
new file mode 100644
index 000000000000..eacd09ae837d
--- /dev/null
+++ b/pkgs/by-name/xz/xz-embedded/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+}:
+
+# Upstream ships no build system (it's meant to be vendored piecemeal into
+# whatever project needs it, e.g. the Linux kernel or QGroundControl); the
+# CMake build here is ours, mirroring exactly the subset of files and
+# compile definitions QGroundControl itself used to assemble ad hoc.
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xz-embedded";
+  version = "2024.12.30";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  separateDebugInfo = true;
+
+  # Upstream's own tags are dashed ("v2024-12-30"), but version is kept
+  # dot-separated to match what the version-regex below always produces
+  # (see the updateScript comment) - reconstruct the dashed tag from it
+  # here instead of pinning it separately, so the two can't drift apart.
+  src = fetchFromGitHub {
+    owner = "tukaani-project";
+    repo = "xz-embedded";
+    tag = "v${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
+    hash = "sha256-0UrEB893EzZrWH2oS5gCe6aIxvhfu7hdPoB5pIZ7Bys=";
+  };
+
+  patches = [
+    ./cmake-build.patch
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  # Plain --version-regex-less nix-update treats "v20240322" (one 8-digit
+  # run) and "v2024-12-30" (three dash-separated runs) as segment-unequal
+  # version strings and picks whichever has the longest individual segment,
+  # which silently *downgrades* this package (or, for any future release,
+  # could wrongly prefer a stale compact-dated tag over a newer dashed one)
+  # - normalize both tag styles to "YYYY.MM.DD" so they always compare
+  # correctly regardless of upstream's inconsistent dashing.
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "v([0-9]{4})-?([0-9]{2})-?([0-9]{2})$"
+    ];
+  };
+
+  meta = {
+    description = "Tiny XZ decompressor for embedded use, with no library dependencies";
+    homepage = "https://github.com/tukaani-project/xz-embedded";
+    license = lib.licenses.isc;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
