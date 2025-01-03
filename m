From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Initial refactor with working rocsparse
Date: Fri, 03 Jan 2025 00:29:31 +0000
Message-ID: <370435.patch.29d328d73d96@nixpkgs.nixlore.dev>
In-Reply-To: <370435@nixpkgs.nixlore.dev>
References: <370435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370435/commits/29d328d73d9635fdd04d4b3cde249dee860e1db2
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 .../rocm-modules/6/clr/default.nix            |  12 +-
 pkgs/development/rocm-modules/6/default.nix   |  87 ++--
 .../rocm-modules/6/hip-common/default.nix     |   2 +-
 .../rocm-modules/6/hipcc/default.nix          |   6 +-
 .../rocm-modules/6/llvm/default.nix           | 392 ++++++++++++------
 .../rocm-modules/6/rocm-cmake/default.nix     |   2 +-
 .../rocm-modules/6/rocm-comgr/default.nix     |   8 +-
 .../6/rocm-device-libs/default.nix            |  16 +-
 .../rocm-modules/6/rocm-runtime/default.nix   |   8 +-
 .../rocm-modules/6/rocm-thunk/default.nix     |   2 +-
 .../rocm-modules/6/rocminfo/default.nix       |   8 +-
 .../rocm-modules/6/rocprim/default.nix        |   2 +-
 .../rocm-modules/6/rocsparse/default.nix      |   4 +-
 13 files changed, 350 insertions(+), 199 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index a3dc49695c50..70a79251c2a9 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -9,6 +9,7 @@
   makeWrapper,
   cmake,
   perl,
+  llvm,
   clang,
   hip-common,
   hipcc,
@@ -72,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    llvm
     numactl
     libGL
     libxml2
@@ -85,6 +87,8 @@ stdenv.mkDerivation (finalAttrs: {
     rocminfo
   ];
 
+  hardeningDisable = [ "all" ];
+
   cmakeFlags = [
     "-DCMAKE_POLICY_DEFAULT_CMP0072=NEW" # Prefer newer OpenGL libraries
     "-DCLR_BUILD_HIP=ON"
@@ -190,6 +194,8 @@ stdenv.mkDerivation (finalAttrs: {
       "1102"
     ] (target: "gfx${target}");
 
+    rocmClang = clang;
+
     updateScript = rocmUpdateScript {
       name = finalAttrs.pname;
       owner = finalAttrs.src.owner;
@@ -215,8 +221,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ lovesegfault ] ++ teams.rocm.members;
     platforms = platforms.linux;
-    broken =
-      versions.minor finalAttrs.version != versions.minor stdenv.cc.version
-      || versionAtLeast finalAttrs.version "7.0.0";
+    # broken =
+    #   versions.minor finalAttrs.version != versions.minor stdenv.cc.version
+    #   || versionAtLeast finalAttrs.version "7.0.0";
   };
 })
diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
index 6cd85b0a575a..888b302b6d99 100644
--- a/pkgs/development/rocm-modules/6/default.nix
+++ b/pkgs/development/rocm-modules/6/default.nix
@@ -22,86 +22,85 @@ in rec {
 
   rocm-core = callPackage ./rocm-core {
     inherit rocmUpdateScript;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocm-cmake = callPackage ./rocm-cmake {
     inherit rocmUpdateScript;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocm-thunk = callPackage ./rocm-thunk {
     inherit rocmUpdateScript;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocm-smi = python3Packages.callPackage ./rocm-smi {
     inherit rocmUpdateScript;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   # Eventually will be in the LLVM repo
   rocm-device-libs = callPackage ./rocm-device-libs {
     inherit rocmUpdateScript rocm-cmake;
-    stdenv = llvm.rocmClangStdenv;
+    inherit (llvm) llvm clang;
   };
 
   rocm-runtime = callPackage ./rocm-runtime {
     inherit rocmUpdateScript rocm-device-libs rocm-thunk;
-    stdenv = llvm.rocmClangStdenv;
+    inherit (llvm) llvm;
   };
 
   # Eventually will be in the LLVM repo
   rocm-comgr = callPackage ./rocm-comgr {
     inherit rocmUpdateScript rocm-cmake rocm-device-libs;
-    stdenv = llvm.rocmClangStdenv;
+    inherit (llvm) llvm;
   };
 
   rocminfo = callPackage ./rocminfo {
     inherit rocmUpdateScript rocm-cmake rocm-runtime;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   clang-ocl = callPackage ./clang-ocl {
     inherit rocmUpdateScript rocm-cmake rocm-device-libs;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   # Unfree
   hsa-amd-aqlprofile-bin = callPackage ./hsa-amd-aqlprofile-bin {
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   # Broken, too many errors
   rdc = callPackage ./rdc {
     inherit rocmUpdateScript rocm-smi rocm-runtime stdenv;
-    # stdenv = llvm.rocmClangStdenv;
+    #
   };
 
   rocm-docs-core = python3Packages.callPackage ./rocm-docs-core { inherit stdenv; };
 
   hip-common = callPackage ./hip-common {
     inherit rocmUpdateScript;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   # Eventually will be in the LLVM repo
   hipcc = callPackage ./hipcc {
     inherit rocmUpdateScript;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   # Replaces hip, opencl-runtime, and rocclr
   clr = callPackage ./clr {
     inherit rocmUpdateScript hip-common hipcc rocm-device-libs rocm-comgr rocm-runtime roctracer rocminfo rocm-smi;
-    inherit (llvm) clang;
-    stdenv = llvm.rocmClangStdenv;
+    inherit (llvm) llvm clang;
   };
 
   hipify = callPackage ./hipify {
     inherit rocmUpdateScript;
     inherit (llvm) clang;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   # Needs GCC
@@ -117,108 +116,108 @@ in rec {
 
   rocgdb = callPackage ./rocgdb {
     inherit rocmUpdateScript rocdbgapi;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocdbgapi = callPackage ./rocdbgapi {
     inherit rocmUpdateScript rocm-cmake rocm-comgr rocm-runtime;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocr-debug-agent = callPackage ./rocr-debug-agent {
     inherit rocmUpdateScript clr rocdbgapi;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocprim = callPackage ./rocprim {
     inherit rocmUpdateScript rocm-cmake clr;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocsparse = callPackage ./rocsparse {
     inherit rocmUpdateScript rocm-cmake rocprim clr;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocthrust = callPackage ./rocthrust {
     inherit rocmUpdateScript rocm-cmake rocprim clr;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocrand = callPackage ./rocrand {
     inherit rocmUpdateScript rocm-cmake clr;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   hiprand = callPackage ./hiprand {
     inherit rocmUpdateScript rocm-cmake clr rocrand;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocfft = callPackage ./rocfft {
     inherit rocmUpdateScript rocm-cmake rocrand rocfft clr;
     inherit (llvm) openmp;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rccl = callPackage ./rccl {
     inherit rocmUpdateScript rocm-cmake rocm-smi clr hipify;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   hipcub = callPackage ./hipcub {
     inherit rocmUpdateScript rocm-cmake rocprim clr;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   hipsparse = callPackage ./hipsparse {
     inherit rocmUpdateScript rocm-cmake rocsparse clr;
     inherit (llvm) openmp;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   hipfort = callPackage ./hipfort {
     inherit rocmUpdateScript rocm-cmake;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   hipfft = callPackage ./hipfft {
     inherit rocmUpdateScript rocm-cmake rocfft clr;
     inherit (llvm) openmp;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   tensile = python3Packages.callPackage ./tensile {
     inherit rocmUpdateScript rocminfo;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocblas = callPackage ./rocblas {
     inherit rocmUpdateScript rocm-cmake clr tensile;
     inherit (llvm) openmp;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocsolver = callPackage ./rocsolver {
     inherit rocmUpdateScript rocm-cmake rocblas rocsparse clr;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocwmma = callPackage ./rocwmma {
     inherit rocmUpdateScript rocm-cmake rocm-smi rocblas clr;
     inherit (llvm) openmp;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocalution = callPackage ./rocalution {
     inherit rocmUpdateScript rocm-cmake rocprim rocsparse rocrand rocblas clr;
     inherit (llvm) openmp;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocmlir = callPackage ./rocmlir {
     inherit rocmUpdateScript rocm-cmake rocminfo clr;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rocmlir-rock = rocmlir.override {
@@ -227,12 +226,12 @@ in rec {
 
   hipsolver = callPackage ./hipsolver {
     inherit rocmUpdateScript rocm-cmake rocblas rocsolver clr;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   hipblas = callPackage ./hipblas {
     inherit rocmUpdateScript rocm-cmake rocblas rocsolver clr;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   # hipBlasLt - Very broken with Tensile at the moment, only supports GFX9
@@ -242,19 +241,19 @@ in rec {
     composable_kernel_build = callPackage ./composable_kernel {
       inherit rocmUpdateScript rocm-cmake clr;
       inherit (llvm) openmp clang-tools-extra;
-      stdenv = llvm.rocmClangStdenv;
+
     };
   };
 
   half = callPackage ./half {
     inherit rocmUpdateScript rocm-cmake;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   miopen = callPackage ./miopen {
     inherit rocmUpdateScript rocm-cmake rocblas clang-ocl composable_kernel rocm-comgr clr rocm-docs-core half roctracer;
     inherit (llvm) clang-tools-extra;
-    stdenv = llvm.rocmClangStdenv;
+
     rocmlir = rocmlir-rock;
     boost = boost179.override { enableStatic = true; };
   };
@@ -264,14 +263,14 @@ in rec {
   migraphx = callPackage ./migraphx {
     inherit rocmUpdateScript rocm-cmake rocblas composable_kernel miopen clr half rocm-device-libs;
     inherit (llvm) openmp clang-tools-extra;
-    stdenv = llvm.rocmClangStdenv;
+
     rocmlir = rocmlir-rock;
   };
 
   rpp = callPackage ./rpp {
     inherit rocmUpdateScript rocm-cmake rocm-docs-core clr half;
     inherit (llvm) openmp;
-    stdenv = llvm.rocmClangStdenv;
+
   };
 
   rpp-hip = rpp.override {
@@ -294,7 +293,7 @@ in rec {
     inherit (llvm) clang openmp;
     opencv = opencv.override { enablePython = true; };
     ffmpeg = ffmpeg_4;
-    stdenv = llvm.rocmClangStdenv;
+
 
     # Unfortunately, rocAL needs a custom libjpeg-turbo until further notice
     # See: https://github.com/ROCm/MIVisionX/issues/1051
diff --git a/pkgs/development/rocm-modules/6/hip-common/default.nix b/pkgs/development/rocm-modules/6/hip-common/default.nix
index 8b0a4fc5add2..0d926f8d8d55 100644
--- a/pkgs/development/rocm-modules/6/hip-common/default.nix
+++ b/pkgs/development/rocm-modules/6/hip-common/default.nix
@@ -39,6 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ lovesegfault ] ++ teams.rocm.members;
     platforms = platforms.linux;
-    broken = versions.minor finalAttrs.version != versions.minor stdenv.cc.version || versionAtLeast finalAttrs.version "7.0.0";
+    # broken = versions.minor finalAttrs.version != versions.minor stdenv.cc.version || versionAtLeast finalAttrs.version "7.0.0";
   };
 })
diff --git a/pkgs/development/rocm-modules/6/hipcc/default.nix b/pkgs/development/rocm-modules/6/hipcc/default.nix
index 5f2ac080cb50..c97d7b723068 100644
--- a/pkgs/development/rocm-modules/6/hipcc/default.nix
+++ b/pkgs/development/rocm-modules/6/hipcc/default.nix
@@ -42,8 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ lovesegfault ] ++ teams.rocm.members;
     platforms = platforms.linux;
-    broken =
-      versions.minor finalAttrs.version != versions.minor stdenv.cc.version
-      || versionAtLeast finalAttrs.version "7.0.0";
+    # broken =
+    #   versions.minor finalAttrs.version != versions.minor stdenv.cc.version
+    #   || versionAtLeast finalAttrs.version "7.0.0";
   };
 })
diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
index f68d29e37a19..70e9aa52d2cb 100644
--- a/pkgs/development/rocm-modules/6/llvm/default.nix
+++ b/pkgs/development/rocm-modules/6/llvm/default.nix
@@ -1,142 +1,278 @@
 {
   # stdenv FIXME: Try changing back to this with a new ROCm release https://github.com/NixOS/nixpkgs/issues/271943
-  gcc12Stdenv,
+  stdenv,
+  lib,
+  gcc13Stdenv,
   callPackage,
+  fetchFromGitHub,
   rocmUpdateScript,
   wrapBintoolsWith,
   overrideCC,
+  wrapCCWith,
+  wrapCC,
+  fetchpatch,
+
+  pkg-config,
+  cmake,
+  ninja,
+  git,
+  makeBinaryWrapper,
+  python3Packages,
+  doxygen,
+  sphinx,
+  lit,
+  libxml2,
+  libxcrypt,
+  libffi,
+  mpfr,
+  libedit,
+  ncurses,
+  zlib,
+  zstd,
+
   rocm-device-libs,
   rocm-runtime,
   rocm-thunk,
   clr,
+  buildTests ? false,
+  buildMan ? false,
+  buildDocs ? false,
+
+  ccache,
 }:
 
-let
-  ## Stage 1 ##
-  # Projects
-  llvm = callPackage ./stage-1/llvm.nix {
-    inherit rocmUpdateScript;
-    stdenv = gcc12Stdenv;
-  };
-  clang-unwrapped = callPackage ./stage-1/clang-unwrapped.nix {
-    inherit rocmUpdateScript llvm;
-    stdenv = gcc12Stdenv;
-  };
-  lld = callPackage ./stage-1/lld.nix {
-    inherit rocmUpdateScript llvm;
-    stdenv = gcc12Stdenv;
-  };
-
-  # Runtimes
-  runtimes = callPackage ./stage-1/runtimes.nix {
-    inherit rocmUpdateScript llvm;
-    stdenv = gcc12Stdenv;
-  };
-
-  ## Stage 2 ##
-  # Helpers
-  bintools-unwrapped = callPackage ./stage-2/bintools-unwrapped.nix { inherit llvm lld; };
-  bintools = wrapBintoolsWith { bintools = bintools-unwrapped; };
-  rStdenv = callPackage ./stage-2/rstdenv.nix {
-    inherit
-      llvm
-      clang-unwrapped
-      lld
-      runtimes
-      bintools
-      ;
-    stdenv = gcc12Stdenv;
-  };
-in
 rec {
-  inherit
-    llvm
-    clang-unwrapped
-    lld
-    bintools
-    ;
-
-  # Runtimes
-  libc = callPackage ./stage-2/libc.nix {
-    inherit rocmUpdateScript;
-    stdenv = rStdenv;
-  };
-  libunwind = callPackage ./stage-2/libunwind.nix {
-    inherit rocmUpdateScript;
-    stdenv = rStdenv;
-  };
-  libcxxabi = callPackage ./stage-2/libcxxabi.nix {
-    inherit rocmUpdateScript;
-    stdenv = rStdenv;
-  };
-  libcxx = callPackage ./stage-2/libcxx.nix {
-    inherit rocmUpdateScript;
-    stdenv = rStdenv;
-  };
-  compiler-rt = callPackage ./stage-2/compiler-rt.nix {
-    inherit rocmUpdateScript llvm;
-    stdenv = rStdenv;
-  };
-
-  ## Stage 3 ##
-  # Helpers
-  clang = callPackage ./stage-3/clang.nix {
-    inherit
-      llvm
-      lld
-      clang-unwrapped
-      bintools
-      libc
-      libunwind
-      libcxxabi
-      libcxx
-      compiler-rt
-      ;
-    stdenv = gcc12Stdenv;
-  };
-  rocmClangStdenv = overrideCC gcc12Stdenv clang;
-
-  # Projects
-  clang-tools-extra = callPackage ./stage-3/clang-tools-extra.nix {
-    inherit rocmUpdateScript llvm clang-unwrapped;
-    stdenv = rocmClangStdenv;
-  };
-  libclc = callPackage ./stage-3/libclc.nix {
-    inherit rocmUpdateScript llvm clang;
-    stdenv = rocmClangStdenv;
-  };
-  lldb = callPackage ./stage-3/lldb.nix {
-    inherit rocmUpdateScript clang;
-    stdenv = rocmClangStdenv;
-  };
-  mlir = callPackage ./stage-3/mlir.nix {
-    inherit rocmUpdateScript clr;
-    stdenv = rocmClangStdenv;
-  };
-  polly = callPackage ./stage-3/polly.nix {
-    inherit rocmUpdateScript;
-    stdenv = rocmClangStdenv;
-  };
-  flang = callPackage ./stage-3/flang.nix {
-    inherit rocmUpdateScript clang-unwrapped mlir;
-    stdenv = rocmClangStdenv;
-  };
-  openmp = callPackage ./stage-3/openmp.nix {
-    inherit
-      rocmUpdateScript
-      llvm
-      clang-unwrapped
-      clang
-      rocm-device-libs
-      rocm-runtime
-      rocm-thunk
-      ;
-    stdenv = rocmClangStdenv;
-  };
-
-  # Runtimes
-  pstl = callPackage ./stage-3/pstl.nix {
-    inherit rocmUpdateScript;
-    stdenv = rocmClangStdenv;
-  };
+  llvm =
+    let
+      targetProjects = [ "llvm" "clang" "lld" "clang-tools-extra" "compiler-rt" ];
+      # targetRuntimes = [ "libc" "libunwind" "libcxxabi" "libcxx" "compiler-rt" ];
+      targetRuntimes = [ ];
+      llvmTargetsToBuild = [ "X86" "AMDGPU" ];
+      # stdenv = gcc13Stdenv;
+    in
+      stdenv.mkDerivation (finalAttrs: {
+        pname = "rocm-llvm";
+        version = "6.0.2";
+
+        outputs =
+          [
+            "out"
+          ]
+          ++ lib.optionals buildDocs [
+            "doc"
+          ]
+          ++ lib.optionals buildMan [
+            "man"
+            "info" # Avoid `attribute 'info' missing` when using with wrapCC
+          ];
+
+        patches = [
+          # ./clang-bodge-ignore-systemwide-incls.diff
+          # ./clang-at-least-16-LLVMgold-path.patch
+          # ./clang-log-jobs.diff
+          # For LLVM 17 only!
+          (fetchpatch {
+            name = "fix-fzero-call-used-regs.patch";
+            url = "https://github.com/llvm/llvm-project/commit/f800c1f3b207e7bcdc8b4c7192928d9a078242a0.patch";
+            # stripLen = 1;
+            hash = "sha256-xwuHEKzAO88pcFN2/PzKGwz7gD1dAcfq2WShZ7TwDVo=";
+          })
+        ];
+
+        src = fetchFromGitHub {
+          owner = "ROCm";
+          repo = "llvm-project";
+          rev = "rocm-${finalAttrs.version}";
+          hash = "sha256-uGxalrwMNCOSqSFVrYUBi3ijkMEFFTrzFImmvZKQf6I=";
+        };
+
+        nativeBuildInputs =
+          [
+            pkg-config
+            cmake
+            ninja
+            git
+            makeBinaryWrapper
+            (python3Packages.python.withPackages (p: [ p.setuptools ]))
+
+            ccache
+          ]
+          ++ lib.optionals (buildDocs || buildMan) [
+            doxygen
+            sphinx
+            python3Packages.recommonmark
+          ]
+          ++ lib.optionals (buildTests) [
+            lit
+          ];
+
+        buildInputs = [
+          libxml2
+          libxcrypt
+          libffi
+          mpfr
+        ];
+
+        propagatedBuildInputs = [
+          libedit
+          ncurses
+          zlib
+          zstd
+        ];
+
+        env = {
+          CMAKE_C_COMPILER_LAUNCHER = "${ccache}/bin/ccache";
+          CMAKE_CXX_COMPILER_LAUNCHER = "${ccache}/bin/ccache";
+          CCACHE_DIR = "/nix/var/cache/ccache";
+          CCACHE_COMPRESS = "1";
+          # CCACHE_NOCOMPRESS = "true";
+          CCACHE_UMASK = "007";
+        };
+
+        cmakeFlags =
+          [
+            "-DLLVM_TARGETS_TO_BUILD=${builtins.concatStringsSep ";" llvmTargetsToBuild}"
+            "-DLLVM_ENABLE_PROJECTS=${lib.concatStringsSep ";" targetProjects}"
+            "-DLLVM_ENABLE_RUNTIMES=${lib.concatStringsSep ";" targetRuntimes}"
+            # (lib.cmakeBool "COMPILER_RT_STANDALONE_BUILD" true)
+            # (lib.cmakeBool "LIBC_ENABLE_USE_BY_CLANG" false)
+            (lib.cmakeFeature "LLVM_BINUTILS_INCDIR" "${stdenv.cc.bintools.bintools.plugin-api-header}/include")
+            # (lib.cmakeBool "LLVM_BUILD_EXTERNAL_COMPILER_RT" false)
+            (lib.cmakeBool "LLVM_INCLUDE_TESTS" buildTests)
+            (lib.cmakeBool "LLVM_BUILD_TESTS" buildTests)
+            # (lib.cmakeBool "LLVM_LIBC_FULL_BUILD" true)
+            # (lib.cmakeFeature "DEFAULT_SYSROOT" "${stdenv.cc.libc}")
+            # (lib.cmakeFeature "GCC_INSTALL_PREFIX" "${bootstrapSysroot}")
+            # (lib.cmakeFeature "DEFAULT_SYSROOT" "${placeholder "out"}")
+            # (lib.cmakeBool "COMPILER_RT_BUILD_XRAY" false)
+            # (lib.cmakeFeature "DEFAULT_SYSROOT" "${stdenv.cc.targetPrefix}")
+            # (lib.cmakeFeature "CLANG_CONFIG_FILE_SYSTEM_DIR" "${placeholder "out"}/share/llvm-rocm6/config")
+          ]
+          ++ [
+            "-DLLVM_INSTALL_UTILS=ON"
+            "-DLLVM_INSTALL_GTEST=OFF"
+          ]
+          ++ lib.optionals (buildDocs || buildMan) [
+            "-DLLVM_INCLUDE_DOCS=ON"
+            "-DLLVM_BUILD_DOCS=ON"
+            # "-DLLVM_ENABLE_DOXYGEN=ON" Way too slow, only uses one core
+            "-DLLVM_ENABLE_SPHINX=ON"
+            "-DSPHINX_OUTPUT_HTML=ON"
+            "-DSPHINX_OUTPUT_MAN=ON"
+            "-DSPHINX_WARNINGS_AS_ERRORS=OFF"
+          ]
+          ++ lib.optionals buildTests [
+            "-DLLVM_EXTERNAL_LIT=${lit}/bin/.lit-wrapped"
+          ];
+
+        postPatch =
+          ''
+            cd llvm
+            patchShebangs lib/OffloadArch/make_generated_offload_arch_h.sh
+          '';
+
+        doCheck = buildTests;
+
+        # postInstall =
+        # let
+        #   gcc = stdenv.cc.cc;
+        #   libc = stdenv.cc.libc;
+        #   libc_dev = lib.getDev libc;
+        #   libc_lib = lib.getLib libc;
+        #   hostPlatform = stdenv.hostPlatform;
+        #   targetPlatform = stdenv.targetPlatform;
+        # in
+        # ''
+        #   # This is the config for the final compiler
+        #   mkdir -p $out/share/llvm-rocm6/config
+        #   gcc_ver=$(basename ${gcc}/lib/gcc/${targetPlatform.config}/*)
+        #   pushd $out/share/llvm-rocm6/config
+        #     # General
+        #     echo "--gcc-toolchain=${gcc}" | tee clang.cfg
+        #
+        #     # libc
+        #     echo "-B${libc_lib}/lib" | tee -a clang.cfg
+        #     echo "-B${gcc}/lib/gcc/${targetPlatform.config}/$gcc_ver" | tee -a clang.cfg
+        #     echo "-idirafter ${libc_dev}/include" | tee -a clang.cfg
+        #     echo "-L${gcc}/lib" | tee -a clang.cfg
+        #     echo "-L${gcc.libgcc}/lib" | tee -a clang.cfg
+        #
+        #     # libc++
+        #     for dir in ${gcc}/include/c++/*; do
+        #       echo "-isystem $dir" | tee -a clang.cfg
+        #     done
+        #     for dir in ${gcc}/include/c++/*/${hostPlatform.config}*; do
+        #       echo "-isystem $dir" | tee -a clang.cfg
+        #     done
+        #     # echo "-isystem $out/include/c++/v1" | tee -a clang.cfg
+        #     echo \
+        #       "${lib.optionalString profilableStdenv "-gz -gz -fno-omit-frame-pointer -momit-leaf-frame-pointer"}" \
+        #       | tee -a clang.cfg
+        #     # echo "" | tee clang.cfg
+        #
+        #     cp clang.cfg clang++.cfg
+        #     echo "--stdlib=libstdc++" | tee -a clang++.cfg
+        #
+        #     cp clang.cfg clang-cpp.cfg
+        #     cp clang.cfg clang-cl.cfg
+        #     cp clang.cfg flang.cfg
+        #     cp clang.cfg clang-dxc.cfg
+        #   popd
+        #
+        #   $out/bin/clang --version
+        #   $out/bin/clang -print-resource-dir
+        #
+        #   echo '#include <iostream>' >> test.cpp
+        #   echo '#include <cmath>' >> test.cpp
+        #   echo 'int main() { std::cout << "Hello World!" << std::max(2, 3); }' >> test.cpp
+        #   echo "Compiling as C++"
+        #   $out/bin/clang++ -v -std=c++17 -o test test.cpp
+        # ''
+        # + lib.optionalString buildMan ''
+        #   mkdir -p $info
+        # '';
+
+        passthru = {
+          updateScript = rocmUpdateScript {
+            name = finalAttrs.pname;
+            owner = finalAttrs.src.owner;
+            repo = finalAttrs.src.repo;
+          };
+          isClang = true;
+          isLLVM = true;
+        };
+
+        meta = with lib; {
+          description = "ROCm fork of the LLVM compiler infrastructure";
+          homepage = "https://github.com/ROCm/llvm-project";
+          license = with licenses; [ ncsa ];
+          maintainers =
+            with maintainers;
+            [
+              acowley
+              lovesegfault
+            ]
+            ++ teams.rocm.members;
+          platforms = platforms.linux;
+          broken = versionAtLeast finalAttrs.version "7.0.0";
+        };
+      });
+
+  clang = wrapCCWith ({
+    name = "rocm-clang";
+    cc = llvm;
+    # If C compilation breaks, check if cc-wrapper is adding some flags to
+    # `libcxx-cxxflags` that would cause problems for the C compiler.
+    extraBuildCommands = ''
+      # HIP will be invoked through C compiler (`clang`) even though it needs C++ headers
+      cat $out/nix-support/libcxx-cxxflags | tee -a $out/nix-support/cc-cflags
+
+      # Hardening is basically broken on HIP
+      echo "" | tee $out/nix-support/add-hardening.sh
+    '';
+  });
+
+  openmp = llvm;
+
+  clang-tools-extra = llvm;
 }
diff --git a/pkgs/development/rocm-modules/6/rocm-cmake/default.nix b/pkgs/development/rocm-modules/6/rocm-cmake/default.nix
index cd3fd9c035da..063866852176 100644
--- a/pkgs/development/rocm-modules/6/rocm-cmake/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-cmake/default.nix
@@ -30,6 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.mit;
     maintainers = teams.rocm.members;
     platforms = platforms.unix;
-    broken = versions.minor finalAttrs.version != versions.minor stdenv.cc.version || versionAtLeast finalAttrs.version "7.0.0";
+    # broken = versions.minor finalAttrs.version != versions.minor stdenv.cc.version || versionAtLeast finalAttrs.version "7.0.0";
   };
 })
diff --git a/pkgs/development/rocm-modules/6/rocm-comgr/default.nix b/pkgs/development/rocm-modules/6/rocm-comgr/default.nix
index fb85e6dd2a1b..9a59a91a0e3d 100644
--- a/pkgs/development/rocm-modules/6/rocm-comgr/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-comgr/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   rocmUpdateScript,
   cmake,
+  llvm,
   rocm-cmake,
   rocm-device-libs,
   libxml2,
@@ -37,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    llvm
     rocm-device-libs
     libxml2
   ];
@@ -55,8 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.ncsa;
     maintainers = with maintainers; [ lovesegfault ] ++ teams.rocm.members;
     platforms = platforms.linux;
-    broken =
-      versions.minor finalAttrs.version != versions.minor stdenv.cc.version
-      || versionAtLeast finalAttrs.version "7.0.0";
+    # broken =
+    #   versions.minor finalAttrs.version != versions.minor stdenv.cc.version
+    #   || versionAtLeast finalAttrs.version "7.0.0";
   };
 })
diff --git a/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix b/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix
index a16eee74c3f1..6f15635740a1 100644
--- a/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix
@@ -6,6 +6,8 @@
   cmake,
   rocm-cmake,
   libxml2,
+  llvm,
+  clang,
 }:
 
 let
@@ -35,8 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
     rocm-cmake
   ];
 
-  buildInputs = [ libxml2 ];
-  cmakeFlags = [ "-DLLVM_TARGETS_TO_BUILD=AMDGPU;${llvmNativeTarget}" ];
+  buildInputs = [ libxml2 llvm ];
+  cmakeFlags = [
+    "-DLLVM_TARGETS_TO_BUILD=AMDGPU;${llvmNativeTarget}"
+    (lib.cmakeFeature "CMAKE_C_COMPILER" "${clang}/bin/clang")
+    (lib.cmakeFeature "CMAKE_CXX_COMPILER" "${clang}/bin/clang++")
+  ];
 
   passthru.updateScript = rocmUpdateScript {
     name = finalAttrs.pname;
@@ -50,8 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.ncsa;
     maintainers = with maintainers; [ lovesegfault ] ++ teams.rocm.members;
     platforms = platforms.linux;
-    broken =
-      versions.minor finalAttrs.version != versions.minor stdenv.cc.version
-      || versionAtLeast finalAttrs.version "7.0.0";
+    # broken =
+    #   versions.minor finalAttrs.version != versions.minor stdenv.cc.version
+    #   || versionAtLeast finalAttrs.version "7.0.0";
   };
 })
diff --git a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
index a24c751a44ef..6d96a59b4008 100644
--- a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
@@ -7,6 +7,7 @@
   pkg-config,
   cmake,
   xxd,
+  llvm,
   rocm-device-libs,
   rocm-thunk,
   elfutils,
@@ -36,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    llvm
     rocm-thunk
     elfutils
     libdrm
@@ -80,8 +82,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = with licenses; [ ncsa ];
     maintainers = with maintainers; [ lovesegfault ] ++ teams.rocm.members;
     platforms = platforms.linux;
-    broken =
-      versions.minor finalAttrs.version != versions.minor stdenv.cc.version
-      || versionAtLeast finalAttrs.version "7.0.0";
+    # broken =
+    #   versions.minor finalAttrs.version != versions.minor stdenv.cc.version
+    #   || versionAtLeast finalAttrs.version "7.0.0";
   };
 })
diff --git a/pkgs/development/rocm-modules/6/rocm-thunk/default.nix b/pkgs/development/rocm-modules/6/rocm-thunk/default.nix
index 99a1d3c542d1..b8670c7001a1 100644
--- a/pkgs/development/rocm-modules/6/rocm-thunk/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-thunk/default.nix
@@ -49,6 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with licenses; [ bsd2 mit ];
     maintainers = with maintainers; [ lovesegfault ] ++ teams.rocm.members;
     platforms = platforms.linux;
-    broken = versions.minor finalAttrs.version != versions.minor stdenv.cc.version || versionAtLeast finalAttrs.version "7.0.0";
+    # broken = versions.minor finalAttrs.version != versions.minor stdenv.cc.version || versionAtLeast finalAttrs.version "7.0.0";
   };
 })
diff --git a/pkgs/development/rocm-modules/6/rocminfo/default.nix b/pkgs/development/rocm-modules/6/rocminfo/default.nix
index 9c88274d722f..6f659c0a31a9 100644
--- a/pkgs/development/rocm-modules/6/rocminfo/default.nix
+++ b/pkgs/development/rocm-modules/6/rocminfo/default.nix
@@ -59,9 +59,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.ncsa;
     maintainers = with maintainers; [ lovesegfault ] ++ teams.rocm.members;
     platforms = platforms.linux;
-    broken =
-      stdenv.hostPlatform.isAarch64
-      || versions.minor finalAttrs.version != versions.minor stdenv.cc.version
-      || versionAtLeast finalAttrs.version "7.0.0";
+    # broken =
+    #   stdenv.hostPlatform.isAarch64
+    #   || versions.minor finalAttrs.version != versions.minor stdenv.cc.version
+    #   || versionAtLeast finalAttrs.version "7.0.0";
   };
 })
diff --git a/pkgs/development/rocm-modules/6/rocprim/default.nix b/pkgs/development/rocm-modules/6/rocprim/default.nix
index 3e8525655141..04606bbb575a 100644
--- a/pkgs/development/rocm-modules/6/rocprim/default.nix
+++ b/pkgs/development/rocm-modules/6/rocprim/default.nix
@@ -90,6 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with licenses; [ mit ];
     maintainers = teams.rocm.members;
     platforms = platforms.linux;
-    broken = versions.minor finalAttrs.version != versions.minor stdenv.cc.version || versionAtLeast finalAttrs.version "7.0.0";
+    broken = versions.minor finalAttrs.version != versions.minor clr.rocmClang.version || versionAtLeast finalAttrs.version "7.0.0";
   };
 })
diff --git a/pkgs/development/rocm-modules/6/rocsparse/default.nix b/pkgs/development/rocm-modules/6/rocsparse/default.nix
index a4c29bc980c9..6923adb0da7e 100644
--- a/pkgs/development/rocm-modules/6/rocsparse/default.nix
+++ b/pkgs/development/rocm-modules/6/rocsparse/default.nix
@@ -15,7 +15,7 @@
   python3Packages,
   buildTests ? false,
   buildBenchmarks ? false, # Seems to depend on tests
-  gpuTargets ? [ ],
+  gpuTargets ? clr.gpuTargets,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -157,7 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = teams.rocm.members;
     platforms = platforms.linux;
     broken =
-      versions.minor finalAttrs.version != versions.minor stdenv.cc.version
+      versions.minor finalAttrs.version != versions.minor clr.rocmClang.version
       || versionAtLeast finalAttrs.version "7.0.0";
   };
 })
