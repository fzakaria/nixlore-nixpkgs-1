From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rapidjson: move to by-name, reformat
Date: Sat, 02 Nov 2024 14:23:02 +0000
Message-ID: <353136.patch.7d40d31ade82@nixpkgs.nixlore.dev>
In-Reply-To: <353136@nixpkgs.nixlore.dev>
References: <353136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353136/commits/7d40d31ade82071440671121fcf31adf50517b8f
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidjson/package.nix         | 84 +++++++++++++++++++
 .../suppress-valgrind-failures.patch          | 36 ++++++++
 .../ra/rapidjson/use-nixpkgs-gtest.patch      | 43 ++++++++++
 .../libraries/rapidjson/default.nix           | 79 -----------------
 .../suppress-valgrind-failures.patch          | 36 --------
 .../rapidjson/use-nixpkgs-gtest.patch         | 43 ----------
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 163 insertions(+), 160 deletions(-)
 create mode 100644 pkgs/by-name/ra/rapidjson/package.nix
 create mode 100644 pkgs/by-name/ra/rapidjson/suppress-valgrind-failures.patch
 create mode 100644 pkgs/by-name/ra/rapidjson/use-nixpkgs-gtest.patch
 delete mode 100644 pkgs/development/libraries/rapidjson/default.nix
 delete mode 100644 pkgs/development/libraries/rapidjson/suppress-valgrind-failures.patch
 delete mode 100644 pkgs/development/libraries/rapidjson/use-nixpkgs-gtest.patch

