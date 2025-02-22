From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/28] rocmPackages_6: cleanup old LLVM package names
Date: Sat, 22 Feb 2025 05:56:05 +0000
Message-ID: <384159.patch.66d8857134fa@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/66d8857134fa34f9cb4683326acbc826c65b7106
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 .../rocm-modules/6/clr/default.nix            |  1 +
 pkgs/development/rocm-modules/6/default.nix   | 45 +++++++++----------
 .../rocm-modules/6/hipify/default.nix         |  8 ++--
 .../rocm-modules/6/llvm/default.nix           | 36 +++------------
 4 files changed, 32 insertions(+), 58 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index 5a77e0694d80..d2ef96a442e6 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -266,6 +266,7 @@ stdenv.mkDerivation (finalAttrs: {
       ] (target: "gfx${target}");
 
       inherit hipClangPath;
+      mkHipClang = rocm-llvm.mkHipClang;
 
       updateScript = rocmUpdateScript {
         name = finalAttrs.pname;
diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
index 37b0ae4d6830..af52a6ad2dd1 100644
--- a/pkgs/development/rocm-modules/6/default.nix
+++ b/pkgs/development/rocm-modules/6/default.nix
@@ -44,7 +44,7 @@ let
             rocmUpdateScript;
         }
       );
-      inherit (self.llvm) rocm-llvm rocm-merged-llvm clang openmp;
+      inherit (self.llvm) rocm-llvm rocm-clang openmp;
 
       rocm-core = self.callPackage ./rocm-core { };
       amdsmi = pyPackages.callPackage ./amdsmi {
@@ -58,15 +58,15 @@ let
       };
 
       rocm-device-libs = self.callPackage ./rocm-device-libs {
-        inherit (llvm) rocm-llvm;
+        inherit (self) rocm-llvm;
       };
 
       rocm-runtime = self.callPackage ./rocm-runtime {
-        inherit (llvm) rocm-llvm;
+        inherit (self) rocm-llvm;
       };
 
       rocm-comgr = self.callPackage ./rocm-comgr {
-        inherit (llvm) rocm-llvm;
+        inherit (self) rocm-llvm;
       };
 
       rocminfo = self.callPackage ./rocminfo { };
@@ -82,32 +82,28 @@ let
 
       # Eventually will be in the LLVM repo
       hipcc = self.callPackage ./hipcc {
-        inherit (llvm) rocm-llvm;
+        inherit (self) rocm-llvm;
       };
 
       # Replaces hip, opencl-runtime, and rocclr
       clr = self.callPackage ./clr {
-        # stdenv = gcc13Stdenv;
-        inherit (llvm) rocm-llvm rocm-clang;
+        inherit (self) rocm-llvm rocm-clang;
       };
 
       aotriton = self.callPackage ./aotriton { };
 
       hipify = self.callPackage ./hipify {
-        inherit (llvm)
-          clang
-          rocm-merged-llvm
-          ;
+        inherit (self) rocm-llvm rocm-clang;
       };
 
       # hsakmt was merged into rocm-runtime
       hsakmt = self.rocm-runtime;
 
       rocprofiler = self.callPackage ./rocprofiler {
-        inherit (llvm) clang;
+        inherit (self) rocm-clang;
       };
       rocprofiler-register = self.callPackage ./rocprofiler-register {
-        inherit (llvm) clang;
+        inherit (self) rocm-clang;
       };
 
       # Needs GCC
@@ -158,7 +154,7 @@ let
       };
 
       rocblas = self.callPackage ./rocblas {
-        inherit (llvm) rocm-llvm;
+        inherit (self) rocm-llvm;
         buildTests = true;
         buildBenchmarks = true;
       };
@@ -185,8 +181,7 @@ let
 
       composable_kernel = self.callPackage ./composable_kernel { };
       ck4inductor = pyPackages.callPackage ./composable_kernel/ck4inductor.nix {
-        inherit (self) composable_kernel;
-        inherit (llvm) rocm-merged-llvm;
+        inherit (self) composable_kernel rocm-llvm;
       };
 
       half = self.callPackage ./half { };
