From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] shark: init at 4.0-unstable-2024-05-25
Date: Sat, 01 Mar 2025 09:50:29 +0000
Message-ID: <386032.patch.1a9a49498d73@nixpkgs.nixlore.dev>
In-Reply-To: <386032@nixpkgs.nixlore.dev>
References: <386032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386032/commits/1a9a49498d73ff7809b2b5a7a5ab4c8629c86635
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* init at an unstable version based on commit on 2024-05-25 as no more official release from 4.0.1 onwards.
---
 pkgs/by-name/sh/shark/package.nix             | 52 +++++++++++++++++++
 .../sh/shark/shark-1-disable-hdf5-all.diff    | 21 ++++++++
 .../shark/shark-2-ext-num-literals-all.diff   | 13 +++++
 3 files changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/sh/shark/package.nix
 create mode 100644 pkgs/by-name/sh/shark/shark-1-disable-hdf5-all.diff
 create mode 100644 pkgs/by-name/sh/shark/shark-2-ext-num-literals-all.diff

diff --git a/pkgs/by-name/sh/shark/package.nix b/pkgs/by-name/sh/shark/package.nix
new file mode 100644
index 000000000000..0400abbe2f02
--- /dev/null
+++ b/pkgs/by-name/sh/shark/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  boost,
+  cmake,
+  fetchFromGitHub,
+  openssl,
+  stdenv,
+  enableOpenMP ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "shark";
+  version = "4.0-unstable-2024-05-25";
+
+  src = fetchFromGitHub {
+    owner = "Shark-ML";
+    repo = "Shark";
+    rev = "16a7cecf1c012ceaa406e3a5af54d1a6a47d5cda";
+    hash = "sha256-xwniI2+Kry04zQqlYjMTp60O6YLibFy+Q/2CY0PHpqs=";
+  };
+
+  # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/tree/develop/SuperBuild/patches/SHARK?ref_type=heads
+  # patch of hdf5 seems to be not needed based on latest master branch of shark as HDF5 has been removed
+  # c.f https://github.com/Shark-ML/Shark/commit/221c1f2e8abfffadbf3c5ef7cf324bc6dc9b4315
+  patches = [ ./shark-2-ext-num-literals-all.diff ];
+
+  # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/SuperBuild/CMake/External_shark.cmake?ref_type=heads
+  cmakeFlags =
+    [
+      (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+      (lib.cmakeBool "BUILD_EXAMPLES" false)
+      (lib.cmakeBool "BUILD_DOCS" false)
+      (lib.cmakeBool "BUILD_TESTING" false)
+      (lib.cmakeBool "ENABLE_CBLAS" false)
+    ]
+    ++ lib.optionals (!enableOpenMP) [
+      (lib.cmakeBool "ENABLE_OPENMP" false)
+    ];
+
+  buildInputs = [
+    boost
+    openssl
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "Fast, modular, general open-source C++ machine learning library";
+    homepage = "https://shark-ml.github.io/Shark/";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ daspk04 ];
+  };
+})
diff --git a/pkgs/by-name/sh/shark/shark-1-disable-hdf5-all.diff b/pkgs/by-name/sh/shark/shark-1-disable-hdf5-all.diff
new file mode 100644
index 000000000000..e7fba1953d4d
--- /dev/null
+++ b/pkgs/by-name/sh/shark/shark-1-disable-hdf5-all.diff
@@ -0,0 +1,21 @@
+diff -burN Shark.orig/CMakeLists.txt Shark/CMakeLists.txt
+--- Shark.orig/CMakeLists.txt	2016-09-02 17:04:54.000000000 +0200
++++ Shark/CMakeLists.txt	2017-07-31 16:41:18.563473752 +0200
+@@ -194,6 +194,8 @@
+ #####################################################################
+ #           HDF5 configuration
+ #####################################################################
++option(ENABLE_HDF5 "Use HDF5" ON)
++if(ENABLE_HDF5)
+ find_package(HDF5 COMPONENTS C CXX HL QUIET)
+ mark_as_advanced(HDF5_DIR)
+ if(HDF5_FOUND)
+@@ -215,7 +217,7 @@
+ else()
+ 	message(STATUS "HDF5 not found, skip")
+ endif()
+-
++endif() #ENABLE_HDF5
+ #####################################################################
+ #           ATLAS configuration
+ #####################################################################
diff --git a/pkgs/by-name/sh/shark/shark-2-ext-num-literals-all.diff b/pkgs/by-name/sh/shark/shark-2-ext-num-literals-all.diff
new file mode 100644
index 000000000000..0b964c1b9ada
--- /dev/null
+++ b/pkgs/by-name/sh/shark/shark-2-ext-num-literals-all.diff
@@ -0,0 +1,13 @@
+diff -burN Shark.orig/CMakeLists.txt Shark/CMakeLists.txt
+--- Shark.orig/CMakeLists.txt	2018-02-05 18:04:58.012612932 +0100
++++ Shark/CMakeLists.txt	2018-02-05 18:20:50.032233165 +0100
+@@ -415,6 +415,9 @@
+ #####################################################################
+ #                       General Path settings
+ #####################################################################
++if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
++  add_definitions(-fext-numeric-literals)
++endif()
+ include_directories( ${shark_SOURCE_DIR}/include )
+ include_directories( ${shark_BINARY_DIR}/include )
+ add_subdirectory( include )
