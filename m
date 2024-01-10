From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/34] cudaPackages.saxpy: attempt manually setting flags for cross
Date: Wed, 10 Jan 2024 02:37:15 +0000
Message-ID: <279952.patch.b43bf06bf052@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/b43bf06bf052f326636df3f27415b14190461040
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/cuda/overrides.nix           |   4 +-
 .../cuda-modules/saxpy/default.nix            | 119 ++++++++++++++++--
 2 files changed, 110 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index f0bcc8cbdd1e..fe902e68f400 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -212,7 +212,7 @@ filterAndCreateOverrides {
           EOF
         '';
 
-      propagatedNativeBuildInputs = (prevAttrs.propagatedNativeBuildInputs or [ ]) ++ [ cc ];
+      # propagatedNativeBuildInputs = (prevAttrs.propagatedNativeBuildInputs or [ ]) ++ [ cc ];
 
       # NOTE(@connorbaker):
       # Though it might seem odd or counter-intuitive to add the setup hook to `propagatedBuildInputs` instead of
@@ -220,7 +220,7 @@ filterAndCreateOverrides {
       # `propagatedNativeBuildInputs`, it stops being propagated to downstream packages during their build because
       # setup hooks in `propagatedNativeBuildInputs` are not designed to affect the runtime or build environment of
       # dependencies; they are only meant to affect the build environment of the package that directly includes them.
-      propagatedBuildInputs = (prevAttrs.propagatedBuildInputs or [ ]) ++ [ setupCudaHook ];
+      # propagatedBuildInputs = (prevAttrs.propagatedBuildInputs or [ ]) ++ [ setupCudaHook ];
 
       postInstall =
         (prevAttrs.postInstall or "")
diff --git a/pkgs/development/cuda-modules/saxpy/default.nix b/pkgs/development/cuda-modules/saxpy/default.nix
index 158b4cf846cc..b457ee34b058 100644
--- a/pkgs/development/cuda-modules/saxpy/default.nix
+++ b/pkgs/development/cuda-modules/saxpy/default.nix
@@ -30,17 +30,114 @@ backendStdenv.mkDerivation {
       cmake
       autoAddDriverRunpath
     ]
-    ++ lib.optionals (cudaOlder "11.4") [cudatoolkit]
-    ++ lib.optionals (cudaAtLeast "11.4") [cuda_nvcc];
-
-  buildInputs =
-    lib.optionals (cudaOlder "11.4") [cudatoolkit]
-    ++ lib.optionals (cudaAtLeast "11.4") [
-      cuda_cudart
-      libcublas.dev
-      libcublas.lib
-    ]
-    ++ lib.optionals (cudaAtLeast "12.0") [cuda_cccl];
+    ++ lib.optionals (cudaOlder "11.4") [ cudatoolkit ]
+    ++ lib.optionals (cudaAtLeast "11.4") [ cuda_nvcc ];
+
+  # buildInputs =
+  #   lib.optionals (cudaOlder "11.4") [ cudatoolkit ]
+  #   ++ lib.optionals (cudaAtLeast "11.4") [
+  #     cuda_cudart
+  #     libcublas
+  #     # libcublas.dev
+  #     # libcublas.lib
+  #   ]
+  #   ++ lib.optionals (cudaAtLeast "12.0") [ cuda_cccl ];
+
+  # TODO: CMake tells us CUDA_HOST_COMPILER is an unused variable; CMAKE_CUDA_HOST_COMPILER is used and we can set it.
+  # TODO: CMake tells us CUDAToolkit_INCLUDE_DIR is an unused variable; CUDAToolkit_INCLUDE_DIRS is used and we can set it.
+  # TODO: What is the difference between CUDA_CUDA_COMPILER and CMAKE_CUDA_HOST_COMPILER, or CUDACXX and CUDAHOSTCXX?
+  # TODO: The CUDA compiler source identification process used by CMake requires building and running a test program. This is not possible in a cross-compilation environment. We can use CMAKE_CUDA_FLAGS_INIT to get around it.
+  # TODO: Why aren't any of these correctly configured by the environment?
+  # TODO: See whether CUDAToolkit_INCLUDE_DIR etc is necessary, or just the LIBRARY_PATH and LD_LIBRARY_PATH.
+  # TODO: /nix/store/j2y057vz3i19yh4zjsan1s3q256q15rd-binutils-2.41/bin/ld: /nix/store/gh1azxmwdisz1q92h1hw20w9l72gwza7-libcublas-aarch64-unknown-linux-gnu-12.2.5.6-lib/lib/libcublas.so: error adding symbols: file in wrong format
+  preConfigure =
+    let
+      inherit (backendStdenv.__spliced.buildHost) cc;
+      ccFullPath = "${cc}/bin/${cc.targetPrefix}c++";
+      ccRoot = "${cc}";
+      nvccBuildHost = cuda_nvcc.__spliced.buildHost;
+      cudartBuildHost = cuda_cudart.__spliced.buildHost;
+
+      cudartHostTarget = cuda_cudart.__spliced.hostTarget;
+      ccclHostTarget = cuda_cccl.__spliced.hostTarget;
+      libcublasHostTarget = libcublas.__spliced.hostTarget;
+    in
+    # Working (until linker error)
+    # export NVCC_PREPEND_FLAGS+=" -I${cudartHostTarget}/include -I${ccclHostTarget}/include -L${cudartHostTarget}/lib -L${ccclHostTarget}/lib"
+    # export LIBRARY_PATH+="${cudartHostTarget}/lib"
+    # export LD_LIBRARY_PATH+="${cudartHostTarget}/lib"
+    # export CPATH="$CUDAToolkit_INCLUDE_DIRS"
+    #
+    # Ripped from setup-cuda-hook::setupCUDAToolkitCompilers, added logging
+    ''
+      # Name function never needs to have return value checked.
+      # shellcheck disable=SC2155
+
+      for path in "${cudartHostTarget}" "${ccclHostTarget}" "${libcublasHostTarget}" "${nvccBuildHost}"; do
+        if [[ -d "$path" ]]; then
+          echo "Adding $path to CUDAToolkit search path"
+          addToSearchPathWithCustomDelimiter ";" CUDAToolkit_ROOT "$path"
+          echo "CUDAToolkit_ROOT is now $CUDAToolkit_ROOT"
+        else
+          echo "Skipping $path as it is not a directory"
+        fi
+
+        if [[ -d "$path/include" ]]; then
+          echo "Adding $path/include to CUDAToolkit search path"
+          addToSearchPathWithCustomDelimiter ";" CUDAToolkit_INCLUDE_DIRS "$path/include"
+          echo "CUDAToolkit_INCLUDE_DIRS is now $CUDAToolkit_INCLUDE_DIRS"
+        else
+          echo "Skipping $path/include as it is not a directory"
+        fi
+      done
+
+      export cmakeFlagsArray+=(
+        -DCUDAToolkit_INCLUDE_DIRS="''${CUDAToolkit_INCLUDE_DIRS:-}"
+        -DCUDAToolkit_ROOT="''${CUDAToolkit_ROOT:-}"
+      )
+    ''
+    # Try to export the include dirs to CPATH, replacing the semicolons with colons
+    + ''
+      export CPATH="''${CUDAToolkit_INCLUDE_DIRS//;/:}"
+      echo "CPATH is now $CPATH"
+    ''
+    # Ripped from setup-cuda-hook::setupCUDAToolkitCompilers
+    + ''
+      # Point NVCC at a compatible compiler
+
+      # For CMake-based projects:
+      # https://cmake.org/cmake/help/latest/module/FindCUDA.html#input-variables
+      # https://cmake.org/cmake/help/latest/envvar/CUDAHOSTCXX.html
+      # https://cmake.org/cmake/help/latest/variable/CMAKE_CUDA_HOST_COMPILER.html
+
+      export cmakeFlagsArray+=(
+        -DCMAKE_CUDA_HOST_COMPILER="${ccFullPath}"
+      )
+
+      # For non-CMake projects:
+      # We prepend --compiler-bindir to nvcc flags.
+      # Downstream packages can override these, because NVCC
+      # uses the last --compiler-bindir it gets on the command line.
+      # FIXME: this results in "incompatible redefinition" warnings.
+      # https://docs.nvidia.com/cuda/cuda-compiler-driver-nvcc/index.html#compiler-bindir-directory-ccbin
+      export CUDAHOSTCXX="${ccFullPath}"
+
+      export NVCC_PREPEND_FLAGS+=" --compiler-bindir=${ccRoot}/bin"
+
+      # NOTE: We set -Xfatbin=-compress-all, which reduces the size of the compiled
+      # binaries. If binaries grow over 2GB, they will fail to link. This is a problem for us, as
+      # the default set of CUDA capabilities we build can regularly cause this to occur (for
+      # example, with Magma).
+      #
+      # @SomeoneSerge: original comment was made by @ConnorBaker in .../cudatoolkit/common.nix
+      export NVCC_PREPEND_FLAGS+=" -Xfatbin=-compress-all"
+    ''
+    # Try to get around compiler initialization via CMAKE_CUDA_FLAGS_INIT
+    + ''
+      export cmakeFlagsArray+=(
+        -DCMAKE_CUDA_FLAGS_INIT="-L${cudartBuildHost}/lib -I${cudartBuildHost}/include"
+      )
+    '';
 
   cmakeFlags = [
     (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" (
