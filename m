From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] foundationdb: 7.1.32 -> 7.3.42
Date: Sun, 29 Dec 2024 14:38:38 +0000
Message-ID: <369145.patch.c1f8b214cc4a@nixpkgs.nixlore.dev>
In-Reply-To: <369145@nixpkgs.nixlore.dev>
References: <369145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369145/commits/c1f8b214cc4a8d826643d4557161f345452a9b0e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes fixes for GCC 14 and using non‐vendored libraries.
---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 .../services/databases/foundationdb.md        |   4 +-
 pkgs/servers/foundationdb/cmake.nix           |  27 ++--
 pkgs/servers/foundationdb/default.nix         |  10 +-
 .../don-t-run-tests-requiring-doctest.patch   | 128 ------------------
 .../patches/fix-open-with-O_CREAT.patch       |  25 ----
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   4 +-
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 +-
 10 files changed, 26 insertions(+), 178 deletions(-)
 delete mode 100644 pkgs/servers/foundationdb/patches/don-t-run-tests-requiring-doctest.patch
 delete mode 100644 pkgs/servers/foundationdb/patches/fix-open-with-O_CREAT.patch

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 39e75a30446e..c47101b1b1ff 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -141,6 +141,8 @@
 
 - `ente-auth` now uses the name `enteauth` for its binary. The previous name was `ente_auth`.
 