diff --git a/pkgs/by-name/ra/rapidjson/package.nix b/pkgs/by-name/ra/rapidjson/package.nix
new file mode 100644
index 000000000000..5263df6abbf2
--- /dev/null
+++ b/pkgs/by-name/ra/rapidjson/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  doxygen,
+  graphviz,
+  gtest,
+  valgrind,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rapidjson";
+  version = "unstable-2024-04-09";
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "Tencent";
+    repo = "rapidjson";
+    rev = "ab1842a2dae061284c0a62dca1cc6d5e7e37e346";
+    hash = "sha256-kAGVJfDHEUV2qNR1LpnWq3XKBJy4hD3Swh6LX5shJpM=";
+  };
+
+  patches = [
+    ./use-nixpkgs-gtest.patch
+    # https://github.com/Tencent/rapidjson/issues/2214
+    ./suppress-valgrind-failures.patch
+  ];
+
+  postPatch = ''
+    for f in doc/Doxyfile.*; do
+      substituteInPlace $f \
+        --replace-fail "WARN_IF_UNDOCUMENTED   = YES" "WARN_IF_UNDOCUMENTED   = NO"
+    done
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    graphviz
+  ];
+
+  buildInputs = [
+    gtest
+  ];
+
+  strictDeps = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "RAPIDJSON_BUILD_DOC" true)
+    (lib.cmakeBool "RAPIDJSON_BUILD_TESTS" true)
+    (lib.cmakeBool "RAPIDJSON_BUILD_EXAMPLES" true)
+    # gtest 1.13+ requires C++14 or later.
+    (lib.cmakeBool "RAPIDJSON_BUILD_CXX11" false)
+    (lib.cmakeBool "RAPIDJSON_BUILD_CXX17" true)
+    # Prevent -march=native
+    (lib.cmakeBool "RAPIDJSON_ENABLE_INSTRUMENTATION_OPT" false)
+    # Disable -Werror by using build type specific flags, which are
+    # added after general CMAKE_CXX_FLAGS.
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS_RELEASE" "-Wno-error")
+  ];
+
+  doCheck = !(stdenv.hostPlatform.isStatic || stdenv.hostPlatform.isDarwin);
+
+  nativeCheckInputs = [
+    valgrind
+  ];
+
+  meta = with lib; {
+    description = "Fast JSON parser/generator for C++ with both SAX/DOM style API";
+    homepage = "http://rapidjson.org/";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      dotlambda
+      Madouura
+      tobim
+    ];
+  };
+})
diff --git a/pkgs/by-name/ra/rapidjson/suppress-valgrind-failures.patch b/pkgs/by-name/ra/rapidjson/suppress-valgrind-failures.patch
new file mode 100644
index 000000000000..dd06ba6a6971
--- /dev/null
+++ b/pkgs/by-name/ra/rapidjson/suppress-valgrind-failures.patch
@@ -0,0 +1,36 @@
+diff --git a/test/valgrind.supp b/test/valgrind.supp
+index c9d3d226..63af7bf9 100644
+--- a/test/valgrind.supp
++++ b/test/valgrind.supp
+@@ -24,3 +24,31 @@
+    fun:*Uri*Parse_UTF16_Std*
+ }
+ 
++{
++   Suppress memcpy_chk valgrind report 5
++   Memcheck:Overlap
++   fun:__memcpy_chk
++   fun:*dtoa_normal*
++}
++
++{
++   Suppress memcpy_chk valgrind report 6
++   Memcheck:Overlap
++   fun:__memcpy_chk
++   fun:*dtoa_maxDecimalPlaces*
++}
++
++{
++   Suppress memcpy_chk valgrind report 7
++   Memcheck:Overlap
++   fun:__memcpy_chk
++   ...
++   fun:*Reader*ParseDoubleHandler*
++}
++
++{
++   Suppress memcpy_chk valgrind report 8
++   Memcheck:Overlap
++   fun:__memcpy_chk
++   fun:*Reader*ParseNumber_NormalPrecisionError*
++}
diff --git a/pkgs/by-name/ra/rapidjson/use-nixpkgs-gtest.patch b/pkgs/by-name/ra/rapidjson/use-nixpkgs-gtest.patch
new file mode 100644
index 000000000000..878182ea5a5f
--- /dev/null
+++ b/pkgs/by-name/ra/rapidjson/use-nixpkgs-gtest.patch
@@ -0,0 +1,43 @@
+From b9206d360c19412d185263795d67c884feab281a Mon Sep 17 00:00:00 2001
+From: Tobias Mayer <tobim@fastmail.fm>
+Date: Mon, 29 Jul 2024 07:26:50 +0200
+Subject: [PATCH] Use nixpkgs gtest
+
+---
+ test/CMakeLists.txt | 24 ++++++------------------
+ 1 file changed, 6 insertions(+), 18 deletions(-)
+
+diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
+index 11c1b04c..3d02d475 100644
+--- a/test/CMakeLists.txt
++++ b/test/CMakeLists.txt
+@@ -1,20 +1,8 @@
+-find_package(GTestSrc)
++find_package(GTest REQUIRED)
++enable_testing()
+ 
+-IF(GTESTSRC_FOUND)
+-    enable_testing()
++set(TEST_LIBRARIES GTest::gtest GTest::gtest_main)
+ 
+-    if (WIN32 AND (NOT CYGWIN) AND (NOT MINGW))
+-        set(gtest_disable_pthreads ON)
+-        set(gtest_force_shared_crt ON)
+-    endif()
+-
+-    add_subdirectory(${GTEST_SOURCE_DIR} ${CMAKE_BINARY_DIR}/googletest)
+-    include_directories(SYSTEM ${GTEST_INCLUDE_DIR})
+-
+-    set(TEST_LIBRARIES gtest gtest_main)
+-
+-    add_custom_target(tests ALL)
+-    add_subdirectory(perftest)
+-    add_subdirectory(unittest)
+-
+-ENDIF(GTESTSRC_FOUND)
++add_custom_target(tests ALL)
++add_subdirectory(perftest)
++add_subdirectory(unittest)
+-- 
+2.45.2
+
diff --git a/pkgs/development/libraries/rapidjson/default.nix b/pkgs/development/libraries/rapidjson/default.nix
deleted file mode 100644
index 8e72b7748d65..000000000000
--- a/pkgs/development/libraries/rapidjson/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, doxygen
-, graphviz
-, gtest
-, valgrind
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rapidjson";
-  version = "unstable-2024-04-09";
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "Tencent";
-    repo = "rapidjson";
-    rev = "ab1842a2dae061284c0a62dca1cc6d5e7e37e346";
-    hash = "sha256-kAGVJfDHEUV2qNR1LpnWq3XKBJy4hD3Swh6LX5shJpM=";
-  };
-
-  patches = [
-    ./use-nixpkgs-gtest.patch
-    # https://github.com/Tencent/rapidjson/issues/2214
-    ./suppress-valgrind-failures.patch
-  ];
-
-  postPatch = ''
-    for f in doc/Doxyfile.*; do
-      substituteInPlace $f \
-        --replace-fail "WARN_IF_UNDOCUMENTED   = YES" "WARN_IF_UNDOCUMENTED   = NO"
-    done
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    graphviz
-  ];
-
-  buildInputs = [
-    gtest
-  ];
-
-  strictDeps = true;
-
-  cmakeFlags = [
-    (lib.cmakeBool "RAPIDJSON_BUILD_DOC" true)
-    (lib.cmakeBool "RAPIDJSON_BUILD_TESTS" true)
-    (lib.cmakeBool "RAPIDJSON_BUILD_EXAMPLES" true)
-    # gtest 1.13+ requires C++14 or later.
-    (lib.cmakeBool "RAPIDJSON_BUILD_CXX11" false)
-    (lib.cmakeBool "RAPIDJSON_BUILD_CXX17" true)
-    # Prevent -march=native
-    (lib.cmakeBool "RAPIDJSON_ENABLE_INSTRUMENTATION_OPT" false)
-    # Disable -Werror by using build type specific flags, which are
-    # added after general CMAKE_CXX_FLAGS.
-    (lib.cmakeFeature "CMAKE_CXX_FLAGS_RELEASE" "-Wno-error")
-  ];
-
-  doCheck = !(stdenv.hostPlatform.isStatic || stdenv.hostPlatform.isDarwin);
-
-  nativeCheckInputs = [
-    valgrind
-  ];
-
-  meta = with lib; {
-    description = "Fast JSON parser/generator for C++ with both SAX/DOM style API";
-    homepage = "http://rapidjson.org/";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ dotlambda Madouura tobim ];
-  };
-})
diff --git a/pkgs/development/libraries/rapidjson/suppress-valgrind-failures.patch b/pkgs/development/libraries/rapidjson/suppress-valgrind-failures.patch
deleted file mode 100644
index dd06ba6a6971..000000000000
--- a/pkgs/development/libraries/rapidjson/suppress-valgrind-failures.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/test/valgrind.supp b/test/valgrind.supp
-index c9d3d226..63af7bf9 100644
---- a/test/valgrind.supp
-+++ b/test/valgrind.supp
-@@ -24,3 +24,31 @@
-    fun:*Uri*Parse_UTF16_Std*
- }
- 
-+{
-+   Suppress memcpy_chk valgrind report 5
-+   Memcheck:Overlap
-+   fun:__memcpy_chk
-+   fun:*dtoa_normal*
-+}
-+
-+{
-+   Suppress memcpy_chk valgrind report 6
-+   Memcheck:Overlap
-+   fun:__memcpy_chk
-+   fun:*dtoa_maxDecimalPlaces*
-+}
-+
-+{
-+   Suppress memcpy_chk valgrind report 7
-+   Memcheck:Overlap
-+   fun:__memcpy_chk
-+   ...
-+   fun:*Reader*ParseDoubleHandler*
-+}
-+
-+{
-+   Suppress memcpy_chk valgrind report 8
-+   Memcheck:Overlap
-+   fun:__memcpy_chk
-+   fun:*Reader*ParseNumber_NormalPrecisionError*
-+}
diff --git a/pkgs/development/libraries/rapidjson/use-nixpkgs-gtest.patch b/pkgs/development/libraries/rapidjson/use-nixpkgs-gtest.patch
deleted file mode 100644
index 878182ea5a5f..000000000000
--- a/pkgs/development/libraries/rapidjson/use-nixpkgs-gtest.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-From b9206d360c19412d185263795d67c884feab281a Mon Sep 17 00:00:00 2001
-From: Tobias Mayer <tobim@fastmail.fm>
-Date: Mon, 29 Jul 2024 07:26:50 +0200
-Subject: [PATCH] Use nixpkgs gtest
-
----
- test/CMakeLists.txt | 24 ++++++------------------
- 1 file changed, 6 insertions(+), 18 deletions(-)
-
-diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
-index 11c1b04c..3d02d475 100644
---- a/test/CMakeLists.txt
-+++ b/test/CMakeLists.txt
-@@ -1,20 +1,8 @@
--find_package(GTestSrc)
-+find_package(GTest REQUIRED)
-+enable_testing()
- 
--IF(GTESTSRC_FOUND)
--    enable_testing()
-+set(TEST_LIBRARIES GTest::gtest GTest::gtest_main)
- 
--    if (WIN32 AND (NOT CYGWIN) AND (NOT MINGW))
--        set(gtest_disable_pthreads ON)
--        set(gtest_force_shared_crt ON)
--    endif()
--
--    add_subdirectory(${GTEST_SOURCE_DIR} ${CMAKE_BINARY_DIR}/googletest)
--    include_directories(SYSTEM ${GTEST_INCLUDE_DIR})
--
--    set(TEST_LIBRARIES gtest gtest_main)
--
--    add_custom_target(tests ALL)
--    add_subdirectory(perftest)
--    add_subdirectory(unittest)
--
--ENDIF(GTESTSRC_FOUND)
-+add_custom_target(tests ALL)
-+add_subdirectory(perftest)
-+add_subdirectory(unittest)
--- 
-2.45.2
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c64bfa6a756a..da2bef05d94b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22594,8 +22594,6 @@ with pkgs;
 
   rapidfuzz-cpp = callPackage ../development/libraries/rapidfuzz-cpp { };
 
-  rapidjson = callPackage ../development/libraries/rapidjson { };
-
   rapidxml = callPackage ../development/libraries/rapidxml { };
 
   rapidyaml = callPackage ../development/libraries/rapidyaml {};
