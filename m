From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/28] rocmPackages_6: refactor LLVM and use standalone HIP compiler
Date: Sat, 22 Feb 2025 05:55:59 +0000
Message-ID: <384159.patch.37a26847048b@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/37a26847048b41d7bb0447bed39bef2d9ef9c3a8
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 .../rocm-modules/6/clr/default.nix            |   50 +-
 pkgs/development/rocm-modules/6/default.nix   |   26 +-
 .../rocm-modules/6/hipcc/default.nix          |    8 +-
 .../clang-at-least-16-LLVMgold-path.patch     |    6 +-
 .../clang-bodge-ignore-systemwide-incls.diff  |    6 +-
 .../rocm-modules/6/llvm/clang-log-jobs.diff   |    4 +-
 .../rocm-modules/6/llvm/default.nix           | 1249 ++++++++++-------
 .../6/llvm/fix-gcc14-libstdc++-detection.diff |   16 +
 .../rocm-modules/6/rocm-comgr/default.nix     |    8 +-
 .../6/rocm-device-libs/default.nix            |    8 +-
 .../rocm-modules/6/rocm-runtime/default.nix   |    4 +-
 11 files changed, 860 insertions(+), 525 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/6/llvm/fix-gcc14-libstdc++-detection.diff

diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index 3cbac1e695a6..5a77e0694d80 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -25,7 +25,8 @@
   libxml2,
   libX11,
   python3Packages,
-  rocm-merged-llvm,
+  rocm-llvm,
+  rocm-clang,
   khronos-ocl-icd-loader,
   gcc-unwrapped,
   writeShellScriptBin,
@@ -33,24 +34,24 @@
 }:
 
 let
-  hipClang = rocm-merged-llvm;
+  hipClang = rocm-clang;
   hipClangPath = "${hipClang}/bin";
   wrapperArgs = [
     "--prefix PATH : $out/bin"
     "--prefix LD_LIBRARY_PATH : ${rocm-runtime}"
-    "--set HIP_PLATFORM amd"
-    "--set HIP_PATH $out"
-    "--set HIP_CLANG_PATH ${hipClangPath}"
-    "--set DEVICE_LIB_PATH ${rocm-device-libs}/amdgcn/bitcode"
-    "--set HSA_PATH ${rocm-runtime}"
-    "--set ROCM_PATH $out"
+    "--set-default HIP_PLATFORM amd"
+    "--set-default HIP_PATH $out"
+    "--set-default HIP_CLANG_PATH ${hipClangPath}"
+    "--set-default DEVICE_LIB_PATH ${rocm-device-libs}/amdgcn/bitcode"
+    "--set-default HSA_PATH ${rocm-runtime}"
+    "--set-default ROCM_PATH $out"
   ];
   ROCM_LIBPATCH_VERSION = rocm-core.ROCM_LIBPATCH_VERSION;
   amdclang = writeShellScriptBin "amdclang" ''
-    exec clang "$@"
+    exec ${hipClangPath}/clang "$@"
   '';
   amdclangxx = writeShellScriptBin "amdclang++" ''
-    exec clang++ "$@"
+    exec ${hipClangPath}/clang++ "$@"
   '';
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -85,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     libX11
     khronos-ocl-icd-loader
-    hipClang
+    rocm-llvm
     libffi
     zstd
     zlib
@@ -120,7 +121,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_LIBDIR=lib"
   ];
 