+- `foundationdb` was upgraded to 7.3.
+
 - `fluxus` has been removed, as it depends on `racket_7_9` and had no updates in 9 years.
 
 - `renovate` was updated to v39. See the [upstream release notes](https://docs.renovatebot.com/release-notes-for-major-versions/#version-39) for breaking changes.
diff --git a/nixos/modules/services/databases/foundationdb.md b/nixos/modules/services/databases/foundationdb.md
index 9f7addc9c140..3cf17f1e6362 100644
--- a/nixos/modules/services/databases/foundationdb.md
+++ b/nixos/modules/services/databases/foundationdb.md
@@ -18,7 +18,7 @@ To enable FoundationDB, add the following to your
 ```nix
 {
   services.foundationdb.enable = true;
-  services.foundationdb.package = pkgs.foundationdb71; # FoundationDB 7.1.x
+  services.foundationdb.package = pkgs.foundationdb73; # FoundationDB 7.r3.x
 }
 ```
 
@@ -68,7 +68,7 @@ necessary Python modules).
 ```ShellSession
 a@link> cat fdb-status.py
 #! /usr/bin/env nix-shell
-#! nix-shell -i python -p python pythonPackages.foundationdb71
+#! nix-shell -i python -p python pythonPackages.foundationdb73
 
 import fdb
 import json
diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
index 015177d558c0..42a9b38ea781 100644
--- a/pkgs/servers/foundationdb/cmake.nix
+++ b/pkgs/servers/foundationdb/cmake.nix
@@ -2,7 +2,7 @@
 
 { lib, fetchFromGitHub
 , cmake, ninja, python3, openjdk8, mono, pkg-config
-, msgpack-cxx, toml11
+, msgpack-cxx, toml11, jemalloc, doctest
 
 , gccStdenv, llvmPackages
 , useClang ? false
@@ -37,7 +37,9 @@ let
           inherit rev hash;
         };
 
-        buildInputs = [ ssl boost msgpack-cxx toml11 ];
+        buildInputs = [ ssl boost msgpack-cxx toml11 jemalloc ];
+
+        checkInputs = [ doctest ];
 
         nativeBuildInputs = [ pkg-config cmake ninja python3 openjdk8 mono ]
           ++ lib.optionals useClang [ llvmPackages.lld ];
@@ -55,9 +57,7 @@ let
             # >   Could not find lz4_STATIC_LIBRARIES using the following names: liblz4.a
             "-DSSD_ROCKSDB_EXPERIMENTAL=FALSE"
 
-            # FoundationDB's CMake is hardcoded to pull in jemalloc as an external
-            # project at build time.
-            "-DUSE_JEMALLOC=FALSE"
+            "-DBUILD_DOCUMENTATION=FALSE"
 
             # LTO brings up overall build time, but results in much smaller
             # binaries for all users and the cache.
@@ -68,8 +68,8 @@ let
             # Same with LLD when Clang is available.
             (lib.optionalString useClang    "-DUSE_LD=LLD")
             (lib.optionalString (!useClang) "-DUSE_LD=GOLD")
-          ] ++ lib.optionals (lib.versionOlder version "7.2.0")
-          [ # FIXME: why can't openssl be found automatically?
+
+            # FIXME: why can't openssl be found automatically?
             "-DOPENSSL_USE_STATIC_LIBS=FALSE"
             "-DOPENSSL_CRYPTO_LIBRARY=${ssl.out}/lib/libcrypto.so"
             "-DOPENSSL_SSL_LIBRARY=${ssl.out}/lib/libssl.so"
@@ -77,19 +77,16 @@ let
 
         hardeningDisable = [ "fortify" ];
 
-        env.NIX_CFLAGS_COMPILE = toString [
-          # Needed with GCC 12
-          "-Wno-error=missing-template-keyword"
-          # Needed to compile on aarch64
-          (lib.optionalString stdenv.hostPlatform.isAarch64 "-march=armv8-a+crc")
-        ];
-
         inherit patches;
 
-        # allow using any msgpack-cxx version
         postPatch = ''
+          # allow using any msgpack-cxx version
           substituteInPlace cmake/GetMsgpack.cmake \
             --replace-warn 'find_package(msgpack-cxx 6 QUIET CONFIG)' 'find_package(msgpack-cxx QUIET CONFIG)'
+
+          # Use our doctest package
+          substituteInPlace bindings/c/test/unit/third_party/CMakeLists.txt \
+            --replace-fail '/opt/doctest_proj_2.4.8' '${doctest}/include'
         '';
 
         # the install phase for cmake is pretty wonky right now since it's not designed to
diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
index 95b4aeddcedf..4962b521f372 100644
--- a/pkgs/servers/foundationdb/default.nix
+++ b/pkgs/servers/foundationdb/default.nix
@@ -15,23 +15,23 @@
   pkg-config,
   msgpack-cxx,
   toml11,
+  jemalloc,
+  doctest,
 }@args:
 
 let
   cmakeBuild = import ./cmake.nix args;
 in
 {
-  foundationdb71 = cmakeBuild {
-    version = "7.1.32";
-    hash = "sha256-CNJ4w1ECadj2KtcfbBPBQpXQeq9BAiw54hUgRTWPFzY=";
+  foundationdb73 = cmakeBuild {
+    version = "7.3.42";
+    hash = "sha256-jQcm+HLai5da2pZZ7iLdN6fpQZxf5+/kkfv9OSXQ57c=";
     boost = boost178;
     ssl = openssl;
 
     patches = [
       ./patches/disable-flowbench.patch
-      ./patches/don-t-run-tests-requiring-doctest.patch
       ./patches/don-t-use-static-boost-libs.patch
-      ./patches/fix-open-with-O_CREAT.patch
       # GetMsgpack: add 4+ versions of upstream
       # https://github.com/apple/foundationdb/pull/10935
       (fetchpatch {
diff --git a/pkgs/servers/foundationdb/patches/don-t-run-tests-requiring-doctest.patch b/pkgs/servers/foundationdb/patches/don-t-run-tests-requiring-doctest.patch
deleted file mode 100644
index 702245bd52ff..000000000000
--- a/pkgs/servers/foundationdb/patches/don-t-run-tests-requiring-doctest.patch
+++ /dev/null
@@ -1,128 +0,0 @@
-From 10c502fd36df24f1fdbdeff446982ff5247ba20e Mon Sep 17 00:00:00 2001
-From: Jente Hidskes Ankarberg <jente@griffin.sh>
-Date: Thu, 9 Feb 2023 12:40:21 +0100
-Subject: [PATCH] Don't run tests requiring doctest
-
-Doctest is unconditionally pulled in as an external project, which we can't do
----
- bindings/c/CMakeLists.txt | 59 ---------------------------------------
- 1 file changed, 59 deletions(-)
-
-diff --git bindings/c/CMakeLists.txt bindings/c/CMakeLists.txt
-index b1a187b99..25b626819 100644
---- a/bindings/c/CMakeLists.txt
-+++ b/bindings/c/CMakeLists.txt
-@@ -84,7 +84,6 @@ if(NOT WIN32)
-     test/mako/mako.h
-     test/mako/utils.c
-     test/mako/utils.h)
--  add_subdirectory(test/unit/third_party)
-   find_package(Threads REQUIRED)
-   set(UNIT_TEST_SRCS
-     test/unit/unit_tests.cpp
-@@ -93,10 +92,6 @@ if(NOT WIN32)
- 
-   set(UNIT_TEST_VERSION_510_SRCS test/unit/unit_tests_version_510.cpp)
-   set(TRACE_PARTIAL_FILE_SUFFIX_TEST_SRCS test/unit/trace_partial_file_suffix_test.cpp)
--  set(DISCONNECTED_TIMEOUT_UNIT_TEST_SRCS
--    test/unit/disconnected_timeout_tests.cpp
--    test/unit/fdb_api.cpp
--    test/unit/fdb_api.hpp)
- 
-   set(API_TESTER_SRCS
-     test/apitester/fdb_c_api_tester.cpp
-@@ -128,11 +123,7 @@ if(NOT WIN32)
-     add_library(fdb_c_txn_size_test OBJECT test/txn_size_test.c test/test.h)
-     add_library(fdb_c_client_memory_test OBJECT test/client_memory_test.cpp test/unit/fdb_api.cpp test/unit/fdb_api.hpp)
-     add_library(mako OBJECT ${MAKO_SRCS})
--    add_library(fdb_c_setup_tests OBJECT test/unit/setup_tests.cpp)
--    add_library(fdb_c_unit_tests OBJECT ${UNIT_TEST_SRCS})
--    add_library(fdb_c_unit_tests_version_510 OBJECT ${UNIT_TEST_VERSION_510_SRCS})
-     add_library(trace_partial_file_suffix_test OBJECT ${TRACE_PARTIAL_FILE_SUFFIX_TEST_SRCS})
--    add_library(disconnected_timeout_unit_tests OBJECT ${DISCONNECTED_TIMEOUT_UNIT_TEST_SRCS})
-     add_library(fdb_c_api_tester OBJECT ${API_TESTER_SRCS})
-   else()
-     add_executable(fdb_c_performance_test test/performance_test.c test/test.h)
-@@ -140,11 +131,7 @@ if(NOT WIN32)
-     add_executable(fdb_c_txn_size_test test/txn_size_test.c test/test.h)
-     add_executable(fdb_c_client_memory_test test/client_memory_test.cpp test/unit/fdb_api.cpp test/unit/fdb_api.hpp)
-     add_executable(mako ${MAKO_SRCS})
--    add_executable(fdb_c_setup_tests test/unit/setup_tests.cpp)
--    add_executable(fdb_c_unit_tests ${UNIT_TEST_SRCS})
--    add_executable(fdb_c_unit_tests_version_510 ${UNIT_TEST_VERSION_510_SRCS})
-     add_executable(trace_partial_file_suffix_test ${TRACE_PARTIAL_FILE_SUFFIX_TEST_SRCS})
--    add_executable(disconnected_timeout_unit_tests ${DISCONNECTED_TIMEOUT_UNIT_TEST_SRCS})
-     add_executable(fdb_c_api_tester ${API_TESTER_SRCS})
-     strip_debug_symbols(fdb_c_performance_test)
-     strip_debug_symbols(fdb_c_ryw_benchmark)
-@@ -155,20 +142,7 @@ if(NOT WIN32)
-   target_link_libraries(fdb_c_ryw_benchmark PRIVATE fdb_c Threads::Threads)
-   target_link_libraries(fdb_c_txn_size_test PRIVATE fdb_c Threads::Threads)
-   target_link_libraries(fdb_c_client_memory_test PRIVATE fdb_c Threads::Threads)
--
--  add_dependencies(fdb_c_setup_tests doctest)
--  add_dependencies(fdb_c_unit_tests doctest)
--  add_dependencies(fdb_c_unit_tests_version_510 doctest)
--  add_dependencies(disconnected_timeout_unit_tests doctest)
--  target_include_directories(fdb_c_setup_tests PUBLIC ${DOCTEST_INCLUDE_DIR})
--  target_include_directories(fdb_c_unit_tests PUBLIC ${DOCTEST_INCLUDE_DIR})
--  target_include_directories(fdb_c_unit_tests_version_510 PUBLIC ${DOCTEST_INCLUDE_DIR})
--  target_include_directories(disconnected_timeout_unit_tests PUBLIC ${DOCTEST_INCLUDE_DIR})
--  target_link_libraries(fdb_c_setup_tests PRIVATE fdb_c Threads::Threads)
--  target_link_libraries(fdb_c_unit_tests PRIVATE fdb_c Threads::Threads fdbclient)
--  target_link_libraries(fdb_c_unit_tests_version_510 PRIVATE fdb_c Threads::Threads)
-   target_link_libraries(trace_partial_file_suffix_test PRIVATE fdb_c Threads::Threads flow)
--  target_link_libraries(disconnected_timeout_unit_tests PRIVATE fdb_c Threads::Threads)
- 
- if(USE_SANITIZER)
-   target_link_libraries(fdb_c_api_tester PRIVATE fdb_c toml11_target Threads::Threads fmt::fmt boost_asan)
-@@ -203,46 +177,13 @@ endif()
-     DEPENDS fdb_c
-     COMMENT "Copy libfdb_c to use as external client for test")
-   add_custom_target(external_client DEPENDS ${CMAKE_CURRENT_BINARY_DIR}/libfdb_c_external.so)
--  add_dependencies(fdb_c_unit_tests external_client)
--  add_dependencies(disconnected_timeout_unit_tests external_client)
-   add_dependencies(fdb_c_api_tester external_client)
- 
--  add_fdbclient_test(
--    NAME fdb_c_setup_tests
--    COMMAND $<TARGET_FILE:fdb_c_setup_tests>)
--  add_fdbclient_test(
--    NAME fdb_c_unit_tests
--    COMMAND $<TARGET_FILE:fdb_c_unit_tests>
--            @CLUSTER_FILE@
--            fdb)
--  add_fdbclient_test(
--    NAME fdb_c_unit_tests_version_510
--    COMMAND $<TARGET_FILE:fdb_c_unit_tests_version_510>
--            @CLUSTER_FILE@
--            fdb)
-   add_fdbclient_test(
-     NAME trace_partial_file_suffix_test
-     COMMAND $<TARGET_FILE:trace_partial_file_suffix_test>
-             @CLUSTER_FILE@
-             fdb)
--  add_fdbclient_test(
--    NAME fdb_c_external_client_unit_tests
--    COMMAND $<TARGET_FILE:fdb_c_unit_tests>
--            @CLUSTER_FILE@
--            fdb
--            ${CMAKE_CURRENT_BINARY_DIR}/libfdb_c_external.so
--            )
--  add_unavailable_fdbclient_test(
--    NAME disconnected_timeout_unit_tests
--    COMMAND $<TARGET_FILE:disconnected_timeout_unit_tests>
--            @CLUSTER_FILE@
--            )
--  add_unavailable_fdbclient_test(
--    NAME disconnected_timeout_external_client_unit_tests
--    COMMAND $<TARGET_FILE:disconnected_timeout_unit_tests>
--            @CLUSTER_FILE@
--            ${CMAKE_CURRENT_BINARY_DIR}/libfdb_c_external.so
--            )
-   add_fdbclient_test(
-     NAME fdb_c_api_tests
-     DISABLE_LOG_DUMP
--- 
-2.37.1 (Apple Git-137.1)
-
diff --git a/pkgs/servers/foundationdb/patches/fix-open-with-O_CREAT.patch b/pkgs/servers/foundationdb/patches/fix-open-with-O_CREAT.patch
deleted file mode 100644
index 23a642cb28fd..000000000000
--- a/pkgs/servers/foundationdb/patches/fix-open-with-O_CREAT.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 533d064ce028a7ebd0ef3a845cb69f10ca04b09f Mon Sep 17 00:00:00 2001
-From: Jente Hidskes Ankarberg <jente@griffin.sh>
-Date: Fri, 17 Feb 2023 00:07:20 +0100
-Subject: [PATCH 2/2] fix open with O_CREAT
-
----
- fdbbackup/FileDecoder.actor.cpp | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git fdbbackup/FileDecoder.actor.cpp fdbbackup/FileDecoder.actor.cpp
-index 71f693259..547147ea0 100644
---- a/fdbbackup/FileDecoder.actor.cpp
-+++ b/fdbbackup/FileDecoder.actor.cpp
-@@ -433,7 +433,7 @@ public:
- 					platform::createDirectory(path);
- 				}
- 			}
--			self->lfd = open(self->file.fileName.c_str(), O_WRONLY | O_CREAT | O_TRUNC);
-+			self->lfd = open(self->file.fileName.c_str(), O_WRONLY | O_CREAT | O_TRUNC, 0600);
- 			if (self->lfd == -1) {
- 				TraceEvent(SevError, "OpenLocalFileFailed").detail("File", self->file.fileName);
- 				throw platform_error();
--- 
-2.38.1
-
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 39f79cb6efe0..3d51373e780a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -403,6 +403,7 @@ mapAliases {
   fmt_8 = throw "fmt_8 has been removed as it is obsolete and was no longer used in the tree"; # Added 2024-11-12
   foldingathome = throw "'foldingathome' has been renamed to/replaced by 'fahclient'"; # Converted to throw 2024-10-17
   forgejo-actions-runner = forgejo-runner; # Added 2024-04-04
+  foundationdb71 = throw "foundationdb71 has been removed; please upgrade to foundationdb73"; # Added 2024-12-28
 
   fractal-next = fractal; # added 2023-11-25
   framework-system-tools = framework-tool; # added 2023-12-09
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86ce4f1eb9a2..2832235302bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3413,10 +3413,10 @@ with pkgs;
   fdbPackages = dontRecurseIntoAttrs (callPackage ../servers/foundationdb { });
 
   inherit (fdbPackages)
-    foundationdb71
+    foundationdb73
   ;
 
-  foundationdb = foundationdb71;
+  foundationdb = foundationdb73;
 
   fuse-ext2 = darwin.apple_sdk_11_0.callPackage ../tools/filesystems/fuse-ext2 { };
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 83264b2be12a..0821a1968fc0 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -233,6 +233,7 @@ mapAliases ({
   foundationdb52 = throw "foundationdb52 is no longer maintained, use foundationdb71 instead"; # added 2023-06-06
   foundationdb60 = throw "foundationdb60 is no longer maintained, use foundationdb71 instead"; # added 2023-06-06
   foundationdb61 = throw "foundationdb61 is no longer maintained, use foundationdb71 instead"; # added 2023-06-06
+  foundationdb71 = throw "foundationdb71 has been removed, use foundationdb73 instead"; # added 2024-12-28
   functorch = throw "functorch is now part of the torch package and has therefore been removed. See https://github.com/pytorch/functorch/releases/tag/v1.13.0 for more info."; # added 2022-12-01
   functools32 = throw "functool32 was removed from nixpkgs, because python 2.7 has reach end of life in early 2020"; # added 2024-05-16
   fritzprofiles = throw "fritzprofiles was removed from nixpkgs, because it was removed as dependency of home-assistant for which it was pacakged."; # added 2024-01-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1056a924484e..f793a2d92bd2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4903,7 +4903,7 @@ self: super: with self; {
 
   formulaic = callPackage ../development/python-modules/formulaic { };
 
-  foundationdb71 = callPackage ../servers/foundationdb/python.nix { foundationdb = pkgs.foundationdb71; };
+  foundationdb73 = callPackage ../servers/foundationdb/python.nix { foundationdb = pkgs.foundationdb73; };
 
   fountains = callPackage ../development/python-modules/fountains { };
 
