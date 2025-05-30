From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/74] mavlink-c-library-v2: add and run a real round-trip test per dialect
Date: Fri, 30 May 2025 07:00:18 +0000
Message-ID: <412266.patch.4328aa0aff04@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/4328aa0aff04b8bf92aa32ffc6322f96ecee3c4a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream ships generated per-dialect testsuite.h self-checks, but
protocol.h's default MAVLINK_ASSERT is a no-op and there's no test
driver to actually invoke mavlink_test_all() - so none of this ever
ran. Add one (cmake/mavlink_roundtrip_test.c.in: a real MAVLINK_ASSERT
plus a comm_send_ch() that feeds bytes through the real streaming
parser, so _send()-based round trips are genuinely exercised) and wire
up include(CTest) + one test per dialect. The "all" meta-dialect is
skipped: its generated testsuite.h has a real upstream mavgen bug
(infinite self-recursion in its own mavlink_test_all(), plus a
duplicate out-of-guard empty redefinition) - every message it would
exercise is already covered by its 18 constituent dialects.

Confirmed the test is real by corrupting a parsed byte in a scratch
build and observing the expected assertion failure.

18/18 tests pass.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../ma/mavlink-c-library-v2/cmake-build.patch | 113 +++++++++++++++++-
 .../ma/mavlink-c-library-v2/package.nix       |  13 ++
 2 files changed, 123 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mavlink-c-library-v2/cmake-build.patch b/pkgs/by-name/ma/mavlink-c-library-v2/cmake-build.patch
index cd3fff9cd298..7d6d4d7932fd 100644
--- a/pkgs/by-name/ma/mavlink-c-library-v2/cmake-build.patch
+++ b/pkgs/by-name/ma/mavlink-c-library-v2/cmake-build.patch
@@ -1,14 +1,81 @@
 diff -ruN mavlink-pristine/cmake/mavlink-c-library-v2Config.cmake.in mavlink-new/cmake/mavlink-c-library-v2Config.cmake.in
 --- mavlink-pristine/cmake/mavlink-c-library-v2Config.cmake.in	1969-12-31 19:00:00.000000000 -0500
-+++ mavlink-new/cmake/mavlink-c-library-v2Config.cmake.in	2026-10-29 00:56:46.935964812 -0400
++++ mavlink-new/cmake/mavlink-c-library-v2Config.cmake.in	2026-10-31 12:38:45.070959163 -0400
 @@ -0,0 +1,3 @@
 +@PACKAGE_INIT@
 +
 +include("${CMAKE_CURRENT_LIST_DIR}/@PROJECT_NAME@Targets.cmake")
