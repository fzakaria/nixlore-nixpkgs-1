From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clpeak: 1.1.0 -> 1.1.4, unbreak
Date: Tue, 08 Apr 2025 02:32:42 +0000
Message-ID: <396985.patch.a43b89e0efad@nixpkgs.nixlore.dev>
In-Reply-To: <396985@nixpkgs.nixlore.dev>
References: <396985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396985/commits/a43b89e0efada643b440e6209897998abaae5e6b
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clpeak/clpeak-clhpp2.diff | 72 -----------------------
 pkgs/by-name/cl/clpeak/package.nix        | 31 +++++-----
 2 files changed, 15 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/by-name/cl/clpeak/clpeak-clhpp2.diff

diff --git a/pkgs/by-name/cl/clpeak/clpeak-clhpp2.diff b/pkgs/by-name/cl/clpeak/clpeak-clhpp2.diff
deleted file mode 100644
index aed9112682b8..000000000000
--- a/pkgs/by-name/cl/clpeak/clpeak-clhpp2.diff
+++ /dev/null
@@ -1,72 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 86fec9e..b9d0341 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -22,7 +22,7 @@ elseif(WIN32 AND ${OpenCL_LIBRARIES} MATCHES "OpenCL.lib")
-   set(OpenCL_LIBRARIES ${OpenCL_LIBRARIES} cfgmgr32.lib)
- endif()
- 
--FIND_PATH(HPP_FOUND CL/cl.hpp PATHS ${OpenCL_INCLUDE_DIRS})
-+FIND_PATH(HPP_FOUND CL/cl2.hpp PATHS ${OpenCL_INCLUDE_DIRS})
- if(NOT HPP_FOUND)
-   list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
-   include(BuildCLHpp)
-diff --git a/include/clpeak.h b/include/clpeak.h
-index c090d31..0d9d5e2 100644
---- a/include/clpeak.h
-+++ b/include/clpeak.h
-@@ -1,14 +1,10 @@
- #ifndef CLPEAK_HPP
- #define CLPEAK_HPP
- 
--#define __CL_ENABLE_EXCEPTIONS
--
--#include <CL/cl.hpp>
--
- #include <iostream>
- #include <stdio.h>
- #include <iomanip>
--#include <string.h>
-+#include <string>
- #include <sstream>
- #include <common.h>
- #include <logger.h>
-diff --git a/include/common.h b/include/common.h
-index 91318cb..6aaca04 100644
---- a/include/common.h
-+++ b/include/common.h
-@@ -1,7 +1,11 @@
- #ifndef COMMON_H
- #define COMMON_H
- 
--#include <CL/cl.hpp>
-+#define CL_HPP_ENABLE_EXCEPTIONS
-+#define CL_HPP_MINIMUM_OPENCL_VERSION 120
-+#define CL_HPP_TARGET_OPENCL_VERSION 120
-+#include <CL/cl2.hpp>
-+
- #if defined(__APPLE__) || defined(__MACOSX) || defined(__FreeBSD__)
- #include <sys/types.h>
- #endif
-diff --git a/src/clpeak.cpp b/src/clpeak.cpp
-index 8708463..4a47842 100644
---- a/src/clpeak.cpp
-+++ b/src/clpeak.cpp
-@@ -3,7 +3,7 @@
- 
- #define MSTRINGIFY(...) #__VA_ARGS__
- 
--static const char *stringifiedKernels =
-+static const std::string stringifiedKernels =
- #include "global_bandwidth_kernels.cl"
- #include "compute_sp_kernels.cl"
- #include "compute_hp_kernels.cl"
-@@ -65,7 +65,7 @@ int clPeak::runAll()
- 
-       cl::Context ctx(CL_DEVICE_TYPE_ALL, cps);
-       vector<cl::Device> devices = ctx.getInfo<CL_CONTEXT_DEVICES>();
--      cl::Program::Sources source(1, make_pair(stringifiedKernels, (strlen(stringifiedKernels) + 1)));
-+      cl::Program::Sources source(1, stringifiedKernels);
-       cl::Program prog = cl::Program(ctx, source);
- 
-       for (size_t d = 0; d < devices.size(); d++)
diff --git a/pkgs/by-name/cl/clpeak/package.nix b/pkgs/by-name/cl/clpeak/package.nix
index a9a0a5c4ee6b..8e7f97468d72 100644
--- a/pkgs/by-name/cl/clpeak/package.nix
+++ b/pkgs/by-name/cl/clpeak/package.nix
@@ -5,28 +5,21 @@
   cmake,
   ocl-icd,
   opencl-clhpp,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "clpeak";
-  version = "1.1.0";
+  version = "1.1.4";
 
   src = fetchFromGitHub {
     owner = "krrishnarraj";
     repo = "clpeak";
-    tag = version;
+    tag = finalAttrs.version;
     fetchSubmodules = true;
-    sha256 = "1wkjpvn4r89c3y06rv7gfpwpqw6ljmqwz0w0mljl9y5hn1r4pkx2";
+    sha256 = "sha256-unQLZ5EExL9lU2XuYLJjASeFzDA74+TnU0CQTWyNYiQ=";
   };
 
-  patches = [
-    # The cl.hpp header was removed from opencl-clhpp. This patch
-    # updates clpeak to use the new cp2.hpp header. The patch comes
-    # from the following PR and was updated to apply against more
-    # recent versions: https://github.com/krrishnarraj/clpeak/pull/46
-    ./clpeak-clhpp2.diff
-  ];
-
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
@@ -34,11 +27,17 @@ stdenv.mkDerivation rec {
     opencl-clhpp
   ];
 
-  meta = with lib; {
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Tool which profiles OpenCL devices to find their peak capacities";
     homepage = "https://github.com/krrishnarraj/clpeak/";
-    license = licenses.unlicense;
-    maintainers = [ ];
+    changelog = "https://github.com/krrishnarraj/clpeak/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.haylin ];
     mainProgram = "clpeak";
   };
-}
+})