-  env.LLVM_DIR = "";
+  # env.LLVM_DIR = "";
+  # env = {
+  #   CXXFLAGS = "-v";
+  # };
 
   # TODO: rebase patches
   patches = [
@@ -164,7 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "install(PROGRAMS \''${HIPCC_BIN_DIR}/hipconfig.bat DESTINATION bin)" ""
 
     substituteInPlace hipamd/src/hip_embed_pch.sh \
-      --replace "\''$LLVM_DIR/bin/clang" "${hipClangPath}/clang"
+      --replace "\''$LLVM_DIR/bin/clang" "${hipClangPath}/clang++"
 
     substituteInPlace opencl/khronos/icd/loader/icd_platform.h \
       --replace-fail '#define ICD_VENDOR_PATH "/etc/OpenCL/vendors/";' \
@@ -197,11 +201,11 @@ stdenv.mkDerivation (finalAttrs: {
     fi
     CORE_LIM=$(( ''${NIX_LOAD_LIMIT:-''${CORE_LIM:-$(nproc)}} / 2 ))
     # Set HIPCC_JOBS with min and max constraints
-    export HIPCC_JOBS=$CORE_LIM
-    export HIPCC_JOBS_LINK=$CORE_LIM
-    export CFLAGS="''${CFLAGS:-} -parallel-jobs=$CORE_LIM"
-    export CXXFLAGS="''${CXXFLAGS:-} -parallel-jobs=$CORE_LIM"
-    #export HIPCC_COMPILE_FLAGS_APPEND="-O3 -Wno-format-nonliteral -parallel-jobs=$HIPCC_JOBS"
+    # export HIPCC_JOBS=$CORE_LIM
+    # export HIPCC_JOBS_LINK=$CORE_LIM
+    # export CFLAGS="''${CFLAGS:-} -parallel-jobs=$CORE_LIM"
+    # export CXXFLAGS="''${CXXFLAGS:-} -parallel-jobs=$CORE_LIM"
+    # export HIPCC_COMPILE_FLAGS_APPEND="-O3 -Wno-format-nonliteral -parallel-jobs=$HIPCC_JOBS"
     export HIP_PATH="${placeholder "out"}"
     export HIP_PLATFORM=amd
     export HIP_DEVICE_LIB_PATH="${rocm-device-libs}/amdgcn/bitcode"
@@ -224,9 +228,11 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${hipClang} $out/llvm
   '';
 
-  disallowedRequisites = [
-    gcc-unwrapped
-  ];
+  hardeningDisable = [ "zerocallusedregs" ];
+
+  # disallowedRequisites = [
+  #   gcc-unwrapped
+  # ];
   # postFixup = ''
   #   objdump --syms $out/lib/libamdhip64.so.6
   #   readelf --debug-dump=line $out/lib/libamdhip64.so.6
@@ -259,7 +265,7 @@ stdenv.mkDerivation (finalAttrs: {
         "1102"
       ] (target: "gfx${target}");
 
-      hipClangPath = hipClangPath;
+      inherit hipClangPath;
 
       updateScript = rocmUpdateScript {
         name = finalAttrs.pname;
diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
index 41ef272eab7d..37b0ae4d6830 100644
--- a/pkgs/development/rocm-modules/6/default.nix
+++ b/pkgs/development/rocm-modules/6/default.nix
@@ -10,6 +10,7 @@
   ffmpeg_4,
   libjpeg_turbo,
   python3Packages,
+  gcc13Stdenv,
   triton-llvm,
   openmpi,
   rocmGpuArches ? [ ],
@@ -27,7 +28,7 @@ let
       inherit rocmGpuArches;
       buildTests = false;
       buildBenchmarks = false;
-      stdenv = llvm.rocmClangStdenv;
+      # stdenv = llvm.rocmClangStdenv;
 
       rocmPath = self.callPackage ./rocm-path { };
       rocmUpdateScript = self.callPackage ./update.nix { };
@@ -35,10 +36,15 @@ let
       ## ROCm ##
       llvm = recurseIntoAttrs (
         callPackage ./llvm/default.nix {
-          inherit (self) rocm-device-libs rocm-runtime;
+          inherit (self)
+            clr
+            rocm-thunk
+            rocm-device-libs
+            rocm-runtime
+            rocmUpdateScript;
         }
       );
-      inherit (self.llvm) rocm-merged-llvm clang openmp;
+      inherit (self.llvm) rocm-llvm rocm-merged-llvm clang openmp;
 
       rocm-core = self.callPackage ./rocm-core { };
       amdsmi = pyPackages.callPackage ./amdsmi {
@@ -52,15 +58,15 @@ let
       };
 
       rocm-device-libs = self.callPackage ./rocm-device-libs {
-        inherit (llvm) rocm-merged-llvm;
+        inherit (llvm) rocm-llvm;
       };
 
       rocm-runtime = self.callPackage ./rocm-runtime {
-        inherit (llvm) rocm-merged-llvm;
+        inherit (llvm) rocm-llvm;
       };
 
       rocm-comgr = self.callPackage ./rocm-comgr {
-        inherit (llvm) rocm-merged-llvm;
+        inherit (llvm) rocm-llvm;
       };
 
       rocminfo = self.callPackage ./rocminfo { };
@@ -76,11 +82,14 @@ let
 
       # Eventually will be in the LLVM repo
       hipcc = self.callPackage ./hipcc {
-        inherit (llvm) rocm-merged-llvm;
+        inherit (llvm) rocm-llvm;
       };
 
       # Replaces hip, opencl-runtime, and rocclr
-      clr = self.callPackage ./clr { };
+      clr = self.callPackage ./clr {
+        # stdenv = gcc13Stdenv;
+        inherit (llvm) rocm-llvm rocm-clang;
+      };
 
       aotriton = self.callPackage ./aotriton { };
 
@@ -149,6 +158,7 @@ let
       };
 
       rocblas = self.callPackage ./rocblas {
+        inherit (llvm) rocm-llvm;
         buildTests = true;
         buildBenchmarks = true;
       };
diff --git a/pkgs/development/rocm-modules/6/hipcc/default.nix b/pkgs/development/rocm-modules/6/hipcc/default.nix
index 9eaa072b931d..8efb19852567 100644
--- a/pkgs/development/rocm-modules/6/hipcc/default.nix
+++ b/pkgs/development/rocm-modules/6/hipcc/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  rocm-merged-llvm,
+  rocm-llvm,
   cmake,
   lsb-release,
 }:
@@ -9,13 +9,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipcc";
   # In-tree with ROCm LLVM
-  inherit (rocm-merged-llvm) version;
-  src = rocm-merged-llvm.llvm-src;
+  inherit (rocm-llvm) version;
+  src = rocm-llvm.src;
   sourceRoot = "${finalAttrs.src.name}/amd/hipcc";
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ rocm-merged-llvm ];
+  buildInputs = [ rocm-llvm ];
 
   patches = [
     # https://github.com/ROCm/llvm-project/pull/183
diff --git a/pkgs/development/rocm-modules/6/llvm/clang-at-least-16-LLVMgold-path.patch b/pkgs/development/rocm-modules/6/llvm/clang-at-least-16-LLVMgold-path.patch
index 74cdbacc8a71..a69b13105314 100644
--- a/pkgs/development/rocm-modules/6/llvm/clang-at-least-16-LLVMgold-path.patch
+++ b/pkgs/development/rocm-modules/6/llvm/clang-at-least-16-LLVMgold-path.patch
@@ -1,7 +1,7 @@
-diff --git a/lib/Driver/ToolChains/CommonArgs.cpp b/lib/Driver/ToolChains/CommonArgs.cpp
+diff --git a/clang/lib/Driver/ToolChains/CommonArgs.cpp b/clang/lib/Driver/ToolChains/CommonArgs.cpp
 index 34640b3c450d..93c4a4f4ec5c 100644
---- a/lib/Driver/ToolChains/CommonArgs.cpp
-+++ b/lib/Driver/ToolChains/CommonArgs.cpp
+--- a/clang/lib/Driver/ToolChains/CommonArgs.cpp
++++ b/clang/lib/Driver/ToolChains/CommonArgs.cpp
 @@ -589,8 +589,7 @@ void tools::addLTOOptions(const ToolChain &ToolChain, const ArgList &Args,
  #endif
  
diff --git a/pkgs/development/rocm-modules/6/llvm/clang-bodge-ignore-systemwide-incls.diff b/pkgs/development/rocm-modules/6/llvm/clang-bodge-ignore-systemwide-incls.diff
index 5f44dbe15655..6a69ef83e33e 100644
--- a/pkgs/development/rocm-modules/6/llvm/clang-bodge-ignore-systemwide-incls.diff
+++ b/pkgs/development/rocm-modules/6/llvm/clang-bodge-ignore-systemwide-incls.diff
@@ -1,7 +1,7 @@
-diff --git a/lib/Driver/ToolChains/Linux.cpp b/lib/Driver/ToolChains/Linux.cpp
+diff --git a/clang/lib/Driver/ToolChains/Linux.cpp b/clang/lib/Driver/ToolChains/Linux.cpp
 index 57368104c914..71c57f72078e 100644
---- a/lib/Driver/ToolChains/Linux.cpp
-+++ b/lib/Driver/ToolChains/Linux.cpp
+--- a/clang/lib/Driver/ToolChains/Linux.cpp
++++ b/clang/lib/Driver/ToolChains/Linux.cpp
 @@ -640,6 +640,7 @@ void Linux::AddClangSystemIncludeArgs(const ArgList &DriverArgs,
      return;
  
diff --git a/pkgs/development/rocm-modules/6/llvm/clang-log-jobs.diff b/pkgs/development/rocm-modules/6/llvm/clang-log-jobs.diff
index 3a3a712c8bba..10b3c297bb8d 100644
--- a/pkgs/development/rocm-modules/6/llvm/clang-log-jobs.diff
+++ b/pkgs/development/rocm-modules/6/llvm/clang-log-jobs.diff
@@ -1,7 +1,7 @@
 diff --git a/clang/lib/Driver/Compilation.cpp b/clang/lib/Driver/Compilation.cpp
 index 06f5e7e7e335..8407d664886a 100644
---- a/lib/Driver/Compilation.cpp
-+++ b/lib/Driver/Compilation.cpp
+--- a/clang/lib/Driver/Compilation.cpp
++++ b/clang/lib/Driver/Compilation.cpp
 @@ -340,6 +340,9 @@ private:
  void Compilation::ExecuteJobs(const JobList &Jobs,
                                FailingCommandList &FailingCommands,
diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
index efe185151882..c69d68bdcada 100644
--- a/pkgs/development/rocm-modules/6/llvm/default.nix
+++ b/pkgs/development/rocm-modules/6/llvm/default.nix
@@ -1,25 +1,48 @@
 {
-  lib,
   stdenv,
-  llvmPackages_18,
-  overrideCC,
-  rocm-device-libs,
-  rocm-runtime,
+  lib,
+  gcc13Stdenv,
+  gcc13,
+  callPackage,
   fetchFromGitHub,
-  runCommand,
-  symlinkJoin,
-  rdfind,
+  rocmUpdateScript,
   wrapBintoolsWith,
-  emptyDirectory,
-  zstd,
-  zlib,
-  gcc-unwrapped,
-  glibc,
-  substituteAll,
-  libffi,
-  libxml2,
-  removeReferencesTo,
+  overrideCC,
+  wrapCCWith,
+  wrapCC,
   fetchpatch,
+  symlinkJoin,
+
+  pkg-config,
+  cmake,
+  ninja,
+  git,
+  makeBinaryWrapper,
+  perl,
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
+  llvmPackages_18,
+
+  rocm-device-libs,
+  rocm-runtime,
+  rocm-thunk,
+  clr,
+  buildTests ? false,
+  buildMan ? false,
+  buildDocs ? false,
+
+  ccache,
+
   # Build compilers and stdenv suitable for profiling
   # compressed line tables (-g1 -gz) and
   # frame pointers for sampling profilers (-fno-omit-frame-pointer -momit-leaf-frame-pointer)
@@ -27,77 +50,497 @@
   profilableStdenv ? false,
 }:
 
+# let
+#   llvmPackagesNoBintools = llvmPackages_18.override {
+#     bootBintools = null;
+#     bootBintoolsNoLibc = null;
+#   };
+#   useLibcxx = false; # whether rocm stdenv uses libcxx (clang c++ stdlib) instead of gcc stdlibc++
+#
+#   llvmStdenv = overrideCC llvmPackagesNoBintools.libcxxStdenv llvmPackagesNoBintools.clangUseLLVM;
+#   llvmLibstdcxxStdenv = overrideCC llvmPackagesNoBintools.stdenv (
+#     llvmPackagesNoBintools.libstdcxxClang.override {
+#       inherit (llvmPackages_18) bintools;
+#     }
+#   );
+#   stdenvToBuildRocmLlvm = if useLibcxx then llvmStdenv else llvmLibstdcxxStdenv;
+#   gcc-include = runCommand "gcc-include" { } ''
+#     mkdir -p $out
+#     ln -s ${gcc-unwrapped}/include/ $out/
+#     ln -s ${gcc-unwrapped}/lib/ $out/
+#   '';
+#
+#   # A prefix for use as the GCC prefix when building rocmcxx
+#   disallowedRefsForToolchain = [
+#     stdenv.cc
+#     stdenv.cc.cc
+#     stdenv.cc.bintools
+#     gcc-unwrapped
+#     stdenvToBuildRocmLlvm
+#   ];
+#   gcc-prefix =
+#     let
+#       gccPrefixPaths = [
+#         gcc-unwrapped
+#         gcc-unwrapped.lib
+#         glibc.dev
+#       ];
+#     in
+#     symlinkJoin {
+#       name = "gcc-prefix";
+#       paths = gccPrefixPaths ++ [
+#         glibc
+#       ];
+#       disallowedRequisites = gccPrefixPaths;
+#       postBuild = ''
+#         rm -rf $out/{bin,libexec,nix-support,lib64,share,etc}
+#         rm $out/lib/gcc/x86_64-unknown-linux-gnu/*/plugin/include/auto-host.h
+#
+#         mkdir /build/tmpout
+#         mv $out/* /build/tmpout
+#         cp -Lr --no-preserve=mode /build/tmpout/* $out/
+#         set -x
+#         ls $out/include/c++
+#         versionedIncludePath="$(echo $out/include/c++/*/)"
+#         mv $versionedIncludePath/* $out/include/c++/
+#         rm -rf $versionedIncludePath/
+#
+#         find $out/lib -type f -exec ${removeReferencesTo}/bin/remove-references-to -t ${gcc-unwrapped.lib} {} +
+#
+#         ln -s $out $out/x86_64-unknown-linux-gnu
+#       '';
+#     };
+#   version = "6.3.1";
+#   # major version of this should be the clang version ROCm forked from
+#   rocmLlvmVersion = "18.0.0-${llvmSrc.rev}";
+#   usefulOutputs =
+#     drv:
+#     builtins.filter (x: x != null) [
+#       drv
+#       (drv.lib or null)
+#       (drv.dev or null)
+#     ];
+#   listUsefulOutputs = builtins.concatMap usefulOutputs;
+#   llvmSrc = fetchFromGitHub {
+#     # owner = "ROCm";
+#     # repo = "llvm-project";
+#     # rev = "rocm-${version}";
+#     # hash = "sha256-ii4ErYxfwmis0PSovpG37ybaXmKX4neUjHXliaI2v6k=";
+#
+#     # Performance improvements cherry-picked on top of rocm-6.3.x
+#     # most importantly, amdgpu-early-alwaysinline memory usage fix
+#     owner = "LunNova";
+#     repo = "llvm-project-rocm";
+#     rev = "4182046534deb851753f0d962146e5176f648893";
+#     hash = "sha256-sPmYi1WiiAqnRnHVNba2nPUxGflBC01FWCTNLPlYF9c=";
+#   };
+#   llvmSrcFixed = llvmSrc;
+#   llvmMajorVersion = lib.versions.major rocmLlvmVersion;
+#   # An llvmPackages (pkgs/development/compilers/llvm/) built from ROCm LLVM's source tree
+#   # optionally using LLVM libcxx
+#   llvmPackagesRocm = llvmPackages_18.override (_old: {
+#     stdenv = stdenvToBuildRocmLlvm; # old.stdenv #llvmPackagesNoBintools.libcxxStdenv;
+#
+#     # not setting gitRelease = because that causes patch selection logic to use git patches
+#     # ROCm LLVM is closer to 18 official
+#     # gitRelease = {}; officialRelease = null;
+#     officialRelease = { }; # Set but empty because we're overriding everything from it.
+#     version = rocmLlvmVersion;
+#     src = llvmSrcFixed;
+#     monorepoSrc = llvmSrcFixed;
+#     doCheck = false;
+#   });
+#   sysrootCompiler =
+#     cc: name: paths:
+#     let
+#       linked = symlinkJoin { inherit name paths; };
+#     in
+#     runCommand name { } ''
+#       set -x
+#       mkdir -p $out/
+#       cp --reflink=auto -rL ${linked}/* $out/
+#       chmod -R +rw $out
+#       mkdir -p $out/usr
+#       ln -s $out/ $out/usr/local
+#       mkdir -p $out/nix-support/
+#       rm -rf $out/lib64 # we don't need mixed 32 bit
+#       echo 'export CC=clang' >> $out/nix-support/setup-hook
+#       echo 'export CXX=clang++' >> $out/nix-support/setup-hook
+#       mkdir -p $out/lib/clang/${llvmMajorVersion}/lib/linux/
+#       ln -s $out/lib/linux/libclang_rt.* $out/lib/clang/${llvmMajorVersion}/lib/linux/
+#
+#       find $out -type f -exec sed -i "s|${cc.out}|$out|g" {} +
+#       find $out -type f -exec sed -i "s|${cc.dev}|$out|g" {} +
+#
+#       # our /include now has more than clang expects, so this specific dir still needs to point to cc.dev
+#       # FIXME: could copy into a different subdir?
+#       sed -i 's|set(CLANG_INCLUDE_DIRS.*$|set(CLANG_INCLUDE_DIRS "${cc.dev}/include")|g' $out/lib/cmake/clang/ClangConfig.cmake
+#       ${lib.getExe rdfind} -makesymlinks true $out/ # create links *within* the sysroot to save space
+#     '';
+#   findClangNostdlibincPatch =
+#     x:
+#     (
+#       (lib.strings.hasSuffix "add-nostdlibinc-flag.patch" (builtins.baseNameOf x))
+#       || (lib.strings.hasSuffix "clang-at-least-16-LLVMgold-path.patch" (builtins.baseNameOf x))
+#     );
+#   llvmTargetsFlag = "-DLLVM_TARGETS_TO_BUILD=AMDGPU;${
+#     {
+#       "x86_64" = "X86";
+#       "aarch64" = "AArch64";
+#     }
+#     .${llvmStdenv.targetPlatform.parsed.cpu.name}
+#   }";
+#   # -ffat-lto-objects = emit LTO object files that are compatible with non-LTO-supporting builds too
+#   # FatLTO objects are a special type of fat object file that contain LTO compatible IR in addition to generated object code,
+#   # instead of containing object code for multiple target architectures. This allows users to defer the choice of whether to
+#   # use LTO or not to link-time, and has been a feature available in other compilers, like GCC, for some time.
+#
+#   addGccLtoCmakeFlags = !llvmPackagesRocm.stdenv.cc.isClang;
+#   llvmExtraCflags =
+#     "-O3 -DNDEBUG -march=skylake -mtune=znver3"
+#     + (lib.optionalString addGccLtoCmakeFlags " -D_GLIBCXX_USE_CXX11_ABI=0 -flto -ffat-lto-objects -flto-compression-level=19 -Wl,-flto")
+#     + (lib.optionalString llvmPackagesRocm.stdenv.cc.isClang " -flto=thin -ffat-lto-objects")
+#     + (lib.optionalString profilableStdenv " -fno-omit-frame-pointer -momit-leaf-frame-pointer -gz -g1");
+# in
+# rec {
+#   inherit (llvmPackagesRocm) libunwind;
+#   inherit (llvmPackagesRocm) libcxx;
+#   llvm = (llvmPackagesRocm.llvm.override { ninja = emptyDirectory; }).overrideAttrs (old: {
+#     dontStrip = profilableStdenv;
+#     nativeBuildInputs = old.nativeBuildInputs ++ [ removeReferencesTo ];
+#     buildInputs = old.buildInputs ++ [
+#       zstd
+#       zlib
+#     ];
+#     env.NIX_BUILD_ID_STYLE = "fast";
+#     postPatch = ''
+#       ${old.postPatch or ""}
+#       patchShebangs lib/OffloadArch/make_generated_offload_arch_h.sh
+#     '';
+#     LDFLAGS = "-Wl,--build-id=sha1,--icf=all,--compress-debug-sections=zlib";
+#     cmakeFlags =
+#       old.cmakeFlags
+#       ++ [
+#         llvmTargetsFlag
+#         "-DCMAKE_BUILD_TYPE=Release"
+#         "-DLLVM_ENABLE_ZSTD=FORCE_ON"
+#         "-DLLVM_ENABLE_ZLIB=FORCE_ON"
+#         "-DLLVM_ENABLE_THREADS=ON"
+#         "-DLLVM_ENABLE_LTO=Thin"
+#         "-DLLVM_USE_LINKER=lld"
+#         (lib.cmakeBool "LLVM_ENABLE_LIBCXX" useLibcxx)
+#         "-DCLANG_DEFAULT_CXX_STDLIB=${if useLibcxx then "libc++" else "libstdc++"}"
+#       ]
+#       ++ lib.optionals addGccLtoCmakeFlags [
+#         "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"
+#         "-DCMAKE_RANLIB=${gcc-unwrapped}/bin/gcc-ranlib"
+#         "-DCMAKE_NM=${gcc-unwrapped}/bin/gcc-nm"
+#       ]
+#       ++ lib.optionals useLibcxx [
+#         "-DLLVM_ENABLE_LTO=Thin"
+#         "-DLLVM_USE_LINKER=lld"
+#         "-DLLVM_ENABLE_LIBCXX=ON"
+#       ];
+#     preConfigure = ''
+#       ${old.preConfigure or ""}
+#       cmakeFlagsArray+=(
+#         '-DCMAKE_C_FLAGS_RELEASE=${llvmExtraCflags}'
+#         '-DCMAKE_CXX_FLAGS_RELEASE=${llvmExtraCflags}'
+#       )
+#     '';
+#     # Ensure we don't leak refs to compiler that was used to bootstrap this LLVM
+#     disallowedReferences = (old.disallowedReferences or [ ]) ++ disallowedRefsForToolchain;
+#     postFixup = ''
+#       ${old.postFixup or ""}
+#       remove-references-to -t "${stdenv.cc}" "$lib/lib/libLLVMSupport.a"
+#       find $lib -type f -exec remove-references-to -t ${stdenv.cc.cc} {} +
+#       find $lib -type f -exec remove-references-to -t ${stdenvToBuildRocmLlvm.cc} {} +
+#       find $lib -type f -exec remove-references-to -t ${stdenv.cc.bintools} {} +
+#     '';
+#   });
+#   lld =
+#     (llvmPackagesRocm.lld.override {
+#       libllvm = llvm;
+#       ninja = emptyDirectory;
+#     }).overrideAttrs
+#       (old: {
+#         patches = builtins.filter (
+#           x: !(lib.strings.hasSuffix "more-openbsd-program-headers.patch" (builtins.baseNameOf x))
+#         ) old.patches;
+#         dontStrip = profilableStdenv;
+#         nativeBuildInputs = old.nativeBuildInputs ++ [
+#           llvmPackagesNoBintools.lld
+#           removeReferencesTo
+#         ];
+#         buildInputs = old.buildInputs ++ [
+#           zstd
+#           zlib
+#         ];
+#         env.NIX_BUILD_ID_STYLE = "fast";
+#         LDFLAGS = "-Wl,--build-id=sha1,--icf=all,--compress-debug-sections=zlib";
+#         cmakeFlags =
+#           old.cmakeFlags
+#           ++ [
+#             llvmTargetsFlag
+#             "-DCMAKE_BUILD_TYPE=Release"
+#             "-DLLVM_ENABLE_ZSTD=FORCE_ON"
+#             "-DLLVM_ENABLE_ZLIB=FORCE_ON"
+#             "-DLLVM_ENABLE_THREADS=ON"
+#             "-DLLVM_ENABLE_LTO=Thin"
+#             "-DLLVM_USE_LINKER=lld"
+#             (lib.cmakeBool "LLVM_ENABLE_LIBCXX" useLibcxx)
+#             "-DCLANG_DEFAULT_CXX_STDLIB=${if useLibcxx then "libc++" else "libstdc++"}"
+#           ]
+#           ++ lib.optionals addGccLtoCmakeFlags [
+#             "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"
+#             "-DCMAKE_RANLIB=${gcc-unwrapped}/bin/gcc-ranlib"
+#             "-DCMAKE_NM=${gcc-unwrapped}/bin/gcc-nm"
+#           ]
+#           ++ lib.optionals useLibcxx [
+#             "-DLLVM_ENABLE_LIBCXX=ON"
+#           ];
+#         # Ensure we don't leak refs to compiler that was used to bootstrap this LLVM
+#         disallowedReferences = (old.disallowedReferences or [ ]) ++ disallowedRefsForToolchain;
+#         postFixup = ''
+#           ${old.postFixup or ""}
+#           find $lib -type f -exec remove-references-to -t ${stdenv.cc.cc} {} +
+#           find $lib -type f -exec remove-references-to -t ${stdenv.cc.bintools} {} +
+#         '';
+#         preConfigure = ''
+#           ${old.preConfigure or ""}
+#           cmakeFlagsArray+=(
+#             '-DCMAKE_C_FLAGS_RELEASE=${llvmExtraCflags}'
+#             '-DCMAKE_CXX_FLAGS_RELEASE=${llvmExtraCflags}'
+#           )
+#         '';
+#       });
+#   clang-unwrapped =
+#     (
+#       (llvmPackagesRocm.clang-unwrapped.override {
+#         libllvm = llvm;
+#         ninja = emptyDirectory;
+#       }).overrideAttrs
+#       (
+#         old:
+#         let
+#           filteredPatches = builtins.filter (x: !(findClangNostdlibincPatch x)) old.patches;
+#         in
+#         {
+#           meta.platforms = [
+#             "x86_64-linux"
+#           ];
+#           pname = "${old.pname}-rocm";
+#           patches = filteredPatches ++ [
+#             ./clang-bodge-ignore-systemwide-incls.diff
+#             ./clang-log-jobs.diff
+#             (fetchpatch {
+#               # [ClangOffloadBundler]: Add GetBundleIDsInFile to OffloadBundler
+#               sha256 = "sha256-G/mzUdFfrJ2bLJgo4+mBcR6Ox7xGhWu5X+XxT4kH2c8=";
+#               url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/6d296f879b0fed830c54b2a9d26240da86c8bb3a.patch";
+#               relative = "clang";
+#             })
+#             # FIXME: if llvm was overrideable properly this wouldn't be needed
+#             (substituteAll {
+#               src = ./clang-at-least-16-LLVMgold-path.patch;
+#               libllvmLibdir = "${llvm.lib}/lib";
+#             })
+#           ];
+#           nativeBuildInputs = old.nativeBuildInputs ++ [
+#             llvmPackagesNoBintools.lld
+#             removeReferencesTo
+#           ];
+#           buildInputs = old.buildInputs ++ [
+#             zstd
+#             zlib
+#           ];
+#           dontStrip = profilableStdenv;
+#           LDFLAGS = "-Wl,--build-id=sha1,--icf=all,--compress-debug-sections=zlib";
+#           env = (old.env or { }) // {
+#             NIX_BUILD_ID_STYLE = "fast";
+#           };
+#           # Ensure we don't leak refs to compiler that was used to bootstrap this LLVM
+#           disallowedReferences = (old.disallowedReferences or [ ]) ++ disallowedRefsForToolchain;
+#           requiredSystemFeatures = (old.requiredSystemFeatures or [ ]) ++ [ "big-parallel" ];
+#           # https://github.com/llvm/llvm-project/blob/6976deebafa8e7de993ce159aa6b82c0e7089313/clang/cmake/caches/DistributionExample-stage2.cmake#L9-L11
+#           cmakeFlags =
+#             old.cmakeFlags
+#             ++ [
+#               llvmTargetsFlag
+#               "-DCMAKE_BUILD_TYPE=Release"
+#               "-DLLVM_ENABLE_ZSTD=FORCE_ON"
+#               "-DLLVM_ENABLE_ZLIB=FORCE_ON"
+#               "-DLLVM_ENABLE_THREADS=ON"
+#               "-DLLVM_ENABLE_LTO=Thin"
+#               "-DLLVM_USE_LINKER=lld"
+#               (lib.cmakeBool "LLVM_ENABLE_LIBCXX" useLibcxx)
+#               "-DCLANG_DEFAULT_CXX_STDLIB=${if useLibcxx then "libc++" else "libstdc++"}"
+#             ]
+#             ++ lib.optionals addGccLtoCmakeFlags [
+#               "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"
+#               "-DCMAKE_RANLIB=${gcc-unwrapped}/bin/gcc-ranlib"
+#               "-DCMAKE_NM=${gcc-unwrapped}/bin/gcc-nm"
+#             ]
+#             ++ lib.optionals useLibcxx [
+#               "-DLLVM_ENABLE_LTO=Thin"
+#               "-DLLVM_ENABLE_LIBCXX=ON"
+#               "-DLLVM_USE_LINKER=lld"
+#               "-DCLANG_DEFAULT_RTLIB=compiler-rt"
+#             ]
+#             ++ lib.optionals (!useLibcxx) [
+#               # FIXME: Config file in rocmcxx instead of GCC_INSTALL_PREFIX?
+#               "-DGCC_INSTALL_PREFIX=${gcc-prefix}"
+#             ];
+#           postFixup =
+#             (old.postFixup or "")
+#             + ''
+#               find $lib -type f -exec remove-references-to -t ${stdenv.cc.cc} {} +
+#               find $lib -type f -exec remove-references-to -t ${stdenv.cc.bintools} {} +
+#             '';
+#           preConfigure =
+#             (old.preConfigure or "")
+#             + ''
+#               cmakeFlagsArray+=(
+#                 '-DCMAKE_C_FLAGS_RELEASE=${llvmExtraCflags}'
+#                 '-DCMAKE_CXX_FLAGS_RELEASE=${llvmExtraCflags}'
+#               )
+#             '';
+#         }
+#       )
+#     )
+#     // {
+#       libllvm = llvm;
+#     };
+#   # A clang that understands standard include searching in a GNU sysroot and will put GPU libs in include path
+#   # in the right order
+#   # and expects its libc to be in the sysroot
+#   rocmcxx =
+#     (sysrootCompiler clang-unwrapped "rocmcxx" (
+#       listUsefulOutputs (
+#         [
+#           clang-unwrapped
+#           bintools
+#           compiler-rt
+#         ]
+#         ++ (lib.optionals useLibcxx [
+#           libcxx
+#         ])
+#         ++ (lib.optionals (!useLibcxx) [
+#           gcc-include
+#           glibc
+#           glibc.dev
+#         ])
+#       )
+#     ))
+#     // {
+#       version = llvmMajorVersion;
+#       cc = rocmcxx;
+#       libllvm = llvm;
+#       isClang = true;
+#       isGNU = false;
+#     };
+#   clang-tools = llvmPackagesRocm.clang-tools.override {
+#     inherit clang-unwrapped clang;
+#   };
+#   # inherit (llvmPackagesRocm) compiler-rt compiler-rt-libc;
+#   compiler-rt-libc = llvmPackagesRocm.compiler-rt-libc.overrideAttrs (old: {
+#     patches = old.patches ++ [
+#       (fetchpatch {
+#         name = "Fix-missing-main-function-in-float16-bfloat16-support-checks.patch";
+#         url = "https://github.com/ROCm/llvm-project/commit/68d8b3846ab1e6550910f2a9a685690eee558af2.patch";
+#         hash = "sha256-Db+L1HFMWVj4CrofsGbn5lnMoCzEcU+7q12KKFb17/g=";
+#         relative = "compiler-rt";
+#       })
+#     ];
+#   });
+#   compiler-rt = compiler-rt-libc;
+#   bintools = wrapBintoolsWith {
+#     bintools = llvmPackagesRocm.bintools-unwrapped.override {
+#       inherit lld llvm;
+#     };
+#   };
+#
+#   clang = rocmcxx;
+#
+#   # Emulate a monolithic ROCm LLVM build to support building ROCm's in-tree LLVM projects
+#   rocm-merged-llvm = symlinkJoin {
+#     name = "rocm-llvm-merge";
+#     paths =
+#       [
+#         llvm
+#         llvm.dev
+#         lld
+#         lld.lib
+#         lld.dev
+#         libunwind
+#         libunwind.dev
+#         compiler-rt
+#         compiler-rt.dev
+#         rocmcxx
+#       ]
+#       ++ lib.optionals useLibcxx [
+#         libcxx
+#         libcxx.out
+#         libcxx.dev
+#       ];
+#     postBuild = builtins.unsafeDiscardStringContext ''
+#       found_files=$(find $out -name '*.cmake')
+#       if [ -z "$found_files" ]; then
+#           >&2 echo "Error: No CMake files found in $out"
+#           exit 1
+#       fi
+#
+#       for target in ${clang-unwrapped.out} ${clang-unwrapped.lib} ${clang-unwrapped.dev}; do
+#         if grep "$target" $found_files; then
+#             >&2 echo "Unexpected ref to $target (clang-unwrapped) found"
+#             # exit 1
+#             # # FIXME: enable this to reduce closure size
+#         fi
+#       done
+#     '';
+#     inherit version;
+#     llvm-src = llvmSrc;
+#   };
+#
+#   rocmClangStdenv = overrideCC (
+#     if useLibcxx then llvmPackagesRocm.libcxxStdenv else llvmPackagesRocm.stdenv
+#   ) clang;
+#
+#   # Projects
+#   openmp =
+#     (llvmPackagesRocm.openmp.override {
+#       stdenv = rocmClangStdenv;
+#       # FIXME: this is wrong for cross builds
+#       llvm = rocm-merged-llvm;
+#       targetLlvm = rocm-merged-llvm;
+#       clang-unwrapped = clang;
+#     }).overrideAttrs
+#       (old: {
+#         disallowedReferences = (old.disallowedReferences or [ ]) ++ disallowedRefsForToolchain;
+#         nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ removeReferencesTo ];
+#         cmakeFlags =
+#           old.cmakeFlags
+#           ++ [
+#             "-DDEVICELIBS_ROOT=${rocm-device-libs.src}"
+#           ]
+#           ++ lib.optionals addGccLtoCmakeFlags [
+#             "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"
+#             "-DCMAKE_RANLIB=${gcc-unwrapped}/bin/gcc-ranlib"
+#           ];
+#         env.LLVM = "${rocm-merged-llvm}";
+#         env.LLVM_DIR = "${rocm-merged-llvm}";
+#         env.CCC_OVERRIDE_OPTIONS = "+-v";
+#         buildInputs = old.buildInputs ++ [
+#           rocm-device-libs
+#           rocm-runtime
+#           zlib
+#           zstd
+#           libxml2
+#           libffi
+#         ];
+#       });
+# }
+
 let
-  llvmPackagesNoBintools = llvmPackages_18.override {
-    bootBintools = null;
-    bootBintoolsNoLibc = null;
-  };
-  useLibcxx = false; # whether rocm stdenv uses libcxx (clang c++ stdlib) instead of gcc stdlibc++
-
-  llvmStdenv = overrideCC llvmPackagesNoBintools.libcxxStdenv llvmPackagesNoBintools.clangUseLLVM;
-  llvmLibstdcxxStdenv = overrideCC llvmPackagesNoBintools.stdenv (
-    llvmPackagesNoBintools.libstdcxxClang.override {
-      inherit (llvmPackages_18) bintools;
-    }
-  );
-  stdenvToBuildRocmLlvm = if useLibcxx then llvmStdenv else llvmLibstdcxxStdenv;
-  gcc-include = runCommand "gcc-include" { } ''
-    mkdir -p $out
-    ln -s ${gcc-unwrapped}/include/ $out/
-    ln -s ${gcc-unwrapped}/lib/ $out/
-  '';
-
-  # A prefix for use as the GCC prefix when building rocmcxx
-  disallowedRefsForToolchain = [
-    stdenv.cc
-    stdenv.cc.cc
-    stdenv.cc.bintools
-    gcc-unwrapped
-    stdenvToBuildRocmLlvm
-  ];
-  gcc-prefix =
-    let
-      gccPrefixPaths = [
-        gcc-unwrapped
-        gcc-unwrapped.lib
-        glibc.dev
-      ];
-    in
-    symlinkJoin {
-      name = "gcc-prefix";
-      paths = gccPrefixPaths ++ [
-        glibc
-      ];
-      disallowedRequisites = gccPrefixPaths;
-      postBuild = ''
-        rm -rf $out/{bin,libexec,nix-support,lib64,share,etc}
-        rm $out/lib/gcc/x86_64-unknown-linux-gnu/*/plugin/include/auto-host.h
-
-        mkdir /build/tmpout
-        mv $out/* /build/tmpout
-        cp -Lr --no-preserve=mode /build/tmpout/* $out/
-        set -x
-        ls $out/include/c++
-        versionedIncludePath="$(echo $out/include/c++/*/)"
-        mv $versionedIncludePath/* $out/include/c++/
-        rm -rf $versionedIncludePath/
-
-        find $out/lib -type f -exec ${removeReferencesTo}/bin/remove-references-to -t ${gcc-unwrapped.lib} {} +
-
-        ln -s $out $out/x86_64-unknown-linux-gnu
-      '';
-    };
-  version = "6.3.1";
-  # major version of this should be the clang version ROCm forked from
-  rocmLlvmVersion = "18.0.0-${llvmSrc.rev}";
-  usefulOutputs =
-    drv:
-    builtins.filter (x: x != null) [
-      drv
-      (drv.lib or null)
-      (drv.dev or null)
-    ];
-  listUsefulOutputs = builtins.concatMap usefulOutputs;
   llvmSrc = fetchFromGitHub {
     # owner = "ROCm";
     # repo = "llvm-project";
@@ -111,408 +554,268 @@ let
     rev = "4182046534deb851753f0d962146e5176f648893";
     hash = "sha256-sPmYi1WiiAqnRnHVNba2nPUxGflBC01FWCTNLPlYF9c=";
   };
-  llvmSrcFixed = llvmSrc;
-  llvmMajorVersion = lib.versions.major rocmLlvmVersion;
-  # An llvmPackages (pkgs/development/compilers/llvm/) built from ROCm LLVM's source tree
-  # optionally using LLVM libcxx
-  llvmPackagesRocm = llvmPackages_18.override (_old: {
-    stdenv = stdenvToBuildRocmLlvm; # old.stdenv #llvmPackagesNoBintools.libcxxStdenv;
-
-    # not setting gitRelease = because that causes patch selection logic to use git patches
-    # ROCm LLVM is closer to 18 official
-    # gitRelease = {}; officialRelease = null;
-    officialRelease = { }; # Set but empty because we're overriding everything from it.
-    version = rocmLlvmVersion;
-    src = llvmSrcFixed;
-    monorepoSrc = llvmSrcFixed;
-    doCheck = false;
-  });
-  sysrootCompiler =
-    cc: name: paths:
-    let
-      linked = symlinkJoin { inherit name paths; };
-    in
-    runCommand name { } ''
-      set -x
-      mkdir -p $out/
-      cp --reflink=auto -rL ${linked}/* $out/
-      chmod -R +rw $out
-      mkdir -p $out/usr
-      ln -s $out/ $out/usr/local
-      mkdir -p $out/nix-support/
-      rm -rf $out/lib64 # we don't need mixed 32 bit
-      echo 'export CC=clang' >> $out/nix-support/setup-hook
-      echo 'export CXX=clang++' >> $out/nix-support/setup-hook
-      mkdir -p $out/lib/clang/${llvmMajorVersion}/lib/linux/
-      ln -s $out/lib/linux/libclang_rt.* $out/lib/clang/${llvmMajorVersion}/lib/linux/
-
-      find $out -type f -exec sed -i "s|${cc.out}|$out|g" {} +
-      find $out -type f -exec sed -i "s|${cc.dev}|$out|g" {} +
-
-      # our /include now has more than clang expects, so this specific dir still needs to point to cc.dev
-      # FIXME: could copy into a different subdir?
-      sed -i 's|set(CLANG_INCLUDE_DIRS.*$|set(CLANG_INCLUDE_DIRS "${cc.dev}/include")|g' $out/lib/cmake/clang/ClangConfig.cmake
-      ${lib.getExe rdfind} -makesymlinks true $out/ # create links *within* the sysroot to save space
-    '';
-  findClangNostdlibincPatch =
-    x:
-    (
-      (lib.strings.hasSuffix "add-nostdlibinc-flag.patch" (builtins.baseNameOf x))
-      || (lib.strings.hasSuffix "clang-at-least-16-LLVMgold-path.patch" (builtins.baseNameOf x))
-    );
-  llvmTargetsFlag = "-DLLVM_TARGETS_TO_BUILD=AMDGPU;${
-    {
-      "x86_64" = "X86";
-      "aarch64" = "AArch64";
-    }
-    .${llvmStdenv.targetPlatform.parsed.cpu.name}
-  }";
-  # -ffat-lto-objects = emit LTO object files that are compatible with non-LTO-supporting builds too
-  # FatLTO objects are a special type of fat object file that contain LTO compatible IR in addition to generated object code,
-  # instead of containing object code for multiple target architectures. This allows users to defer the choice of whether to
-  # use LTO or not to link-time, and has been a feature available in other compilers, like GCC, for some time.
-
-  addGccLtoCmakeFlags = !llvmPackagesRocm.stdenv.cc.isClang;
-  llvmExtraCflags =
-    "-O3 -DNDEBUG -march=skylake -mtune=znver3"
-    + (lib.optionalString addGccLtoCmakeFlags " -D_GLIBCXX_USE_CXX11_ABI=0 -flto -ffat-lto-objects -flto-compression-level=19 -Wl,-flto")
-    + (lib.optionalString llvmPackagesRocm.stdenv.cc.isClang " -flto=thin -ffat-lto-objects")
-    + (lib.optionalString profilableStdenv " -fno-omit-frame-pointer -momit-leaf-frame-pointer -gz -g1");
 in
+
 rec {
-  inherit (llvmPackagesRocm) libunwind;
-  inherit (llvmPackagesRocm) libcxx;
-  llvm = (llvmPackagesRocm.llvm.override { ninja = emptyDirectory; }).overrideAttrs (old: {
-    dontStrip = profilableStdenv;
-    nativeBuildInputs = old.nativeBuildInputs ++ [ removeReferencesTo ];
-    buildInputs = old.buildInputs ++ [
-      zstd
-      zlib
-    ];
-    env.NIX_BUILD_ID_STYLE = "fast";
-    postPatch = ''
-      ${old.postPatch or ""}
-      patchShebangs lib/OffloadArch/make_generated_offload_arch_h.sh
-    '';
-    LDFLAGS = "-Wl,--build-id=sha1,--icf=all,--compress-debug-sections=zlib";
-    cmakeFlags =
-      old.cmakeFlags
-      ++ [
-        llvmTargetsFlag
-        "-DCMAKE_BUILD_TYPE=Release"
-        "-DLLVM_ENABLE_ZSTD=FORCE_ON"
-        "-DLLVM_ENABLE_ZLIB=FORCE_ON"
-        "-DLLVM_ENABLE_THREADS=ON"
-        "-DLLVM_ENABLE_LTO=Thin"
-        "-DLLVM_USE_LINKER=lld"
-        (lib.cmakeBool "LLVM_ENABLE_LIBCXX" useLibcxx)
-        "-DCLANG_DEFAULT_CXX_STDLIB=${if useLibcxx then "libc++" else "libstdc++"}"
-      ]
-      ++ lib.optionals addGccLtoCmakeFlags [
-        "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"
-        "-DCMAKE_RANLIB=${gcc-unwrapped}/bin/gcc-ranlib"
-        "-DCMAKE_NM=${gcc-unwrapped}/bin/gcc-nm"
-      ]
-      ++ lib.optionals useLibcxx [
-        "-DLLVM_ENABLE_LTO=Thin"
-        "-DLLVM_USE_LINKER=lld"
-        "-DLLVM_ENABLE_LIBCXX=ON"
-      ];
-    preConfigure = ''
-      ${old.preConfigure or ""}
-      cmakeFlagsArray+=(
-        '-DCMAKE_C_FLAGS_RELEASE=${llvmExtraCflags}'
-        '-DCMAKE_CXX_FLAGS_RELEASE=${llvmExtraCflags}'
-      )
-    '';
-    # Ensure we don't leak refs to compiler that was used to bootstrap this LLVM
-    disallowedReferences = (old.disallowedReferences or [ ]) ++ disallowedRefsForToolchain;
-    postFixup = ''
-      ${old.postFixup or ""}
-      remove-references-to -t "${stdenv.cc}" "$lib/lib/libLLVMSupport.a"
-      find $lib -type f -exec remove-references-to -t ${stdenv.cc.cc} {} +
-      find $lib -type f -exec remove-references-to -t ${stdenvToBuildRocmLlvm.cc} {} +
-      find $lib -type f -exec remove-references-to -t ${stdenv.cc.bintools} {} +
-    '';
-  });
-  lld =
-    (llvmPackagesRocm.lld.override {
-      libllvm = llvm;
-      ninja = emptyDirectory;
-    }).overrideAttrs
-      (old: {
-        patches = builtins.filter (
-          x: !(lib.strings.hasSuffix "more-openbsd-program-headers.patch" (builtins.baseNameOf x))
-        ) old.patches;
-        dontStrip = profilableStdenv;
-        nativeBuildInputs = old.nativeBuildInputs ++ [
-          llvmPackagesNoBintools.lld
-          removeReferencesTo
+  llvm =
+    let
+      # The minimal number of targets that we need!
+      targetProjects = [ "llvm" "clang" "lld" "compiler-rt" ];
+      # targetRuntimes = [ "libc" "libunwind" "libcxxabi" "libcxx" "compiler-rt" ];
+      targetRuntimes = [ ];
+      llvmTargetsToBuild = [ "X86" "AMDGPU" ];
+      # stdenv = gcc13Stdenv;
+    in
+      llvmPackages_18.stdenv.mkDerivation (finalAttrs: {
+        pname = "rocm-llvm";
+        version = "6.3.1";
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
+          ./clang-bodge-ignore-systemwide-incls.diff
+          ./clang-at-least-16-LLVMgold-path.patch
+          ./clang-log-jobs.diff
+          # ./debug.diff
+          ./fix-gcc14-libstdc++-detection.diff
+          (fetchpatch {
+            name = "Add-GetBundleIDsInFile-to-OffloadBundler.patch";
+            url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/6d296f879b0fed830c54b2a9d26240da86c8bb3a.patch";
+            hash = "sha256-O89DWtcXr8aVWtn7P/98avg1KbqIaPTQIb1sjWCB09E=";
+          })
         ];
-        buildInputs = old.buildInputs ++ [
-          zstd
+
+        src = llvmSrc;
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
           zlib
+          zstd
         ];
-        env.NIX_BUILD_ID_STYLE = "fast";
-        LDFLAGS = "-Wl,--build-id=sha1,--icf=all,--compress-debug-sections=zlib";
+
+        # TODO: delete before marking PR as ready.
+        env = {
+          CMAKE_C_COMPILER_LAUNCHER = "${ccache}/bin/ccache";
+          CMAKE_CXX_COMPILER_LAUNCHER = "${ccache}/bin/ccache";
+          CCACHE_DIR = "/nix/var/cache/ccache";
+          CCACHE_COMPRESS = "1";
+          # CCACHE_NOCOMPRESS = "true";
+          CCACHE_UMASK = "007";
+        };
+
         cmakeFlags =
-          old.cmakeFlags
+          [
+            # "-DLLVM_TARGETS_TO_BUILD=${builtins.concatStringsSep ";" llvmTargetsToBuild}"
+            (lib.cmakeFeature "LLVM_TARGETS_TO_BUILD" (builtins.concatStringsSep ";" llvmTargetsToBuild))
+            # "-DLLVM_ENABLE_PROJECTS=${lib.concatStringsSep ";" targetProjects}"
+            (lib.cmakeFeature "LLVM_ENABLE_PROJECTS" (lib.concatStringsSep ";" targetProjects))
+            # "-DLLVM_ENABLE_RUNTIMES=${lib.concatStringsSep ";" targetRuntimes}"
+            (lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" (lib.concatStringsSep ";" targetRuntimes))
+            # This can shrink package size from 3GB to 800MB
+            (lib.cmakeBool "LLVM_LINK_LLVM_DYLIB" true)
+            (lib.cmakeBool "CLANG_LINK_CLANG_DYLIB" true)
+            (lib.cmakeFeature "LLVM_BINUTILS_INCDIR" "${stdenv.cc.bintools.bintools.plugin-api-header}/include")
+            (lib.cmakeBool "LLVM_INCLUDE_TESTS" buildTests)
+            (lib.cmakeBool "LLVM_BUILD_TESTS" buildTests)
+          ]
           ++ [
-            llvmTargetsFlag
-            "-DCMAKE_BUILD_TYPE=Release"
-            "-DLLVM_ENABLE_ZSTD=FORCE_ON"
-            "-DLLVM_ENABLE_ZLIB=FORCE_ON"
-            "-DLLVM_ENABLE_THREADS=ON"
-            "-DLLVM_ENABLE_LTO=Thin"
-            "-DLLVM_USE_LINKER=lld"
-            (lib.cmakeBool "LLVM_ENABLE_LIBCXX" useLibcxx)
-            "-DCLANG_DEFAULT_CXX_STDLIB=${if useLibcxx then "libc++" else "libstdc++"}"
+            "-DLLVM_INSTALL_UTILS=ON"
+            "-DLLVM_INSTALL_GTEST=OFF"
           ]
-          ++ lib.optionals addGccLtoCmakeFlags [
-            "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"
-            "-DCMAKE_RANLIB=${gcc-unwrapped}/bin/gcc-ranlib"
-            "-DCMAKE_NM=${gcc-unwrapped}/bin/gcc-nm"
+          ++ lib.optionals (buildDocs || buildMan) [
+            "-DLLVM_INCLUDE_DOCS=ON"
+            "-DLLVM_BUILD_DOCS=ON"
+            # "-DLLVM_ENABLE_DOXYGEN=ON" Way too slow, only uses one core
+            "-DLLVM_ENABLE_SPHINX=ON"
+            "-DSPHINX_OUTPUT_HTML=ON"
+            "-DSPHINX_OUTPUT_MAN=ON"
+            "-DSPHINX_WARNINGS_AS_ERRORS=OFF"
           ]
-          ++ lib.optionals useLibcxx [
-            "-DLLVM_ENABLE_LIBCXX=ON"
-          ];
-        # Ensure we don't leak refs to compiler that was used to bootstrap this LLVM
-        disallowedReferences = (old.disallowedReferences or [ ]) ++ disallowedRefsForToolchain;
-        postFixup = ''
-          ${old.postFixup or ""}
-          find $lib -type f -exec remove-references-to -t ${stdenv.cc.cc} {} +
-          find $lib -type f -exec remove-references-to -t ${stdenv.cc.bintools} {} +
-        '';
-        preConfigure = ''
-          ${old.preConfigure or ""}
-          cmakeFlagsArray+=(
-            '-DCMAKE_C_FLAGS_RELEASE=${llvmExtraCflags}'
-            '-DCMAKE_CXX_FLAGS_RELEASE=${llvmExtraCflags}'
-          )
-        '';
-      });
-  clang-unwrapped =
-    (
-      (llvmPackagesRocm.clang-unwrapped.override {
-        libllvm = llvm;
-        ninja = emptyDirectory;
-      }).overrideAttrs
-      (
-        old:
-        let
-          filteredPatches = builtins.filter (x: !(findClangNostdlibincPatch x)) old.patches;
-        in
-        {
-          meta.platforms = [
-            "x86_64-linux"
-          ];
-          pname = "${old.pname}-rocm";
-          patches = filteredPatches ++ [
-            ./clang-bodge-ignore-systemwide-incls.diff
-            ./clang-log-jobs.diff
-            (fetchpatch {
-              # [ClangOffloadBundler]: Add GetBundleIDsInFile to OffloadBundler
-              sha256 = "sha256-G/mzUdFfrJ2bLJgo4+mBcR6Ox7xGhWu5X+XxT4kH2c8=";
-              url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/6d296f879b0fed830c54b2a9d26240da86c8bb3a.patch";
-              relative = "clang";
-            })
-            # FIXME: if llvm was overrideable properly this wouldn't be needed
-            (substituteAll {
-              src = ./clang-at-least-16-LLVMgold-path.patch;
-              libllvmLibdir = "${llvm.lib}/lib";
-            })
-          ];
-          nativeBuildInputs = old.nativeBuildInputs ++ [
-            llvmPackagesNoBintools.lld
-            removeReferencesTo
+          ++ lib.optionals buildTests [
+            "-DLLVM_EXTERNAL_LIT=${lit}/bin/.lit-wrapped"
           ];
-          buildInputs = old.buildInputs ++ [
-            zstd
-            zlib
-          ];
-          dontStrip = profilableStdenv;
-          LDFLAGS = "-Wl,--build-id=sha1,--icf=all,--compress-debug-sections=zlib";
-          env = (old.env or { }) // {
-            NIX_BUILD_ID_STYLE = "fast";
+
+        postPatch =
+          ''
+            # This is required to make lib(std)c++ headers included BEFORE
+            # Clang's cuda_wrapper headers.
+            substituteInPlace clang/lib/Driver/ToolChains/Gnu.cpp \
+              --replace-fail "@HARDCODE_VERSION@" "${stdenv.cc.version}"
+
+            cd llvm
+            patchShebangs lib/OffloadArch/make_generated_offload_arch_h.sh
+          '';
+
+        doCheck = buildTests;
+
+        passthru = {
+          updateScript = rocmUpdateScript {
+            name = finalAttrs.pname;
+            owner = finalAttrs.src.owner;
+            repo = finalAttrs.src.repo;
           };
-          # Ensure we don't leak refs to compiler that was used to bootstrap this LLVM
-          disallowedReferences = (old.disallowedReferences or [ ]) ++ disallowedRefsForToolchain;
-          requiredSystemFeatures = (old.requiredSystemFeatures or [ ]) ++ [ "big-parallel" ];
-          # https://github.com/llvm/llvm-project/blob/6976deebafa8e7de993ce159aa6b82c0e7089313/clang/cmake/caches/DistributionExample-stage2.cmake#L9-L11
-          cmakeFlags =
-            old.cmakeFlags
-            ++ [
-              llvmTargetsFlag
-              "-DCMAKE_BUILD_TYPE=Release"
-              "-DLLVM_ENABLE_ZSTD=FORCE_ON"
-              "-DLLVM_ENABLE_ZLIB=FORCE_ON"
-              "-DLLVM_ENABLE_THREADS=ON"
-              "-DLLVM_ENABLE_LTO=Thin"
-              "-DLLVM_USE_LINKER=lld"
-              (lib.cmakeBool "LLVM_ENABLE_LIBCXX" useLibcxx)
-              "-DCLANG_DEFAULT_CXX_STDLIB=${if useLibcxx then "libc++" else "libstdc++"}"
-            ]
-            ++ lib.optionals addGccLtoCmakeFlags [
-              "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"
-              "-DCMAKE_RANLIB=${gcc-unwrapped}/bin/gcc-ranlib"
-              "-DCMAKE_NM=${gcc-unwrapped}/bin/gcc-nm"
-            ]
-            ++ lib.optionals useLibcxx [
-              "-DLLVM_ENABLE_LTO=Thin"
-              "-DLLVM_ENABLE_LIBCXX=ON"
-              "-DLLVM_USE_LINKER=lld"
-              "-DCLANG_DEFAULT_RTLIB=compiler-rt"
+          isClang = true;
+          isLLVM = true;
+          isROCm = true;
+          llvm-src = llvmSrc;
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
             ]
-            ++ lib.optionals (!useLibcxx) [
-              # FIXME: Config file in rocmcxx instead of GCC_INSTALL_PREFIX?
-              "-DGCC_INSTALL_PREFIX=${gcc-prefix}"
-            ];
-          postFixup =
-            (old.postFixup or "")
-            + ''
-              find $lib -type f -exec remove-references-to -t ${stdenv.cc.cc} {} +
-              find $lib -type f -exec remove-references-to -t ${stdenv.cc.bintools} {} +
-            '';
-          preConfigure =
-            (old.preConfigure or "")
-            + ''
-              cmakeFlagsArray+=(
-                '-DCMAKE_C_FLAGS_RELEASE=${llvmExtraCflags}'
-                '-DCMAKE_CXX_FLAGS_RELEASE=${llvmExtraCflags}'
-              )
-            '';
-        }
-      )
-    )
-    // {
-      libllvm = llvm;
-    };
-  # A clang that understands standard include searching in a GNU sysroot and will put GPU libs in include path
-  # in the right order
-  # and expects its libc to be in the sysroot
-  rocmcxx =
-    (sysrootCompiler clang-unwrapped "rocmcxx" (
-      listUsefulOutputs (
-        [
-          clang-unwrapped
-          bintools
-          compiler-rt
-        ]
-        ++ (lib.optionals useLibcxx [
-          libcxx
-        ])
-        ++ (lib.optionals (!useLibcxx) [
-          gcc-include
-          glibc
-          glibc.dev
-        ])
-      )
-    ))
-    // {
-      version = llvmMajorVersion;
-      cc = rocmcxx;
-      libllvm = llvm;
-      isClang = true;
-      isGNU = false;
-    };
-  clang-tools = llvmPackagesRocm.clang-tools.override {
-    inherit clang-unwrapped clang;
-  };
-  # inherit (llvmPackagesRocm) compiler-rt compiler-rt-libc;
-  compiler-rt-libc = llvmPackagesRocm.compiler-rt-libc.overrideAttrs (old: {
-    patches = old.patches ++ [
-      (fetchpatch {
-        name = "Fix-missing-main-function-in-float16-bfloat16-support-checks.patch";
-        url = "https://github.com/ROCm/llvm-project/commit/68d8b3846ab1e6550910f2a9a685690eee558af2.patch";
-        hash = "sha256-Db+L1HFMWVj4CrofsGbn5lnMoCzEcU+7q12KKFb17/g=";
-        relative = "compiler-rt";
-      })
-    ];
-  });
-  compiler-rt = compiler-rt-libc;
-  bintools = wrapBintoolsWith {
-    bintools = llvmPackagesRocm.bintools-unwrapped.override {
-      inherit lld llvm;
-    };
-  };
+            ++ teams.rocm.members;
+          platforms = platforms.linux;
+          broken =
+            versionAtLeast finalAttrs.version "7.0.0"
+            && stdenv.cc.version == "14-20241116";
+        };
+      });
 
-  clang = rocmcxx;
-
-  # Emulate a monolithic ROCm LLVM build to support building ROCm's in-tree LLVM projects
-  rocm-merged-llvm = symlinkJoin {
-    name = "rocm-llvm-merge";
-    paths =
-      [
-        llvm
-        llvm.dev
-        lld
-        lld.lib
-        lld.dev
-        libunwind
-        libunwind.dev
-        compiler-rt
-        compiler-rt.dev
-        rocmcxx
-      ]
-      ++ lib.optionals useLibcxx [
-        libcxx
-        libcxx.out
-        libcxx.dev
-      ];
-    postBuild = builtins.unsafeDiscardStringContext ''
-      found_files=$(find $out -name '*.cmake')
-      if [ -z "$found_files" ]; then
-          >&2 echo "Error: No CMake files found in $out"
-          exit 1
-      fi
-
-      for target in ${clang-unwrapped.out} ${clang-unwrapped.lib} ${clang-unwrapped.dev}; do
-        if grep "$target" $found_files; then
-            >&2 echo "Unexpected ref to $target (clang-unwrapped) found"
-            # exit 1
-            # # FIXME: enable this to reduce closure size
-        fi
-      done
+  clang = wrapCCWith ({
+    name = "rocm-clang";
+    cc = llvm;
+    # gccForLibs = gcc13.cc;
+    # libcxx = llvmPackages_18.libcxx;
+    # Note to future maintainers and bug chasers:
+    # If C compilation breaks, check if cc-wrapper is adding some flags to
+    # `libcxx-cxxflags` that would cause problems for the C compiler.
+    #
+    # The ideal way to do this is to modify `cc-wrapper.sh` to treat `-x hip`
+    # compilations as C++ compilations. However, this is not done for the
+    # following reasons:
+    # - Modifying `cc-wrapper.sh` cause a world rebuild.
+    # - We should probably use the common LLVM infrastructure once they figure
+    #   out how to properly override packages.
+    extraBuildCommands = ''
+      # # HIP will be invoked through C compiler (`clang`) even though it needs C++ headers
+      # cat $out/nix-support/libcxx-cxxflags | tee -a $out/nix-support/cc-cflags
+      # substituteInPlace $out/nix-support/libcxx-cxxflags \
+      #   --replace-fail "isystem" "idirafter"
+      echo "" > $out/nix-support/libcxx-cxxflags
+
+      # echo "-resource-dir=${llvm}/lib/clang/18" | tee -a $out/nix-support/cc-cflags
+      # echo "-isystem ${llvm}/lib/clang/18/include/cuda_wrappers" | tee -a $out/nix-support/cc-cflags
     '';
-    inherit version;
-    llvm-src = llvmSrc;
-  };
+  });
+
+  rocm-clang = clang;
 
-  rocmClangStdenv = overrideCC (
-    if useLibcxx then llvmPackagesRocm.libcxxStdenv else llvmPackagesRocm.stdenv
-  ) clang;
+  rocm-llvm = llvm;
+  rocm-merged-llvm = llvm;
+  # rocm-merged-llvm = symlinkJoin {
+  #   name = "rocm-merged-llvm";
+  #   paths = [
+  #     ()
+  #   ];
+  # };
+
+  rocmClangStdenv = overrideCC stdenv clang;
 
-  # Projects
   openmp =
-    (llvmPackagesRocm.openmp.override {
-      stdenv = rocmClangStdenv;
-      # FIXME: this is wrong for cross builds
-      llvm = rocm-merged-llvm;
-      targetLlvm = rocm-merged-llvm;
-      clang-unwrapped = clang;
-    }).overrideAttrs
-      (old: {
-        disallowedReferences = (old.disallowedReferences or [ ]) ++ disallowedRefsForToolchain;
-        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ removeReferencesTo ];
-        cmakeFlags =
-          old.cmakeFlags
-          ++ [
-            "-DDEVICELIBS_ROOT=${rocm-device-libs.src}"
+    rocmClangStdenv.mkDerivation (finalAttrs: {
+      pname = "rocm-openmp";
+      version = "6.3.1";
+
+      outputs = [ "out" ];
+
+      src = llvmSrc;
+
+      sourceRoot = "${finalAttrs.src.name}/openmp";
+
+      nativeBuildInputs = [
+        pkg-config
+        cmake
+        ninja
+        git
+        (python3Packages.python.withPackages (p: [ p.setuptools ]))
+        perl
+        rocm-device-libs
+      ];
+
+      buildInputs = [
+        clr
+        rocm-runtime
+        libxml2
+        libxcrypt
+        libffi
+        mpfr
+        rocm-llvm
+      ];
+
+      postPatch = ''
+        substituteInPlace libomptarget/CMakeLists.txt \
+          --replace-fail "find_program(CLANG_TOOL clang PATHS \''${LLVM_TOOLS_BINARY_DIR} NO_DEFAULT_PATH)" \
+                         "find_program(CLANG_TOOL clang PATHS ${clr.hipClangPath} NO_DEFAULT_PATH)"
+      '';
+
+      hardeningDisable = [ "all" ];
+
+      passthru = {
+        updateScript = rocmUpdateScript {
+          name = finalAttrs.pname;
+          owner = finalAttrs.src.owner;
+          repo = finalAttrs.src.repo;
+        };
+      };
+
+      meta = with lib; {
+        description = "ROCm fork of the LLVM compiler infrastructure";
+        homepage = "https://github.com/ROCm/llvm-project";
+        license = with licenses; [ ncsa ];
+        maintainers =
+          with maintainers;
+          [
+            acowley
+            lovesegfault
           ]
-          ++ lib.optionals addGccLtoCmakeFlags [
-            "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"
-            "-DCMAKE_RANLIB=${gcc-unwrapped}/bin/gcc-ranlib"
-          ];
-        env.LLVM = "${rocm-merged-llvm}";
-        env.LLVM_DIR = "${rocm-merged-llvm}";
-        env.CCC_OVERRIDE_OPTIONS = "+-v";
-        buildInputs = old.buildInputs ++ [
-          rocm-device-libs
-          rocm-runtime
-          zlib
-          zstd
-          libxml2
-          libffi
-        ];
-      });
+          ++ teams.rocm.members;
+        platforms = platforms.linux;
+        broken = versionAtLeast finalAttrs.version "7.0.0";
+      };
+    });
 }
diff --git a/pkgs/development/rocm-modules/6/llvm/fix-gcc14-libstdc++-detection.diff b/pkgs/development/rocm-modules/6/llvm/fix-gcc14-libstdc++-detection.diff
new file mode 100644
index 000000000000..807fa3668afa
--- /dev/null
+++ b/pkgs/development/rocm-modules/6/llvm/fix-gcc14-libstdc++-detection.diff
@@ -0,0 +1,16 @@
+diff --git a/clang/lib/Driver/ToolChains/Gnu.cpp b/clang/lib/Driver/ToolChains/Gnu.cpp
+index e5db1b2f1..b9dacf655 100644
+--- a/clang/lib/Driver/ToolChains/Gnu.cpp
++++ b/clang/lib/Driver/ToolChains/Gnu.cpp
+@@ -3410,6 +3410,11 @@ bool Generic_GCC::addGCCLibStdCxxIncludePaths(
+                                CC1Args))
+     return true;
+ 
++  if (addLibStdCXXIncludePaths(LibDir.str() + "/../include/c++/" + "@HARDCODE_VERSION@",
++                               TripleStr, Multilib.includeSuffix(), DriverArgs,
++                               CC1Args))
++    return true;
++
+   // Otherwise, fall back on a bunch of options which don't use multiarch
+   // layouts for simplicity.
+   const std::string LibStdCXXIncludePathCandidates[] = {
diff --git a/pkgs/development/rocm-modules/6/rocm-comgr/default.nix b/pkgs/development/rocm-modules/6/rocm-comgr/default.nix
index 64f4f8505311..675567eb777d 100644
--- a/pkgs/development/rocm-modules/6/rocm-comgr/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-comgr/default.nix
@@ -4,7 +4,7 @@
   fetchpatch,
   cmake,
   python3,
-  rocm-merged-llvm,
+  rocm-llvm,
   rocm-device-libs,
   zlib,
   zstd,
@@ -23,8 +23,8 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-comgr";
   # In-tree with ROCm LLVM
-  inherit (rocm-merged-llvm) version;
-  src = rocm-merged-llvm.llvm-src;
+  inherit (rocm-llvm) version;
+  src = rocm-llvm.src;
 
   sourceRoot = "${finalAttrs.src.name}/amd/comgr";
 
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     zlib
     zstd
-    rocm-merged-llvm
+    rocm-llvm
   ];
 
   cmakeFlags = [
diff --git a/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix b/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix
index 81d2ab54e069..cae4c4a3bfdd 100644
--- a/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix
@@ -7,7 +7,7 @@
   zlib,
   zstd,
   ncurses,
-  rocm-merged-llvm,
+  rocm-llvm,
   python3,
 }:
 
@@ -23,8 +23,8 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-device-libs";
   # In-tree with ROCm LLVM
-  inherit (rocm-merged-llvm) version;
-  src = rocm-merged-llvm.llvm-src;
+  inherit (rocm-llvm) version;
+  src = rocm-llvm.src;
 
   postPatch = ''
     cd amd/device-libs
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     zstd
     ncurses
-    rocm-merged-llvm
+    rocm-llvm
   ];
 
   cmakeFlags = [
diff --git a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
index bfccdd0c2a97..00218d17a24e 100644
--- a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
@@ -14,7 +14,7 @@
   numactl,
   valgrind,
   libxml2,
-  rocm-merged-llvm,
+  rocm-llvm,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     xxd
-    rocm-merged-llvm
+    rocm-llvm
   ];
 
   buildInputs = [