+diff -ruN mavlink-pristine/cmake/mavlink_roundtrip_test.c.in mavlink-new/cmake/mavlink_roundtrip_test.c.in
+--- mavlink-pristine/cmake/mavlink_roundtrip_test.c.in	1969-12-31 19:00:00.000000000 -0500
++++ mavlink-new/cmake/mavlink_roundtrip_test.c.in	2026-10-31 12:42:19.281346044 -0400
+@@ -0,0 +1,63 @@
++/* Exercises the pack/unpack round-trip self-test code that mavgen
++ * generates into every dialect's testsuite.h (upstream mavlink/mavlink's
++ * own C-generator test harness), for the single dialect @MAVLINK_TEST_DIALECT@
++ * vendored in this repository. c_library_v2 ships these testsuite.h files
++ * but no driver program and no real MAVLINK_ASSERT (protocol.h's default is
++ * a no-op), so this file supplies both. */
++
++#include <stdio.h>
++#include <stdlib.h>
++
++/* protocol.h's default MAVLINK_ASSERT(x) expands to nothing, and CMake's
++ * default Release build type (which nixpkgs' cmake setup hook always
++ * selects) also disables plain assert() via -DNDEBUG, so define an
++ * assertion macro that always aborts loudly on failure regardless of
++ * build type. */
++#define MAVLINK_ASSERT(x)                                                   \
++    do {                                                                    \
++        if (!(x)) {                                                         \
++            fprintf(stderr, "MAVLINK_ASSERT failed: %s:%d: %s\n",           \
++                    __FILE__, __LINE__, #x);                                \
++            exit(1);                                                        \
++        }                                                                   \
++    } while (0)
++
++/* testsuite.h also round-trips every message through its wire-format
++ * mavlink_msg_*_send()/_to_send_buffer() path, which only exist when
++ * MAVLINK_USE_CONVENIENCE_FUNCTIONS is defined, and which in turn require
++ * the embedder to supply comm_send_ch() (mavlink_helpers.h says as much
++ * right above its own, commented-out, example implementation). Route it
++ * through the real streaming parser (mavlink_parse_char) so comm_send_ch
++ * behaves the same way a real transport's receive side would. */
++#define MAVLINK_USE_CONVENIENCE_FUNCTIONS
++
++/* mavlink_types.h (included by mavlink.h below) only declares the type;
++ * mavlink_helpers.h's send-path expects an application-supplied global of
++ * this type named mavlink_system, and calls comm_send_ch() before either
++ * one is declared in this file's textual order, so pull in the type and
++ * forward-declare/define both ahead of the dialect's own mavlink.h. */
++#include "mavlink_types.h"
++
++void comm_send_ch(mavlink_channel_t chan, uint8_t ch);
++mavlink_system_t mavlink_system = { 1, 1 };
++
++#include "@MAVLINK_TEST_DIALECT@/mavlink.h"
++#include "@MAVLINK_TEST_DIALECT@/testsuite.h"
++
++static mavlink_message_t *mavlink_test_last_msg;
++
++void comm_send_ch(mavlink_channel_t chan, uint8_t ch)
++{
++    mavlink_status_t status;
++    (void)mavlink_parse_char(chan, ch, mavlink_test_last_msg, &status);
++}
++
++int main(void)
++{
++    mavlink_message_t last_msg;
++
++    mavlink_test_last_msg = &last_msg;
++    mavlink_test_all(1, 1, &last_msg);
++    printf("@MAVLINK_TEST_DIALECT@: all message pack/unpack round-trips OK\n");
++    return 0;
++}
 diff -ruN mavlink-pristine/CMakeLists.txt mavlink-new/CMakeLists.txt
 --- mavlink-pristine/CMakeLists.txt	1969-12-31 19:00:00.000000000 -0500
-+++ mavlink-new/CMakeLists.txt	2026-10-29 00:56:40.359883794 -0400
-@@ -0,0 +1,53 @@
++++ mavlink-new/CMakeLists.txt	2026-10-31 12:42:51.178627812 -0400
+@@ -0,0 +1,93 @@
 +cmake_minimum_required(VERSION 3.16)
 +project(mavlink-c-library-v2 VERSION 1.0 LANGUAGES C)
 +
@@ -28,6 +95,46 @@ diff -ruN mavlink-pristine/CMakeLists.txt mavlink-new/CMakeLists.txt
 +
 +add_library(${PROJECT_NAME}::mavlink ALIAS mavlink)
 +
++# Upstream (mavlink/mavlink) generates a pack/unpack round-trip self-test
++# (testsuite.h, using MAVLINK_ASSERT) into every dialect alongside its
++# message headers, but c_library_v2 vendors only the generated headers, not
++# the generator's own test driver. Supply that driver here so the round-trip
++# checks mavgen itself produces actually run against the headers we package.
++include(CTest)
++
++if(BUILD_TESTING)
++    file(GLOB MAVLINK_TESTSUITE_HEADERS RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}" "*/testsuite.h")
++
++    foreach(_testsuite_header ${MAVLINK_TESTSUITE_HEADERS})
++        get_filename_component(MAVLINK_TEST_DIALECT "${_testsuite_header}" DIRECTORY)
++
++        # "all" is mavlink's own aggregate of every other dialect's XML, and
++        # its generated testsuite.h has an upstream mavgen bug: it both
++        # recurses into itself (infinite recursion at runtime) and defines
++        # a second, empty mavlink_test_all() outside its own include guard
++        # (a compile error). Every message it would exercise is already
++        # covered by testing its constituent dialects individually below,
++        # so skip only this one, broken, redundant aggregate.
++        if(MAVLINK_TEST_DIALECT STREQUAL "all")
++            continue()
++        endif()
++
++        set(_test_src "${CMAKE_CURRENT_BINARY_DIR}/mavlink_roundtrip_test_${MAVLINK_TEST_DIALECT}.c")
++        configure_file(
++            "${CMAKE_CURRENT_SOURCE_DIR}/cmake/mavlink_roundtrip_test.c.in"
++            "${_test_src}"
++            @ONLY
++        )
++
++        add_executable(mavlink_roundtrip_test_${MAVLINK_TEST_DIALECT} "${_test_src}")
++        target_link_libraries(mavlink_roundtrip_test_${MAVLINK_TEST_DIALECT} PRIVATE mavlink)
++        add_test(
++            NAME mavlink_roundtrip_${MAVLINK_TEST_DIALECT}
++            COMMAND mavlink_roundtrip_test_${MAVLINK_TEST_DIALECT}
++        )
++    endforeach()
++endif()
++
 +install(TARGETS mavlink
 +    EXPORT ${PROJECT_NAME}Targets
 +)
diff --git a/pkgs/by-name/ma/mavlink-c-library-v2/package.nix b/pkgs/by-name/ma/mavlink-c-library-v2/package.nix
index a51947b5d94a..39cc610cacb8 100644
--- a/pkgs/by-name/ma/mavlink-c-library-v2/package.nix
+++ b/pkgs/by-name/ma/mavlink-c-library-v2/package.nix
@@ -10,6 +10,17 @@
 # dialects. Upstream ships no build system; the CMake interface library here
 # is ours, exposing the same four include directories consumers of this repo
 # have always used directly (root, all/, common/, development/).
+#
+# Upstream's own C-generator (mavgen) also generates a pack/unpack round-trip
+# self-test (testsuite.h, built on a MAVLINK_ASSERT macro) into every
+# dialect, right alongside its message headers - but c_library_v2 vendors
+# only the generated headers, not the generator's own test driver or a real
+# MAVLINK_ASSERT (protocol.h's shipped default is a no-op). cmake-build.patch
+# supplies both, so these round-trip checks actually run, one dialect at a
+# time, against the headers this derivation packages (the "all" meta-dialect
+# is skipped: its testsuite.h has an upstream mavgen bug - see the patch -
+# and every message it contains is already covered via its 18 constituent
+# dialects).
 stdenv.mkDerivation (finalAttrs: {
   pname = "mavlink-c-library-v2";
   version = "0-unstable-2026-10-28";
@@ -29,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./cmake-build.patch
   ];
 
+  doCheck = true;
+
   nativeBuildInputs = [ cmake ];
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
