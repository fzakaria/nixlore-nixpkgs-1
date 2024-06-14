From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] python3Packages.torch: use inherit keyword to reduce duplication
Date: Fri, 14 Jun 2024 03:48:14 +0000
Message-ID: <319711.patch.66d527f51dda@nixpkgs.nixlore.dev>
In-Reply-To: <319711@nixpkgs.nixlore.dev>
References: <319711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319711/commits/66d527f51ddae7b7ea0b11ca68393d9aba87b757
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch/default.nix          | 184 ++++++++++--------
 1 file changed, 101 insertions(+), 83 deletions(-)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index f10c0c4a93b1..10cb35afee04 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -86,12 +86,32 @@
 }:
 
 let
-  inherit (lib)
-    attrsets
-    lists
-    strings
-    trivial
+  inherit (lib.attrsets) optionalAttrs;
+  inherit (lib.lists)
+    intersectLists
+    map
+    optionals
+    subtractLists
     ;
+  inherit (lib.meta) getExe';
+  inherit (lib.strings)
+    concatStringsSep
+    optionalString
+    replaceChars
+    versionAtLeast
+    versionOlder
+    ;
+  inherit (lib.trivial) id throwIf;
+  inherit (lib.versions) major majorMinor;
+
+  inherit (stdenv)
+    cc
+    isDarwin
+    isLinux
+    isx86_64
+    ;
+  inherit (stdenv.hostPlatform) darwinSdkVersion;
+
   inherit (cudaPackages) cudaFlags nccl;
 
   rocmPackages = rocmPackages_5;
@@ -120,7 +140,7 @@ let
         "9.0"
         "9.0a"
       ];
-      ptx = lists.map (x: "${x}+PTX") real;
+      ptx = map (x: "${x}+PTX") real;
     in
     real ++ ptx;
 
@@ -129,19 +149,18 @@ let
   #   lists.subtractLists a b = b - a
 
   # For CUDA
-  supportedCudaCapabilities = lists.intersectLists cudaFlags.cudaCapabilities supportedTorchCudaCapabilities;
-  unsupportedCudaCapabilities = lists.subtractLists supportedCudaCapabilities cudaFlags.cudaCapabilities;
+  supportedCudaCapabilities = intersectLists cudaFlags.cudaCapabilities supportedTorchCudaCapabilities;
+  unsupportedCudaCapabilities = subtractLists supportedCudaCapabilities cudaFlags.cudaCapabilities;
 
   # Use trivial.warnIf to print a warning if any unsupported GPU targets are specified.
   gpuArchWarner =
     supported: unsupported:
