From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/28] rocmPackages_6.rocblas: cleanup rocblas
Date: Sat, 22 Feb 2025 05:56:00 +0000
Message-ID: <384159.patch.cf3f4222ae9c@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/cf3f4222ae9c5da01f52ead0d08050bfc1141efe
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 .../rocm-modules/6/rocblas/default.nix        | 69 ++++++++-----------
 .../rocm-modules/6/tensile/default.nix        |  6 --
 2 files changed, 28 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix
index f4aa83eadcbb..7303dfbadf7e 100644
--- a/pkgs/development/rocm-modules/6/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/6/rocblas/default.nix
@@ -5,8 +5,10 @@
   fetchpatch,
   rocmUpdateScript,
   cmake,
+  pkg-config,
   rocm-cmake,
   clr,
+  rocm-llvm,
   python3,
   tensile,
   msgpack,
@@ -23,18 +25,13 @@
   rocm-smi,
   writeShellScriptBin,
   buildTensile ? true,
-  buildTests ? true,
+  buildTests ? false,
   buildBenchmarks ? true,
-  # https://github.com/ROCm/Tensile/issues/1757
-  # Allows gfx101* users to use rocBLAS normally.
-  # Turn the below two values to `true` after the fix has been cherry-picked
-  # into a release. Just backporting that single fix is not enough because it
-  # depends on some previous commits.
   tensileSepArch ? true,
   tensileLazyLib ? true,
   # TODO: ideally this can be turned off depending on `gpuTargets` as hipBLASLt
   # only supports a small number of targets.
-  withHipBlasLt ? true,
+  withHipBlasLt ? false,
   # `gfx940`, `gfx941` are not present in this list because they are early
   # engineering samples, and all final MI300 hardware are `gfx942`:
   # https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2032791130
