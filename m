From: "tsssni" <dingyongyu2002@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pbrt-v4: init at 0-unstable-2026-11-15
Date: Mon, 30 Jun 2025 16:48:05 +0000
Message-ID: <421292.patch.2c42774545ad@nixpkgs.nixlore.dev>
In-Reply-To: <421292@nixpkgs.nixlore.dev>
References: <421292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421292/commits/2c42774545adf133007503217a9b6757714b344e
X-GitHub-Login: tsssni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pb/pbrt-v3/openexr-cmake-3.12.patch       | 26 ++++++
 pkgs/by-name/pb/pbrt-v3/package.nix           | 45 +++++++++
 pkgs/by-name/pb/pbrt-v4/glfw.patch            | 23 +++++
 pkgs/by-name/pb/pbrt-v4/package.nix           | 93 +++++++++++++++++++
 pkgs/by-name/pb/pbrt/openexr-cmake-3.12.patch | 26 ------
 pkgs/by-name/pb/pbrt/package.nix              | 42 ---------
 pkgs/top-level/all-packages.nix               |  2 +
 7 files changed, 189 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/pb/pbrt-v3/openexr-cmake-3.12.patch
 create mode 100644 pkgs/by-name/pb/pbrt-v3/package.nix
 create mode 100644 pkgs/by-name/pb/pbrt-v4/glfw.patch
 create mode 100644 pkgs/by-name/pb/pbrt-v4/package.nix
 delete mode 100644 pkgs/by-name/pb/pbrt/openexr-cmake-3.12.patch
 delete mode 100644 pkgs/by-name/pb/pbrt/package.nix