-    trivial.throwIf (supported == [ ]) (
-      "No supported GPU targets specified. Requested GPU targets: "
-      + strings.concatStringsSep ", " unsupported
+    throwIf (supported == [ ]) (
+      "No supported GPU targets specified. Requested GPU targets: " + concatStringsSep ", " unsupported
     ) supported;
 
   # Create the gpuTargetString.
-  gpuTargetString = strings.concatStringsSep ";" (
+  gpuTargetString = concatStringsSep ";" (
     if gpuTargets != [ ] then
       # If gpuTargets is specified, it always takes priority.
       gpuTargets
@@ -192,9 +211,8 @@ let
 
   brokenConditions =
     # All of these predicates have a `cudaSupport &&` prefix, so we factor it out.
-    attrsets.optionalAttrs cudaSupport (
+    optionalAttrs cudaSupport (
       let
-        inherit (lib.versions) majorMinor;
         inherit (cudaPackages) cudaMajorMinorVersion;
         cudnnMajorMinorVersion = majorMinor cudnn.version;
         isCuda11_8 = cudaMajorMinorVersion == "11.8";
@@ -204,7 +222,7 @@ let
       in
       {
         "CUDA and ROCm are mutually exclusive" = rocmSupport;
-        "CUDA is not targeting Linux" = !stdenv.isLinux;
+        "CUDA is not targeting Linux" = !isLinux;
 
         # NOTE: Make sure to update python-packages.nix when updating Torch to a new version!
         "Unsupported CUDA version" = !(isCuda11_8 || isCuda12_1);
@@ -213,7 +231,7 @@ let
       }
     )
     # All of these predicates have a `rocmSupport &&` prefix, so we factor it out.
-    // attrsets.optionalAttrs rocmSupport {
+    // optionalAttrs rocmSupport {
       "Rocm support is currently broken because `rocmPackages.hipblaslt` is unpackaged. (2024-06-09)" =
         true;
     };
@@ -243,8 +261,8 @@ buildPythonPackage rec {
   };
 
   patches =
-    lib.optionals cudaSupport [ ./fix-cmake-cuda-toolkit.patch ]
-    ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
+    optionals cudaSupport [ ./fix-cmake-cuda-toolkit.patch ]
+    ++ optionals (isDarwin && isx86_64) [
       # pthreadpool added support for Grand Central Dispatch in April
       # 2020. However, this relies on functionality (DISPATCH_APPLY_AUTO)
       # that is available starting with macOS 10.13. However, our current
@@ -252,14 +270,14 @@ buildPythonPackage rec {
       # pthread support.
       ./pthreadpool-disable-gcd.diff
     ]
-    ++ lib.optionals stdenv.isLinux [
+    ++ optionals isLinux [
       # Propagate CUPTI to Kineto by overriding the search path with environment variables.
       # https://github.com/pytorch/pytorch/pull/108847
       ./pytorch-pr-108847.patch
     ];
 
   postPatch =
-    lib.optionalString rocmSupport ''
+    optionalString rocmSupport ''
       # https://github.com/facebookincubator/gloo/pull/297
       substituteInPlace third_party/gloo/cmake/Hipify.cmake \
         --replace-fail "\''${HIPIFY_COMMAND}" "python \''${HIPIFY_COMMAND}"
@@ -279,10 +297,12 @@ buildPythonPackage rec {
       # Strangely, this is never set in cmake
       substituteInPlace cmake/public/LoadHIP.cmake \
         --replace-fail "set(ROCM_PATH \$ENV{ROCM_PATH})" \
-          "set(ROCM_PATH \$ENV{ROCM_PATH})''\nset(ROCM_VERSION ${lib.concatStrings (lib.intersperse "0" (lib.splitVersion rocmPackages.clr.version))})"
+          "set(ROCM_PATH \$ENV{ROCM_PATH})''\nset(ROCM_VERSION ${
+            replaceChars [ "." ] [ "0" ] rocmPackages.clr.version
+          })"
     ''
     # Detection of NCCL version doesn't work particularly well when using the static binary.
-    + lib.optionalString cudaSupport ''
+    + optionalString cudaSupport ''
       substituteInPlace cmake/Modules/FindNCCL.cmake \
         --replace-fail \
           'message(FATAL_ERROR "Found NCCL header version and library version' \
@@ -290,35 +310,35 @@ buildPythonPackage rec {
     ''
     # Remove PyTorch's FindCUDAToolkit.cmake and to use CMake's default.
     # We do not remove the entirety of cmake/Modules_CUDA_fix because we need FindCUDNN.cmake.
-    + lib.optionalString cudaSupport ''
+    + optionalString cudaSupport ''
       rm cmake/Modules/FindCUDAToolkit.cmake
       rm -rf cmake/Modules_CUDA_fix/{upstream,FindCUDA.cmake}
     ''
     # error: no member named 'aligned_alloc' in the global namespace; did you mean simply 'aligned_alloc'
     # This lib overrided aligned_alloc hence the error message. Tltr: his function is linkable but not in header.
-    +
-      lib.optionalString (stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "11.0")
-        ''
-          substituteInPlace third_party/pocketfft/pocketfft_hdronly.h --replace-fail '#if (__cplusplus >= 201703L) && (!defined(__MINGW32__)) && (!defined(_MSC_VER))
-          inline void *aligned_alloc(size_t align, size_t size)' '#if 0
-          inline void *aligned_alloc(size_t align, size_t size)'
-        '';
+    + optionalString (isDarwin && versionOlder darwinSdkVersion "11.0") ''
+      substituteInPlace third_party/pocketfft/pocketfft_hdronly.h --replace-fail \
+      '#if (__cplusplus >= 201703L) && (!defined(__MINGW32__)) && (!defined(_MSC_VER))
+      inline void *aligned_alloc(size_t align, size_t size)' \
+      '#if 0
+      inline void *aligned_alloc(size_t align, size_t size)'
+    '';
 
   # NOTE(@connorbaker): Though we do not disable Gloo or MPI when building with CUDA support, caution should be taken
   # when using the different backends. Gloo's GPU support isn't great, and MPI and CUDA can't be used at the same time
   # without extreme care to ensure they don't lock each other out of shared resources.
   # For more, see https://github.com/open-mpi/ompi/issues/7733#issuecomment-629806195.
   preConfigure =
-    lib.optionalString cudaSupport ''
+    optionalString cudaSupport ''
       export TORCH_CUDA_ARCH_LIST="${gpuTargetString}"
       export CUPTI_INCLUDE_DIR=${cudaPackages.cuda_cupti.dev}/include
       export CUPTI_LIBRARY_DIR=${cudaPackages.cuda_cupti.lib}/lib
     ''
-    + lib.optionalString (cudaSupport && cudnn != null) ''
+    + optionalString (cudaSupport && cudnn != null) ''
       export CUDNN_INCLUDE_DIR=${cudnn.dev}/include
       export CUDNN_LIB_DIR=${cudnn.lib}/lib
     ''
-    + lib.optionalString rocmSupport ''
+    + optionalString rocmSupport ''
       export ROCM_PATH=${rocmtoolkit_joined}
       export ROCM_SOURCE_DIR=${rocmtoolkit_joined}
       export PYTORCH_ROCM_ARCH="${gpuTargetString}"
@@ -354,7 +374,7 @@ buildPythonPackage rec {
   preBuild = ''
     export MAX_JOBS=$NIX_BUILD_CORES
     ${python.pythonOnBuildForHost.interpreter} setup.py build --cmake-only
-    ${cmake}/bin/cmake build
+    ${getExe' cmake "cmake"} build
   '';
 
   preFixup = ''
@@ -393,28 +413,26 @@ buildPythonPackage rec {
   # https://github.com/pytorch/pytorch/blob/v1.11.0/setup.py#L17
   env.NIX_CFLAGS_COMPILE = toString (
     (
-      lib.optionals (blas.implementation == "mkl") [ "-Wno-error=array-bounds" ]
+      optionals (blas.implementation == "mkl") [ "-Wno-error=array-bounds" ]
       # Suppress gcc regression: avx512 math function raises uninitialized variable warning
       # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=105593
       # See also: Fails to compile with GCC 12.1.0 https://github.com/pytorch/pytorch/issues/77939
-      ++ lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12.0.0") [
+      ++ optionals (cc.isGNU && versionAtLeast cc.version "12.0.0") [
         "-Wno-error=maybe-uninitialized"
         "-Wno-error=uninitialized"
       ]
       # Since pytorch 2.0:
       # gcc-12.2.0/include/c++/12.2.0/bits/new_allocator.h:158:33: error: ‘void operator delete(void*, std::size_t)’
       # ... called on pointer ‘<unknown>’ with nonzero offset [1, 9223372036854775800] [-Werror=free-nonheap-object]
-      ++ lib.optionals (stdenv.cc.isGNU && lib.versions.major stdenv.cc.version == "12") [
-        "-Wno-error=free-nonheap-object"
-      ]
+      ++ optionals (cc.isGNU && major cc.version == "12") [ "-Wno-error=free-nonheap-object" ]
       # .../source/torch/csrc/autograd/generated/python_functions_0.cpp:85:3:
       # error: cast from ... to ... converts to incompatible function type [-Werror,-Wcast-function-type-strict]
-      ++ lib.optionals (stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.version "16") [
+      ++ optionals (cc.isClang && versionAtLeast cc.version "16") [
         "-Wno-error=cast-function-type-strict"
         # Suppresses the most spammy warnings.
         # This is mainly to fix https://github.com/NixOS/nixpkgs/issues/266895.
       ]
-      ++ lib.optionals rocmSupport [
+      ++ optionals rocmSupport [
         "-Wno-#warnings"
         "-Wno-cpp"
         "-Wno-unknown-warning-option"
@@ -430,7 +448,7 @@ buildPythonPackage rec {
         "-Wno-free-nonheap-object"
         "-Wno-unused-result"
       ]
-      ++ lib.optionals stdenv.cc.isGNU [
+      ++ optionals cc.isGNU [
         "-Wno-maybe-uninitialized"
         "-Wno-stringop-overflow"
       ]
@@ -446,21 +464,21 @@ buildPythonPackage rec {
       pythonRelaxDepsHook
       removeReferencesTo
     ]
-    ++ lib.optionals cudaSupport (
+    ++ optionals cudaSupport (
       with cudaPackages;
       [
         autoAddDriverRunpath
         cuda_nvcc
       ]
     )
-    ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
+    ++ optionals rocmSupport [ rocmtoolkit_joined ];
 
   buildInputs =
     [
       blas
       blas.provider
     ]
-    ++ lib.optionals cudaSupport (
+    ++ optionals cudaSupport (
       with cudaPackages;
       [
         cuda_cccl.dev # <thrust/*>
@@ -486,32 +504,32 @@ buildPythonPackage rec {
         libcusparse.dev
         libcusparse.lib
       ]
-      ++ lists.optionals (cudnn != null) [
+      ++ optionals (cudnn != null) [
         cudnn.dev
         cudnn.lib
       ]
-      ++ lists.optionals useSystemNccl [
+      ++ optionals useSystemNccl [
         # Some platforms do not support NCCL (i.e., Jetson)
         nccl.dev # Provides nccl.h AND a static copy of NCCL!
       ]
-      ++ lists.optionals (strings.versionOlder cudaVersion "11.8") [
+      ++ optionals (versionOlder cudaVersion "11.8") [
         cuda_nvprof.dev # <cuda_profiler_api.h>
       ]
-      ++ lists.optionals (strings.versionAtLeast cudaVersion "11.8") [
+      ++ optionals (versionAtLeast cudaVersion "11.8") [
         cuda_profiler_api.dev # <cuda_profiler_api.h>
       ]
     )
-    ++ lib.optionals rocmSupport [ rocmPackages.llvm.openmp ]
-    ++ lib.optionals (cudaSupport || rocmSupport) [ effectiveMagma ]
-    ++ lib.optionals stdenv.isLinux [ numactl ]
-    ++ lib.optionals stdenv.isDarwin [
+    ++ optionals rocmSupport [ rocmPackages.llvm.openmp ]
+    ++ optionals (cudaSupport || rocmSupport) [ effectiveMagma ]
+    ++ optionals isLinux [ numactl ]
+    ++ optionals isDarwin [
       Accelerate
       CoreServices
       libobjc
     ]
-    ++ lib.optionals tritonSupport [ openai-triton ]
-    ++ lib.optionals MPISupport [ mpi ]
-    ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
+    ++ optionals tritonSupport [ openai-triton ]
+    ++ optionals MPISupport [ mpi ]
+    ++ optionals rocmSupport [ rocmtoolkit_joined ];
 
   dependencies = [
     astunparse
@@ -537,10 +555,10 @@ buildPythonPackage rec {
 
     # torch/csrc requires `pybind11` at runtime
     pybind11
-  ] ++ lib.optionals tritonSupport [ openai-triton ];
+  ] ++ optionals tritonSupport [ openai-triton ];
 
   propagatedCxxBuildInputs =
-    [ ] ++ lib.optionals MPISupport [ mpi ] ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
+    [ ] ++ optionals MPISupport [ mpi ] ++ optionals rocmSupport [ rocmtoolkit_joined ];
 
   # Tests take a long time and may be flaky, so just sanity-check imports
   doCheck = false;
@@ -553,24 +571,21 @@ buildPythonPackage rec {
     psutil
   ];
 
-  checkPhase =
-    with lib.versions;
-    with lib.strings;
-    concatStringsSep " " [
-      "runHook preCheck"
-      "${python.interpreter} test/run_test.py"
-      "--exclude"
-      (concatStringsSep " " [
-        "utils" # utils requires git, which is not allowed in the check phase
-
-        # "dataloader" # psutils correctly finds and triggers multiprocessing, but is too sandboxed to run -- resulting in numerous errors
-        # ^^^^^^^^^^^^ NOTE: while test_dataloader does return errors, these are acceptable errors and do not interfere with the build
-
-        # tensorboard has acceptable failures for pytorch 1.3.x due to dependencies on tensorboard-plugins
-        (optionalString (majorMinor version == "1.3") "tensorboard")
-      ])
-      "runHook postCheck"
-    ];
+  checkPhase = concatStringsSep " " [
+    "runHook preCheck"
+    "${python.interpreter} test/run_test.py"
+    "--exclude"
+    (concatStringsSep " " [
+      "utils" # utils requires git, which is not allowed in the check phase
+
+      # "dataloader" # psutils correctly finds and triggers multiprocessing, but is too sandboxed to run -- resulting in numerous errors
+      # ^^^^^^^^^^^^ NOTE: while test_dataloader does return errors, these are acceptable errors and do not interfere with the build
+
+      # tensorboard has acceptable failures for pytorch 1.3.x due to dependencies on tensorboard-plugins
+      (optionalString (majorMinor version == "1.3") "tensorboard")
+    ])
+    "runHook postCheck"
+  ];
 
   pythonRemoveDeps = [
     # In our dist-info the name is just "triton"
@@ -579,7 +594,10 @@ buildPythonPackage rec {
 
   postInstall =
     ''
-      find "$out/${python.sitePackages}/torch/include" "$out/${python.sitePackages}/torch/lib" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
+      find \
+        "$out/${python.sitePackages}/torch/include" \
+        "$out/${python.sitePackages}/torch/lib" \
+        -type f -exec remove-references-to -t ${cc} '{}' +
 
       mkdir $dev
       cp -r $out/${python.sitePackages}/torch/include $dev/include
@@ -598,7 +616,7 @@ buildPythonPackage rec {
       mv $out/${python.sitePackages}/torch/lib $lib/lib
       ln -s $lib/lib $out/${python.sitePackages}/torch/lib
     ''
-    + lib.optionalString rocmSupport ''
+    + optionalString rocmSupport ''
       substituteInPlace $dev/share/cmake/Tensorpipe/TensorpipeTargets-release.cmake \
         --replace-fail "\''${_IMPORT_PREFIX}/lib64" "$lib/lib"
 
@@ -611,7 +629,7 @@ buildPythonPackage rec {
       mkdir -p "$cxxdev/nix-support"
       printWords "''${propagatedCxxBuildInputs[@]}" >> "$cxxdev/nix-support/propagated-build-inputs"
     ''
-    + lib.optionalString stdenv.isDarwin ''
+    + optionalString isDarwin ''
       for f in $(ls $lib/lib/*.dylib); do
           install_name_tool -id $lib/lib/$(basename $f) $f || true
       done
@@ -630,8 +648,8 @@ buildPythonPackage rec {
   #
   # This is a quick hack to add `libnvrtc` to the runpath so that torch can find
   # it when it is needed at runtime.
-  extraRunpaths = lib.optionals cudaSupport [ "${cudaPackages.cuda_nvrtc.lib}/lib" ];
-  postPhases = lib.optionals stdenv.isLinux [ "postPatchelfPhase" ];
+  extraRunpaths = optionals cudaSupport [ "${cudaPackages.cuda_nvrtc.lib}/lib" ];
+  postPhases = optionals isLinux [ "postPatchelfPhase" ];
   postPatchelfPhase = ''
     while IFS= read -r -d $'\0' elf ; do
       for extra in $extraRunpaths ; do
@@ -672,7 +690,7 @@ buildPythonPackage rec {
       thoughtpolice
       tscholak
     ]; # tscholak esp. for darwin-related builds
-    platforms = with lib.platforms; linux ++ lib.optionals (!cudaSupport && !rocmSupport) darwin;
-    broken = builtins.any trivial.id (builtins.attrValues brokenConditions);
+    platforms = with lib.platforms; linux ++ optionals (!cudaSupport && !rocmSupport) darwin;
+    broken = builtins.any id (builtins.attrValues brokenConditions);
   };
 }