@@ -81,13 +78,10 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs =
     [
       cmake
+      pkg-config
       # no ninja, it buffers console output and nix times out long periods of no output
       rocm-cmake
-      clr
       git
-      (writeShellScriptBin "amdclang++" ''
-        exec clang++ "$@"
-      '')
     ]
     ++ lib.optionals buildTensile [
       tensile
@@ -97,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       python3
       hipblas-common
+      clr
     ]
     ++ lib.optionals withHipBlasLt [
       hipblaslt
@@ -121,30 +116,22 @@ stdenv.mkDerivation (finalAttrs: {
       python3Packages.pyyaml
     ];
 
-  dontStrip = true;
-  env.CXXFLAGS =
-    "-O3 -DNDEBUG -I${hipblas-common}/include"
-    + lib.optionalString (buildTests || buildBenchmarks) " -I${amd-blis}/include/blis";
-  # Fails to link tests if we don't add amd-blis libs
-  env.LDFLAGS = lib.optionalString (
-    buildTests || buildBenchmarks
-  ) "-Wl,--as-needed -L${amd-blis}/lib -lblis-mt -lcblas";
-  env.TENSILE_ROCM_ASSEMBLER_PATH = "${stdenv.cc}/bin/clang++";
+  env.TENSILE_ROCM_ASSEMBLER_PATH = "${clr.hipClangPath}/clang++";
+  env.TENSILE_ROCM_OFFLOAD_BUNDLER_PATH = "${rocm-llvm}/bin/clang-offload-bundler";
+
+  hardeningDisable = [ "zerocallusedregs" "stackprotector" ];
 
   cmakeFlags =
     [
-      "-DCMAKE_BUILD_TYPE=Release"
-      # "-DCMAKE_INTERPROCEDURAL_OPTIMIZATION=ON"
-      "-DCMAKE_VERBOSE_MAKEFILE=ON"
+      (lib.cmakeFeature "CMAKE_CXX_COMPILER" "${clr.hipClangPath}/clang++")
+      (lib.cmakeBool "CMAKE_VERBOSE_MAKEFILE" true)
       (lib.cmakeFeature "CMAKE_EXECUTE_PROCESS_COMMAND_ECHO" "STDERR")
-      "-DCMAKE_Fortran_COMPILER=${lib.getBin gfortran}/bin/gfortran"
-      "-DCMAKE_Fortran_COMPILER_AR=${lib.getBin gfortran}/bin/ar"
-      "-DCMAKE_Fortran_COMPILER_RANLIB=${lib.getBin gfortran}/bin/ranlib"
+      # "-DCMAKE_Fortran_COMPILER=${lib.getBin gfortran}/bin/gfortran"
+      # "-DCMAKE_Fortran_COMPILER_AR=${lib.getBin gfortran}/bin/ar"
+      # "-DCMAKE_Fortran_COMPILER_RANLIB=${lib.getBin gfortran}/bin/ranlib"
       # FIXME: AR and RANLIB might need passed `--plugin=$(gfortran --print-file-name=liblto_plugin.so)`
       (lib.cmakeFeature "python" "python3")
-      "-DSUPPORTED_TARGETS=${gpuTargets'}"
-      "-DAMDGPU_TARGETS=${gpuTargets'}"
-      "-DGPU_TARGETS=${gpuTargets'}"
+      (lib.cmakeFeature "AMDGPU_TARGETS" gpuTargets')
       (lib.cmakeBool "BUILD_WITH_TENSILE" buildTensile)
       (lib.cmakeBool "ROCM_SYMLINK_LIBS" false)
       (lib.cmakeFeature "ROCBLAS_TENSILE_LIBRARY_DIR" "lib/rocblas")
@@ -153,27 +140,22 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "BUILD_CLIENTS_BENCHMARKS" buildBenchmarks)
       (lib.cmakeBool "BUILD_CLIENTS_SAMPLES" buildBenchmarks)
       (lib.cmakeBool "BUILD_OFFLOAD_COMPRESS" true)
+      (lib.cmakeBool "LINK_BLIS" true)
       # Temporarily set variables to work around upstream CMakeLists issue
       # Can be removed once https://github.com/ROCm/rocm-cmake/issues/121 is fixed
-      "-DCMAKE_INSTALL_BINDIR=bin"
-      "-DCMAKE_INSTALL_INCLUDEDIR=include"
-      "-DCMAKE_INSTALL_LIBDIR=lib"
+      (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+      (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+      (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
     ]
     ++ lib.optionals buildTensile [
-      "-DCPACK_SET_DESTDIR=OFF"
-      "-DLINK_BLIS=ON"
-      "-DTensile_CODE_OBJECT_VERSION=default"
-      "-DTensile_LOGIC=asm_full"
-      "-DTensile_LIBRARY_FORMAT=msgpack"
+      (lib.cmakeFeature "Tensile_CODE_OBJECT_VERSION" "default")
+      (lib.cmakeFeature "Tensile_LOGIC" "asm_full")
+      (lib.cmakeFeature "Tensile_LIBRARY_FORMAT" "msgpack")
       (lib.cmakeBool "BUILD_WITH_PIP" false)
       (lib.cmakeBool "Tensile_SEPARATE_ARCHITECTURES" tensileSepArch)
       (lib.cmakeBool "Tensile_LAZY_LIBRARY_LOADING" tensileLazyLib)
     ];
 
-  preConfigure = ''
-    makeFlagsArray+=("-l$(nproc)")
-  '';
-
   passthru.amdgpu_targets = gpuTargets';
 
   patches = [
@@ -182,6 +164,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/GZGavinZhao/rocBLAS/commit/89b75ff9cc731f71f370fad90517395e117b03bb.patch";
       hash = "sha256-W/ohOOyNCcYYLOiQlPzsrTlNtCBdJpKVxO8s+4G7sjo=";
     })
+    (fetchpatch {
+      name = "find-blis-using-pkg-config.patch";
+      url = "https://github.com/GZGavinZhao/rocBLAS/commit/836c7ca03f5f8cbf3d50b146abd3d22366f6e3c7.patch";
+      hash = "sha256-cjSbVsMbzEPxoluQ4Du3KrAuFiYFFGHQyx15+UuWtQA=";
+    })
   ];
 
   # Pass $NIX_BUILD_CORES to Tensile
diff --git a/pkgs/development/rocm-modules/6/tensile/default.nix b/pkgs/development/rocm-modules/6/tensile/default.nix
index 3c95372afa0a..b9d7bc4377be 100644
--- a/pkgs/development/rocm-modules/6/tensile/default.nix
+++ b/pkgs/development/rocm-modules/6/tensile/default.nix
@@ -106,12 +106,6 @@ buildPythonPackage rec {
     ROCM_PATH = rocminfo;
   };
 
-  # TODO: remove this workaround once https://github.com/NixOS/nixpkgs/pull/323869
-  # does not cause issues anymore, or at least replace it with a better workaround
-  setupHook = writeText "setup-hook" ''
-    export TENSILE_ROCM_ASSEMBLER_PATH="${stdenv.cc.cc}/bin/clang++";
-  '';
-
   pythonImportsCheck = [ "Tensile" ];
 
   passthru.updateScript = rocmUpdateScript {