diff --git a/pkgs/by-name/pb/pbrt-v3/openexr-cmake-3.12.patch b/pkgs/by-name/pb/pbrt-v3/openexr-cmake-3.12.patch
new file mode 100644
index 000000000000..2993922a1ecf
--- /dev/null
+++ b/pkgs/by-name/pb/pbrt-v3/openexr-cmake-3.12.patch
@@ -0,0 +1,26 @@
+diff -ur a/src/ext/openexr/CMakeLists.txt b/src/ext/openexr/CMakeLists.txt
+--- a/src/ext/openexr/CMakeLists.txt	1970-01-01 09:00:01.000000000 +0900
++++ b/src/ext/openexr/CMakeLists.txt	2018-08-31 21:44:56.490714484 +0900
+@@ -26,22 +26,4 @@
+   ${CMAKE_CURRENT_BINARY_DIR}/IlmBase/config
+ )
+ 
+-add_custom_target(CopyIlmBaseLibs
+-  COMMAND ${CMAKE_COMMAND} -E copy_directory
+-  ${CMAKE_CURRENT_BINARY_DIR}/IlmBase/Half/$<CONFIGURATION>
+-  ${CMAKE_CURRENT_BINARY_DIR}/OpenEXR/IlmImf/$<CONFIGURATION>
+-  COMMAND ${CMAKE_COMMAND} -E copy_directory
+-  ${CMAKE_CURRENT_BINARY_DIR}/IlmBase/IlmThread/$<CONFIGURATION>
+-  ${CMAKE_CURRENT_BINARY_DIR}/OpenEXR/IlmImf/$<CONFIGURATION>
+-  COMMAND ${CMAKE_COMMAND} -E copy_directory
+-  ${CMAKE_CURRENT_BINARY_DIR}/IlmBase/Iex/$<CONFIGURATION>
+-  ${CMAKE_CURRENT_BINARY_DIR}/OpenEXR/IlmImf/$<CONFIGURATION>
+-  COMMAND ${CMAKE_COMMAND} -E copy_directory
+-  ${CMAKE_CURRENT_BINARY_DIR}/IlmBase/Imath/$<CONFIGURATION>
+-  ${CMAKE_CURRENT_BINARY_DIR}/OpenEXR/IlmImf/$<CONFIGURATION>
+-)
+-add_dependencies(CopyIlmBaseLibs Iex Imath IlmThread Half)
+-
+ add_subdirectory(OpenEXR OpenEXR)
+-add_dependencies(b44ExpLogTable CopyIlmBaseLibs)
+-add_dependencies(dwaLookups CopyIlmBaseLibs)
diff --git a/pkgs/by-name/pb/pbrt-v3/package.nix b/pkgs/by-name/pb/pbrt-v3/package.nix
new file mode 100644
index 000000000000..cc64c1b871f9
--- /dev/null
+++ b/pkgs/by-name/pb/pbrt-v3/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  flex,
+  bison,
+  cmake,
+  zlib,
+}:
+
+stdenv.mkDerivation {
+  version = "2023-09-03";
+  pname = "pbrt-v3";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    rev = "13d871faae88233b327d04cda24022b8bb0093ee";
+    owner = "mmp";
+    repo = "pbrt-v3";
+    hash = "sha256-xg99l1o4MychQiOYkfsvD9vO0ysfmgQyaNaf8oqoWzk=";
+    fetchSubmodules = true;
+  };
+
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
+  nativeBuildInputs = [
+    flex
+    bison
+    cmake
+  ];
+  buildInputs = [ zlib ];
+
+  meta = {
+    homepage = "https://pbrt.org/";
+    description = "Renderer described in the third edition of the book 'Physically Based Rendering: From Theory To Implementation'";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.juliendehos ];
+    priority = 10;
+  };
+}
diff --git a/pkgs/by-name/pb/pbrt-v4/glfw.patch b/pkgs/by-name/pb/pbrt-v4/glfw.patch
new file mode 100644
index 000000000000..a00d2daf57cb
--- /dev/null
+++ b/pkgs/by-name/pb/pbrt-v4/glfw.patch
@@ -0,0 +1,23 @@
+diff --git a/src/ext/CMakeLists.txt b/src/ext/CMakeLists.txt
+index b498ec2..fd4f60e 100644
+--- a/src/ext/CMakeLists.txt
++++ b/src/ext/CMakeLists.txt
+@@ -115,16 +115,9 @@ set (QOI_INCLUDE ${CMAKE_CURRENT_SOURCE_DIR}/qoi PARENT_SCOPE)
+ ###########################################################################
+ # glfw / glad
+ 
+-set (GLFW_INCLUDE ${CMAKE_CURRENT_SOURCE_DIR}/glfw/include PARENT_SCOPE)
++find_package (glfw3 REQUIRED)
+ set (GLAD_INCLUDE ${CMAKE_CURRENT_SOURCE_DIR}/glad/include PARENT_SCOPE)
+ 
+-set (GLFW_LIBRARY_TYPE STATIC CACHE STRING "" FORCE)
+-set (GLFW_BUILD_DOCS OFF CACHE BOOL "" FORCE)
+-set (GLFW_BUILD_TESTS OFF CACHE BOOL "" FORCE)
+-set (GLFW_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
+-
+-add_subdirectory (glfw)
+ add_subdirectory (glad)
+ 
+-set_property (TARGET glfw PROPERTY FOLDER "ext")
+ set_property (TARGET glad PROPERTY FOLDER "ext")
+\ No newline at end of file
diff --git a/pkgs/by-name/pb/pbrt-v4/package.nix b/pkgs/by-name/pb/pbrt-v4/package.nix
new file mode 100644
index 000000000000..13a2c6d73f89
--- /dev/null
+++ b/pkgs/by-name/pb/pbrt-v4/package.nix
@@ -0,0 +1,93 @@
+{
+  addDriverRunpath,
+  cmake,
+  config,
+  cudaPackages,
+  cudaSupport ? config.cudaSupport,
+  fetchFromGitHub,
+  git,
+  glfw,
+  lib,
+  openexr,
+  pkg-config,
+  stdenv,
+  unstableGitUpdater,
+  zlib,
+}:
+let
+  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  optix = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "optix-dev";
+    tag = "v7.7.0";
+    hash = "sha256-1sX4qgtIv/tO9+LQhTXES7Pmspk6yoiolCL/D9jvsTE=";
+  };
+in
+stdenv'.mkDerivation {
+  pname = "pbrt-v4";
+  version = "0-unstable-2026-11-15";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mmp";
+    repo = "pbrt-v4";
+    rev = "20e41fd83789f12550e2c31b2047898c9e20e46c";
+    fetchSubmodules = true;
+    hash = "sha256-kel0NvRQbuWGYIzhx+KBMIyC44r4pDEpLnN3LOGUhzs=";
+  };
+
+  patches = [
+    # use glfw in nixpkgs
+    ./glfw.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    git
+    pkg-config
+  ]
+  ++ lib.optionals cudaSupport [
+    addDriverRunpath
+    cudaPackages.cuda_nvcc
+  ];
+
+  buildInputs = [
+    glfw
+    openexr
+    zlib
+  ]
+  ++ lib.optionals cudaSupport (
+    with cudaPackages;
+    [
+      cccl
+      cuda_cudart
+    ]
+  );
+
+  cmakeFlags = lib.optionals cudaSupport [
+    (lib.cmakeFeature "PBRT_OPTIX_PATH" "${optix}")
+    (lib.cmakeFeature "PBRT_GPU_SHADER_MODEL" "${builtins.head cudaPackages.flags.realArches}")
+  ];
+
+  # link -lcuda against the stub, the real one is found via addDriverRunpath at runtime
+  env.NIX_LDFLAGS = lib.optionalString cudaSupport "-L${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs";
+
+  postFixup = lib.optionalString cudaSupport ''
+    addDriverRunpath $out/bin/pbrt
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Ray tracer described in the 4th edition of the 'Physically Based Rendering: From Theory to Implementation' book.";
+    homepage = "github.com/mmp/pbrt-v4";
+    mainProgram = "pbrt";
+    license = with lib.licenses; [ asl20 ] ++ lib.optional cudaSupport nvidiaCudaRedist;
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = [ lib.maintainers.tsssni ];
+  };
+}
diff --git a/pkgs/by-name/pb/pbrt/openexr-cmake-3.12.patch b/pkgs/by-name/pb/pbrt/openexr-cmake-3.12.patch
deleted file mode 100644
index 2993922a1ecf..000000000000
--- a/pkgs/by-name/pb/pbrt/openexr-cmake-3.12.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff -ur a/src/ext/openexr/CMakeLists.txt b/src/ext/openexr/CMakeLists.txt
---- a/src/ext/openexr/CMakeLists.txt	1970-01-01 09:00:01.000000000 +0900
-+++ b/src/ext/openexr/CMakeLists.txt	2018-08-31 21:44:56.490714484 +0900
-@@ -26,22 +26,4 @@
-   ${CMAKE_CURRENT_BINARY_DIR}/IlmBase/config
- )
- 
--add_custom_target(CopyIlmBaseLibs
--  COMMAND ${CMAKE_COMMAND} -E copy_directory
--  ${CMAKE_CURRENT_BINARY_DIR}/IlmBase/Half/$<CONFIGURATION>
--  ${CMAKE_CURRENT_BINARY_DIR}/OpenEXR/IlmImf/$<CONFIGURATION>
--  COMMAND ${CMAKE_COMMAND} -E copy_directory
--  ${CMAKE_CURRENT_BINARY_DIR}/IlmBase/IlmThread/$<CONFIGURATION>
--  ${CMAKE_CURRENT_BINARY_DIR}/OpenEXR/IlmImf/$<CONFIGURATION>
--  COMMAND ${CMAKE_COMMAND} -E copy_directory
--  ${CMAKE_CURRENT_BINARY_DIR}/IlmBase/Iex/$<CONFIGURATION>
--  ${CMAKE_CURRENT_BINARY_DIR}/OpenEXR/IlmImf/$<CONFIGURATION>
--  COMMAND ${CMAKE_COMMAND} -E copy_directory
--  ${CMAKE_CURRENT_BINARY_DIR}/IlmBase/Imath/$<CONFIGURATION>
--  ${CMAKE_CURRENT_BINARY_DIR}/OpenEXR/IlmImf/$<CONFIGURATION>
--)
--add_dependencies(CopyIlmBaseLibs Iex Imath IlmThread Half)
--
- add_subdirectory(OpenEXR OpenEXR)
--add_dependencies(b44ExpLogTable CopyIlmBaseLibs)
--add_dependencies(dwaLookups CopyIlmBaseLibs)
diff --git a/pkgs/by-name/pb/pbrt/package.nix b/pkgs/by-name/pb/pbrt/package.nix
deleted file mode 100644
index 5004e17e56b1..000000000000
--- a/pkgs/by-name/pb/pbrt/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  flex,
-  bison,
-  cmake,
-  zlib,
-}:
-
-stdenv.mkDerivation {
-  version = "2023-09-03";
-  pname = "pbrt-v3";
-
-  src = fetchFromGitHub {
-    rev = "13d871faae88233b327d04cda24022b8bb0093ee";
-    owner = "mmp";
-    repo = "pbrt-v3";
-    hash = "sha256-xg99l1o4MychQiOYkfsvD9vO0ysfmgQyaNaf8oqoWzk=";
-    fetchSubmodules = true;
-  };
-
-  cmakeFlags = [
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
-  ];
-
-  nativeBuildInputs = [
-    flex
-    bison
-    cmake
-  ];
-  buildInputs = [ zlib ];
-
-  meta = {
-    homepage = "https://pbrt.org/";
-    description = "Renderer described in the third edition of the book 'Physically Based Rendering: From Theory To Implementation'";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.bsd2;
-    maintainers = [ lib.maintainers.juliendehos ];
-    priority = 10;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 594e6b708486..16474d6e3f1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8215,6 +8215,8 @@ with pkgs;
 
   ninja_1_11 = callPackage ../by-name/ni/ninja/package.nix { ninjaRelease = "1.11"; };
 
+  pbrt = pbrt-v4;
+
   pcmanfm-qt = lxqt.pcmanfm-qt;
 
   pijuice = with python3Packages; toPythonApplication pijuice;