@@ -369,9 +364,9 @@ let
         rocm-ml-libraries = symlinkJoin {
           name = "rocm-ml-libraries-meta";
           paths = [
-            llvm.clang
-            llvm.mlir
-            llvm.openmp
+            rocm-clang
+            rocm-llvm
+            openmp
             rocm-core
             miopen-hip
             rocm-hip-libraries
@@ -426,9 +421,9 @@ let
           name = "rocm-openmp-sdk-meta";
           paths = [
             rocm-core
-            llvm.clang
-            llvm.mlir
-            llvm.openmp # openmp-extras-devel (https://github.com/ROCm/aomp)
+            rocm-clang
+            rocm-llvm
+            openmp # openmp-extras-devel (https://github.com/ROCm/aomp)
             rocm-language-runtime
           ];
         };
@@ -458,9 +453,9 @@ let
             rocm-core
             hipify
             rocm-cmake
-            llvm.clang
-            llvm.mlir
-            llvm.openmp
+            rocm-clang
+            rocm-llvm
+            openmp
             rocm-runtime
             rocm-hip-runtime
           ];
diff --git a/pkgs/development/rocm-modules/6/hipify/default.nix b/pkgs/development/rocm-modules/6/hipify/default.nix
index edc05361a50e..ad657752aaed 100644
--- a/pkgs/development/rocm-modules/6/hipify/default.nix
+++ b/pkgs/development/rocm-modules/6/hipify/default.nix
@@ -4,9 +4,9 @@
   fetchFromGitHub,
   rocmUpdateScript,
   cmake,
-  clang,
+  rocm-clang,
   libxml2,
-  rocm-merged-llvm,
+  rocm-llvm,
   zlib,
   zstd,
   perl,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libxml2
-    rocm-merged-llvm
+    rocm-llvm
     zlib
     zstd
     perl
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace "\''${LLVM_TOOLS_BINARY_DIR}/clang" "${clang}/bin/clang"
+      --replace "\''${LLVM_TOOLS_BINARY_DIR}/clang" "${rocm-clang}/bin/clang"
     chmod +x bin/*
   '';
 
diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
index c69d68bdcada..ed0a6f1197aa 100644
--- a/pkgs/development/rocm-modules/6/llvm/default.nix
+++ b/pkgs/development/rocm-modules/6/llvm/default.nix
@@ -696,6 +696,7 @@ rec {
           isLLVM = true;
           isROCm = true;
           llvm-src = llvmSrc;
+          inherit mkHipClang;
         };
 
         meta = with lib; {
@@ -716,43 +717,20 @@ rec {
         };
       });
 
-  clang = wrapCCWith ({
+  mkHipClang = thisStdenv : (wrapCCWith ({
     name = "rocm-clang";
     cc = llvm;
-    # gccForLibs = gcc13.cc;
-    # libcxx = llvmPackages_18.libcxx;
-    # Note to future maintainers and bug chasers:
-    # If C compilation breaks, check if cc-wrapper is adding some flags to
-    # `libcxx-cxxflags` that would cause problems for the C compiler.
-    #
-    # The ideal way to do this is to modify `cc-wrapper.sh` to treat `-x hip`
-    # compilations as C++ compilations. However, this is not done for the
-    # following reasons:
-    # - Modifying `cc-wrapper.sh` cause a world rebuild.
-    # - We should probably use the common LLVM infrastructure once they figure
-    #   out how to properly override packages.
-    extraBuildCommands = ''
-      # # HIP will be invoked through C compiler (`clang`) even though it needs C++ headers
-      # cat $out/nix-support/libcxx-cxxflags | tee -a $out/nix-support/cc-cflags
-      # substituteInPlace $out/nix-support/libcxx-cxxflags \
-      #   --replace-fail "isystem" "idirafter"
+    gccForLibs = if thisStdenv.cc.isClang then null else thisStdenv.cc.cc;
+    # We can detect libstdc++ properly (after patching), at least if it's GCC
+    extraBuildCommands = lib.optionalString (!thisStdenv.cc.isClang) ''
       echo "" > $out/nix-support/libcxx-cxxflags
-
-      # echo "-resource-dir=${llvm}/lib/clang/18" | tee -a $out/nix-support/cc-cflags
-      # echo "-isystem ${llvm}/lib/clang/18/include/cuda_wrappers" | tee -a $out/nix-support/cc-cflags
     '';
-  });
+  }));
 
+  clang = mkHipClang stdenv;
   rocm-clang = clang;
 
   rocm-llvm = llvm;
-  rocm-merged-llvm = llvm;
-  # rocm-merged-llvm = symlinkJoin {
-  #   name = "rocm-merged-llvm";
-  #   paths = [
-  #     ()
-  #   ];
-  # };
 
   rocmClangStdenv = overrideCC stdenv clang;
 
