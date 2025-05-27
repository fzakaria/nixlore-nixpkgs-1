From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] _cuda: introduce to organize CUDA package set backbone
Date: Tue, 27 May 2025 15:39:12 +0000
Message-ID: <411445.patch.c3fdb7a77c01@nixpkgs.nixlore.dev>
In-Reply-To: <411445@nixpkgs.nixlore.dev>
References: <411445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411445/commits/c3fdb7a77c0147481149df3636593bd4dfe96ae4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
(cherry picked from commit 688e14d21a38135270544bfdfcc793d25dea2802)
---
 doc/languages-frameworks/cuda.section.md      |   4 +-
 .../cuda-modules/_cuda/db/bootstrap/cuda.nix  | 299 ++++++++++++++
 .../_cuda/db/bootstrap/default.nix            |  30 ++
 .../cuda-modules/_cuda/db/bootstrap/nvcc.nix  | 268 ++++++++++++
 .../_cuda/db/bootstrap/redist.nix             |  56 +++
 .../cuda-modules/_cuda/db/default.nix         |  65 +++
 .../cuda-modules/_cuda/default.nix            |  30 ++
 .../cuda-modules/_cuda/fixups/cuda_compat.nix |  12 +
 .../cuda-modules/_cuda/fixups/cuda_cudart.nix |  38 ++
 .../_cuda/fixups/cuda_demo_suite.nix          |  18 +
 .../cuda-modules/_cuda/fixups/cuda_gdb.nix    |  38 ++
 .../cuda-modules/_cuda/fixups/cuda_nvcc.nix   |  72 ++++
 .../cuda-modules/_cuda/fixups/cuda_nvprof.nix |   1 +
 .../_cuda/fixups/cuda_sanitizer_api.nix       |   1 +
 .../cuda-modules/_cuda/fixups/cudnn.nix       |  84 ++++
 .../cuda-modules/_cuda/fixups/default.nix     |  11 +
 .../_cuda/fixups/driver_assistant.nix         |   5 +
 .../_cuda/fixups/fabricmanager.nix            |   1 +
 .../cuda-modules/_cuda/fixups/imex.nix        |   1 +
 .../cuda-modules/_cuda/fixups/libcufile.nix   |  18 +
 .../cuda-modules/_cuda/fixups/libcusolver.nix |  24 ++
 .../cuda-modules/_cuda/fixups/libcusparse.nix |  16 +
 .../_cuda/fixups/libcusparse_lt.nix           |  37 ++
 .../cuda-modules/_cuda/fixups/libcutensor.nix |  37 ++
 .../_cuda/fixups/nsight_compute.nix           |  62 +++
 .../_cuda/fixups/nsight_systems.nix           | 128 ++++++
 .../_cuda/fixups/nvidia_driver.nix            |   5 +
 .../cuda-modules/_cuda/fixups/tensorrt.nix    | 129 ++++++
 .../cuda-modules/_cuda/lib/assertions.nix     | 139 +++++++
 .../cuda-modules/_cuda/lib/cuda.nix           | 129 ++++++
 .../cuda-modules/_cuda/lib/default.nix        |  52 +++
 .../cuda-modules/_cuda/lib/meta.nix           |  71 ++++
 .../cuda-modules/_cuda/lib/redist.nix         | 196 +++++++++
 .../cuda-modules/_cuda/lib/strings.nix        | 382 ++++++++++++++++++
 .../cuda-modules/_cuda/lib/versions.nix       |  79 ++++
 .../cuda-modules/cusparselt/extension.nix     |   2 +-
 .../cuda-modules/cutensor/extension.nix       |   2 +-
 .../cuda-modules/fixups/cuda_compat.nix       |  12 -
 .../cuda-modules/fixups/cuda_cudart.nix       |  38 --
 .../cuda-modules/fixups/cuda_demo_suite.nix   |  18 -
 .../cuda-modules/fixups/cuda_gdb.nix          |  38 --
 .../cuda-modules/fixups/cuda_nvcc.nix         |  72 ----
 .../cuda-modules/fixups/cuda_nvprof.nix       |   1 -
 .../fixups/cuda_sanitizer_api.nix             |   1 -
 .../development/cuda-modules/fixups/cudnn.nix |  84 ----
 .../cuda-modules/fixups/default.nix           |  13 -
 .../cuda-modules/fixups/driver_assistant.nix  |   5 -
 .../cuda-modules/fixups/fabricmanager.nix     |   1 -
 pkgs/development/cuda-modules/fixups/imex.nix |   1 -
 .../cuda-modules/fixups/libcufile.nix         |  18 -
 .../cuda-modules/fixups/libcusolver.nix       |  24 --
 .../cuda-modules/fixups/libcusparse.nix       |  16 -
 .../cuda-modules/fixups/libcusparse_lt.nix    |  37 --
 .../cuda-modules/fixups/libcutensor.nix       |  37 --
 .../cuda-modules/fixups/nsight_compute.nix    |  62 ---
 .../cuda-modules/fixups/nsight_systems.nix    | 128 ------
 .../cuda-modules/fixups/nvidia_driver.nix     |   5 -
 .../cuda-modules/fixups/tensorrt.nix          | 129 ------
 .../generic-builders/manifest.nix             |  11 +-
 .../generic-builders/multiplex.nix            |   3 +-
 .../cuda-modules/lib/data/cuda.nix            | 357 ----------------
 .../cuda-modules/lib/data/default.nix         |  32 --
 .../cuda-modules/lib/data/nvcc.nix            | 268 ------------
 .../cuda-modules/lib/data/redist.nix          |  56 ---
 pkgs/development/cuda-modules/lib/default.nix |  13 -
 .../cuda-modules/lib/utils/assertions.nix     | 139 -------
 .../cuda-modules/lib/utils/cuda.nix           | 129 ------
 .../cuda-modules/lib/utils/default.nix        |  49 ---
 .../cuda-modules/lib/utils/meta.nix           |  71 ----
 .../cuda-modules/lib/utils/redist.nix         | 196 ---------
 .../cuda-modules/lib/utils/strings.nix        | 379 -----------------
 .../cuda-modules/lib/utils/versions.nix       |  76 ----
 .../cuda-modules/packages/backendStdenv.nix   |   6 +-
 pkgs/development/cuda-modules/tests/flags.nix |   5 +-
 pkgs/top-level/all-packages.nix               |   5 +-
 pkgs/top-level/cuda-packages.nix              |  23 +-
 pkgs/top-level/release-cuda.nix               |   4 +-
 77 files changed, 2567 insertions(+), 2537 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/db/bootstrap/default.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/db/bootstrap/nvcc.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/db/default.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/default.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/cuda_compat.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/cuda_cudart.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/cuda_demo_suite.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/cuda_gdb.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/cuda_nvcc.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/cuda_nvprof.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/cuda_sanitizer_api.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/cudnn.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/default.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/driver_assistant.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/fabricmanager.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/imex.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/libcufile.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/libcusolver.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/libcusparse.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/libcusparse_lt.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/libcutensor.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/nsight_systems.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/nvidia_driver.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/lib/assertions.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/lib/cuda.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/lib/default.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/lib/meta.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/lib/redist.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/lib/strings.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/lib/versions.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/cuda_compat.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/cuda_cudart.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/cuda_demo_suite.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/cuda_gdb.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/cuda_nvcc.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/cuda_nvprof.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/cuda_sanitizer_api.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/cudnn.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/default.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/driver_assistant.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/fabricmanager.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/imex.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/libcufile.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/libcusolver.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/libcusparse.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/libcusparse_lt.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/libcutensor.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/nsight_compute.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/nsight_systems.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/nvidia_driver.nix
 delete mode 100644 pkgs/development/cuda-modules/fixups/tensorrt.nix
 delete mode 100644 pkgs/development/cuda-modules/lib/data/cuda.nix
 delete mode 100644 pkgs/development/cuda-modules/lib/data/default.nix
 delete mode 100644 pkgs/development/cuda-modules/lib/data/nvcc.nix
 delete mode 100644 pkgs/development/cuda-modules/lib/data/redist.nix
 delete mode 100644 pkgs/development/cuda-modules/lib/default.nix
 delete mode 100644 pkgs/development/cuda-modules/lib/utils/assertions.nix
 delete mode 100644 pkgs/development/cuda-modules/lib/utils/cuda.nix
 delete mode 100644 pkgs/development/cuda-modules/lib/utils/default.nix
 delete mode 100644 pkgs/development/cuda-modules/lib/utils/meta.nix
 delete mode 100644 pkgs/development/cuda-modules/lib/utils/redist.nix
 delete mode 100644 pkgs/development/cuda-modules/lib/utils/strings.nix
 delete mode 100644 pkgs/development/cuda-modules/lib/utils/versions.nix

diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
index 7e489acdbd64..535ce02efbc6 100644
--- a/doc/languages-frameworks/cuda.section.md
+++ b/doc/languages-frameworks/cuda.section.md
@@ -115,8 +115,8 @@ All new projects should use the CUDA redistributables available in [`cudaPackage
 
 ### Updating supported compilers and GPUs {#updating-supported-compilers-and-gpus}
 
-1. Update `nvccCompatibilities` in `pkgs/development/cuda-modules/lib/data/nvcc.nix` to include the newest release of NVCC, as well as any newly supported host compilers.
-2. Update `cudaCapabilityToInfo` in `pkgs/development/cuda-modules/lib/data/cuda.nix` to include any new GPUs supported by the new release of CUDA.
+1. Update `nvccCompatibilities` in `pkgs/development/cuda-modules/_cuda/data/nvcc.nix` to include the newest release of NVCC, as well as any newly supported host compilers.
+2. Update `cudaCapabilityToInfo` in `pkgs/development/cuda-modules/_cuda/data/cuda.nix` to include any new GPUs supported by the new release of CUDA.
 
 ### Updating the CUDA Toolkit runfile installer {#updating-the-cuda-toolkit}
 
diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix
new file mode 100644
index 000000000000..e852bc85b639
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix
@@ -0,0 +1,299 @@
+{ lib }:
+{
+
+  /**
+    Attribute set of supported CUDA capability mapped to information about that capability.
+
+    NOTE: For more on baseline, architecture-specific, and family-specific feature sets, see
+    https://developer.nvidia.com/blog/nvidia-blackwell-and-nvidia-cuda-12-9-introduce-family-specific-architecture-features.
+
+    NOTE: For information on when support for a given architecture was added, see
+    https://docs.nvidia.com/cuda/parallel-thread-execution/#release-notes
+
+    NOTE: For baseline feature sets, `dontDefaultAfterCudaMajorMinorVersion` is generally set to the CUDA release
+    immediately prior to TensorRT removing support for that architecture.
+
+    Many thanks to Arnon Shimoni for maintaining a list of these architectures and capabilities.
+    Without your work, this would have been much more difficult.
+    https://arnon.dk/matching-sm-architectures-arch-and-gencode-for-various-nvidia-cards/
+
+    # Type
+
+    ```
+    cudaCapabilityToInfo ::
+      AttrSet
+        CudaCapability
+        { archName :: String
+        , cudaCapability :: CudaCapability
+        , isJetson :: Bool
+        , isArchitectureSpecific :: Bool
+        , isFamilySpecific :: Bool
+        , minCudaMajorMinorVersion :: MajorMinorVersion
+        , maxCudaMajorMinorVersion :: MajorMinorVersion
+        , dontDefaultAfterCudaMajorMinorVersion :: Null | MajorMinorVersion
+        }
+    ```
+
+    `archName`
+
+    : The name of the microarchitecture
+
+    `cudaCapability`
+
+    : The CUDA capability
+
+    `isJetson`
+
+    : Whether this capability is part of NVIDIA's line of Jetson embedded computers. This field is notable
+      because it tells us what architecture to build for (as Jetson devices are aarch64).
+      More on Jetson devices here: https://www.nvidia.com/en-us/autonomous-machines/embedded-systems/
+      NOTE: These architectures are only built upon request.
+
+    `isArchitectureSpecific`
+
+    : Whether this capability is an architecture-specific feature set.
+      NOTE: These architectures are only built upon request.
+
+    `isFamilySpecific`
+
+    : Whether this capability is a family-specific feature set.
+      NOTE: These architectures are only built upon request.
+
+    `minCudaMajorMinorVersion`
+
+    : The minimum (inclusive) CUDA version that supports this capability.
+
+    `maxCudaMajorMinorVersion`
+
+    : The maximum (exclusive) CUDA version that supports this capability.
+      `null` means there is no maximum.
+
+    `dontDefaultAfterCudaMajorMinorVersion`
+
+    : The CUDA version after which to exclude this capability from the list of default capabilities we build.
+  */
+  cudaCapabilityToInfo =
+    lib.mapAttrs
+      (
+        cudaCapability:
+        # Supplies default values.
+        {
+          archName,
+          isJetson ? false,
+          isArchitectureSpecific ? (lib.hasSuffix "a" cudaCapability),
+          isFamilySpecific ? (lib.hasSuffix "f" cudaCapability),
+          minCudaMajorMinorVersion,
+          maxCudaMajorMinorVersion ? null,
+          dontDefaultAfterCudaMajorMinorVersion ? null,
+        }:
+        {
+          inherit
+            archName
+            cudaCapability
+            isJetson
+            isArchitectureSpecific
+            isFamilySpecific
+            minCudaMajorMinorVersion
+            maxCudaMajorMinorVersion
+            dontDefaultAfterCudaMajorMinorVersion
+            ;
+        }
+      )
+      {
+        # Tesla K40
+        "3.5" = {
+          archName = "Kepler";
+          minCudaMajorMinorVersion = "10.0";
+          dontDefaultAfterCudaMajorMinorVersion = "11.0";
+          maxCudaMajorMinorVersion = "11.8";
+        };
+
+        # Tesla K80
+        "3.7" = {
+          archName = "Kepler";
+          minCudaMajorMinorVersion = "10.0";
+          dontDefaultAfterCudaMajorMinorVersion = "11.0";
+          maxCudaMajorMinorVersion = "11.8";
+        };
+
+        # Tesla/Quadro M series
+        "5.0" = {
+          archName = "Maxwell";
+          minCudaMajorMinorVersion = "10.0";
+          dontDefaultAfterCudaMajorMinorVersion = "11.0";
+        };
+
+        # Quadro M6000 , GeForce 900, GTX-970, GTX-980, GTX Titan X
+        "5.2" = {
+          archName = "Maxwell";
+          minCudaMajorMinorVersion = "10.0";
+          dontDefaultAfterCudaMajorMinorVersion = "11.0";
+        };
+
+        # Quadro GP100, Tesla P100, DGX-1 (Generic Pascal)
+        "6.0" = {
+          archName = "Pascal";
+          minCudaMajorMinorVersion = "10.0";
+          # Removed from TensorRT 10.0, which corresponds to CUDA 12.4 release.
+          # https://docs.nvidia.com/deeplearning/tensorrt/archives/tensorrt-1001/support-matrix/index.html
+          dontDefaultAfterCudaMajorMinorVersion = "12.3";
+        };
+
+        # GTX 1080, GTX 1070, GTX 1060, GTX 1050, GTX 1030 (GP108), GT 1010 (GP108) Titan Xp, Tesla
+        # P40, Tesla P4, Discrete GPU on the NVIDIA Drive PX2
+        "6.1" = {
+          archName = "Pascal";
+          minCudaMajorMinorVersion = "10.0";
+          # Removed from TensorRT 10.0, which corresponds to CUDA 12.4 release.
+          # https://docs.nvidia.com/deeplearning/tensorrt/archives/tensorrt-1001/support-matrix/index.html
+          dontDefaultAfterCudaMajorMinorVersion = "12.3";
+        };
+
+        # DGX-1 with Volta, Tesla V100, GTX 1180 (GV104), Titan V, Quadro GV100
+        "7.0" = {
+          archName = "Volta";
+          minCudaMajorMinorVersion = "10.0";
+          # Removed from TensorRT 10.5, which corresponds to CUDA 12.6 release.
+          # https://docs.nvidia.com/deeplearning/tensorrt/archives/tensorrt-1050/support-matrix/index.html
+          dontDefaultAfterCudaMajorMinorVersion = "12.5";
+        };
+
+        # Jetson AGX Xavier, Drive AGX Pegasus, Xavier NX
+        "7.2" = {
+          archName = "Volta";
+          minCudaMajorMinorVersion = "10.0";
+          # Note: without `cuda_compat`, maxCudaMajorMinorVersion is 11.8
+          # https://docs.nvidia.com/cuda/cuda-for-tegra-appnote/index.html#deployment-considerations-for-cuda-upgrade-package
+          maxCudaMajorMinorVersion = "12.2";
+          isJetson = true;
+        };
+
+        # GTX/RTX Turing – GTX 1660 Ti, RTX 2060, RTX 2070, RTX 2080, Titan RTX, Quadro RTX 4000,
+        # Quadro RTX 5000, Quadro RTX 6000, Quadro RTX 8000, Quadro T1000/T2000, Tesla T4
+        "7.5" = {
+          archName = "Turing";
+          minCudaMajorMinorVersion = "10.0";
+        };
+
+        # NVIDIA A100 (the name “Tesla” has been dropped – GA100), NVIDIA DGX-A100
+        "8.0" = {
+          archName = "Ampere";
+          minCudaMajorMinorVersion = "11.2";
+        };
+
+        # Tesla GA10x cards, RTX Ampere – RTX 3080, GA102 – RTX 3090, RTX A2000, A3000, RTX A4000,
+        # A5000, A6000, NVIDIA A40, GA106 – RTX 3060, GA104 – RTX 3070, GA107 – RTX 3050, RTX A10, RTX
+        # A16, RTX A40, A2 Tensor Core GPU
+        "8.6" = {
+          archName = "Ampere";
+          minCudaMajorMinorVersion = "11.2";
+        };
+
+        # Jetson AGX Orin and Drive AGX Orin only
+        "8.7" = {
+          archName = "Ampere";
+          minCudaMajorMinorVersion = "11.5";
+          isJetson = true;
+        };
+
+        # NVIDIA GeForce RTX 4090, RTX 4080, RTX 6000, Tesla L40
+        "8.9" = {
+          archName = "Ada";
+          minCudaMajorMinorVersion = "11.8";
+        };
+
+        # NVIDIA H100 (GH100)
+        "9.0" = {
+          archName = "Hopper";
+          minCudaMajorMinorVersion = "11.8";
+        };
+
+        "9.0a" = {
+          archName = "Hopper";
+          minCudaMajorMinorVersion = "12.0";
+        };
+
+        # NVIDIA B100
+        "10.0" = {
+          archName = "Blackwell";
+          minCudaMajorMinorVersion = "12.7";
+        };
+
+        "10.0a" = {
+          archName = "Blackwell";
+          minCudaMajorMinorVersion = "12.7";
+        };
+
+        "10.0f" = {
+          archName = "Blackwell";
+          minCudaMajorMinorVersion = "12.9";
+        };
+
+        # NVIDIA Jetson Thor Blackwell
+        "10.1" = {
+          archName = "Blackwell";
+          minCudaMajorMinorVersion = "12.7";
+          isJetson = true;
+        };
+
+        "10.1a" = {
+          archName = "Blackwell";
+          minCudaMajorMinorVersion = "12.7";
+          isJetson = true;
+        };
+
+        "10.1f" = {
+          archName = "Blackwell";
+          minCudaMajorMinorVersion = "12.9";
+          isJetson = true;
+        };
+
+        # NVIDIA ???
+        "10.3" = {
+          archName = "Blackwell";
+          minCudaMajorMinorVersion = "12.9";
+        };
+
+        "10.3a" = {
+          archName = "Blackwell";
+          minCudaMajorMinorVersion = "12.9";
+        };
+
+        "10.3f" = {
+          archName = "Blackwell";
+          minCudaMajorMinorVersion = "12.9";
+        };
+
+        # NVIDIA GeForce RTX 5090 (GB202) etc.
+        "12.0" = {
+          archName = "Blackwell";
+          minCudaMajorMinorVersion = "12.8";
+        };
+
+        "12.0a" = {
+          archName = "Blackwell";
+          minCudaMajorMinorVersion = "12.8";
+        };
+
+        "12.0f" = {
+          archName = "Blackwell";
+          minCudaMajorMinorVersion = "12.9";
+        };
+
+        # NVIDIA ???
+        "12.1" = {
+          archName = "Blackwell";
+          minCudaMajorMinorVersion = "12.9";
+        };
+
+        "12.1a" = {
+          archName = "Blackwell";
+          minCudaMajorMinorVersion = "12.9";
+        };
+
+        "12.1f" = {
+          archName = "Blackwell";
+          minCudaMajorMinorVersion = "12.9";
+        };
+      };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/default.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/default.nix
new file mode 100644
index 000000000000..8cfea1406934
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/db/bootstrap/default.nix
@@ -0,0 +1,30 @@
+{ lib }:
+{
+  # See ./cuda.nix for documentation.
+  inherit (import ./cuda.nix { inherit lib; })
+    cudaCapabilityToInfo
+    ;
+
+  # See ./nvcc.nix for documentation.
+  inherit (import ./nvcc.nix)
+    nvccCompatibilities
+    ;
+
+  # See ./redist.nix for documentation.
+  inherit (import ./redist.nix)
+    redistNames
+    redistSystems
+    redistUrlPrefix
+    ;
+
+  /**
+    The path to the CUDA packages root directory, for use with `callPackage` to create new package sets.
+
+    # Type
+
+    ```
+    cudaPackagesPath :: Path
+    ```
+  */
+  cudaPackagesPath = ./../../..;
+}
diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/nvcc.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/nvcc.nix
new file mode 100644
index 000000000000..535f64b40991
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/db/bootstrap/nvcc.nix
@@ -0,0 +1,268 @@
+{
+  /**
+      Mapping of CUDA versions to NVCC compatibilities
+
+      Taken from
+      https://docs.nvidia.com/cuda/cuda-installation-guide-linux/index.html#host-compiler-support-policy
+
+        NVCC performs a version check on the host compiler's major version and so newer minor versions
+        of the compilers listed below will be supported, but major versions falling outside the range
+        will not be supported.
+
+      NOTE: These constraints don't apply to Jetson, which uses something else.
+
+      NOTE: NVIDIA can and will add support for newer compilers even during patch releases.
+      E.g.: CUDA 12.2.1 maxxed out with support for Clang 15.0; 12.2.2 added support for Clang 16.0.
+
+      NOTE: Because all platforms NVIDIA supports use GCC and Clang, we omit the architectures here.
+
+      # Type
+
+      ```
+      nvccCompatibilities ::
+        AttrSet
+          String
+          { clang :: { maxMajorVersion :: String, minMajorVersion :: String }
+          , gcc :: { maxMajorVersion :: String, minMajorVersion :: String }
+          }
+      ```
+  */
+  nvccCompatibilities = {
+    # Our baseline
+    # https://docs.nvidia.com/cuda/archive/11.0/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
+    "11.0" = {
+      clang = {
+        maxMajorVersion = "9";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "9";
+        minMajorVersion = "6";
+      };
+    };
+
+    # Added support for Clang 10 and GCC 10
+    # https://docs.nvidia.com/cuda/archive/11.1.1/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
+    "11.1" = {
+      clang = {
+        maxMajorVersion = "10";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "10";
+        minMajorVersion = "6";
+      };
+    };
+
+    # Added support for Clang 11
+    # https://docs.nvidia.com/cuda/archive/11.2.2/cuda-installation-guide-linux/index.html#system-requirements
+    "11.2" = {
+      clang = {
+        maxMajorVersion = "11";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "10";
+        minMajorVersion = "6";
+      };
+    };
+
+    # No changes from 11.2 to 11.3
+    "11.3" = {
+      clang = {
+        maxMajorVersion = "11";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "10";
+        minMajorVersion = "6";
+      };
+    };
+
+    # Added support for Clang 12 and GCC 11
+    # https://docs.nvidia.com/cuda/archive/11.4.4/cuda-toolkit-release-notes/index.html#cuda-general-new-features
+    # NOTE: There is a bug in the version of GLIBC that GCC 11 uses which causes it to fail to compile some CUDA
+    # code. As such, we skip it for this release, and do the bump in 11.6 (skipping 11.5).
+    # https://forums.developer.nvidia.com/t/cuda-11-5-samples-throw-multiple-error-attribute-malloc-does-not-take-arguments/192750/15
+    "11.4" = {
+      clang = {
+        maxMajorVersion = "12";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "10";
+        minMajorVersion = "6";
+      };
+    };
+
+    # No changes from 11.4 to 11.5
+    "11.5" = {
+      clang = {
+        maxMajorVersion = "12";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "10";
+        minMajorVersion = "6";
+      };
+    };
+
+    # No changes from 11.5 to 11.6
+    # However, as mentioned above, we add GCC 11 this release.
+    "11.6" = {
+      clang = {
+        maxMajorVersion = "12";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "11";
+        minMajorVersion = "6";
+      };
+    };
+
+    # Added support for Clang 13
+    # https://docs.nvidia.com/cuda/archive/11.7.1/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
+    "11.7" = {
+      clang = {
+        maxMajorVersion = "13";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "11";
+        minMajorVersion = "6";
+      };
+    };
+
+    # Added support for Clang 14
+    # https://docs.nvidia.com/cuda/archive/11.8.0/cuda-installation-guide-linux/index.html#system-requirements
+    "11.8" = {
+      clang = {
+        maxMajorVersion = "14";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "11";
+        minMajorVersion = "6";
+      };
+    };
+
+    # Added support for GCC 12
+    # https://docs.nvidia.com/cuda/archive/12.0.1/cuda-installation-guide-linux/index.html#system-requirements
+    "12.0" = {
+      clang = {
+        maxMajorVersion = "14";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "12";
+        minMajorVersion = "6";
+      };
+    };
+
+    # Added support for Clang 15
+    # https://docs.nvidia.com/cuda/archive/12.1.1/cuda-toolkit-release-notes/index.html#cuda-compilers-new-features
+    "12.1" = {
+      clang = {
+        maxMajorVersion = "15";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "12";
+        minMajorVersion = "6";
+      };
+    };
+
+    # Added support for Clang 16
+    # https://docs.nvidia.com/cuda/archive/12.2.2/cuda-installation-guide-linux/index.html#host-compiler-support-policy
+    "12.2" = {
+      clang = {
+        maxMajorVersion = "16";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "12";
+        minMajorVersion = "6";
+      };
+    };
+
+    # No changes from 12.2 to 12.3
+    # https://docs.nvidia.com/cuda/archive/12.3.2/cuda-installation-guide-linux/index.html#host-compiler-support-policy
+    "12.3" = {
+      clang = {
+        maxMajorVersion = "16";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "12";
+        minMajorVersion = "6";
+      };
+    };
+
+    # Maximum Clang version is 17
+    # Minimum GCC version is still 6, but all versions prior to GCC 7.3 are deprecated.
+    # Maximum GCC version is 13.2
+    # https://docs.nvidia.com/cuda/archive/12.4.1/cuda-installation-guide-linux/index.html#host-compiler-support-policy
+    "12.4" = {
+      clang = {
+        maxMajorVersion = "17";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "13";
+        minMajorVersion = "6";
+      };
+    };
+
+    # No changes from 12.4 to 12.5
+    # https://docs.nvidia.com/cuda/archive/12.5.1/cuda-installation-guide-linux/index.html#host-compiler-support-policy
+    "12.5" = {
+      clang = {
+        maxMajorVersion = "17";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "13";
+        minMajorVersion = "6";
+      };
+    };
+
+    # Maximum Clang version is 18
+    # https://docs.nvidia.com/cuda/archive/12.6.0/cuda-installation-guide-linux/index.html#host-compiler-support-policy
+    "12.6" = {
+      clang = {
+        maxMajorVersion = "18";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "13";
+        minMajorVersion = "6";
+      };
+    };
+
+    # Maximum Clang version is 19, maximum GCC version is 14
+    # https://docs.nvidia.com/cuda/archive/12.8.1/cuda-installation-guide-linux/index.html#host-compiler-support-policy
+    "12.8" = {
+      clang = {
+        maxMajorVersion = "19";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "14";
+        minMajorVersion = "6";
+      };
+    };
+
+    # No changes from 12.8 to 12.9
+    # https://docs.nvidia.com/cuda/cuda-installation-guide-linux/index.html#host-compiler-support-policy
+    "12.9" = {
+      clang = {
+        maxMajorVersion = "19";
+        minMajorVersion = "7";
+      };
+      gcc = {
+        maxMajorVersion = "14";
+        minMajorVersion = "6";
+      };
+    };
+  };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix
new file mode 100644
index 000000000000..52e91f81c35c
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix
@@ -0,0 +1,56 @@
+{
+  /**
+    A list of redistributable names to use in creation of the `redistName` option type.
+
+    # Type
+
+    ```
+    redistNames :: [String]
+    ```
+  */
+  redistNames = [
+    "cublasmp"
+    "cuda"
+    "cudnn"
+    "cudss"
+    "cuquantum"
+    "cusolvermp"
+    "cusparselt"
+    "cutensor"
+    "nppplus"
+    "nvcomp"
+    # "nvidia-driver",  # NOTE: Some of the earlier manifests don't follow our scheme.
+    "nvjpeg2000"
+    "nvpl"
+    "nvtiff"
+    "tensorrt" # NOTE: not truly a redist; uses different naming convention
+  ];
+
+  /**
+    A list of redistributable systems to use in creation of the `redistSystem` option type.
+
+    # Type
+
+    ```
+    redistSystems :: [String]
+    ```
+  */
+  redistSystems = [
+    "linux-aarch64"
+    "linux-all" # Taken to mean all other linux systems
+    "linux-sbsa"
+    "linux-x86_64"
+    "source" # Source-agnostic platform
+  ];
+
+  /**
+    The prefix of the URL for redistributable files.
+
+    # Type
+
+    ```
+    redistUrlPrefix :: String
+    ```
+  */
+  redistUrlPrefix = "https://developer.download.nvidia.com/compute";
+}
diff --git a/pkgs/development/cuda-modules/_cuda/db/default.nix b/pkgs/development/cuda-modules/_cuda/db/default.nix
new file mode 100644
index 000000000000..e6d404102aab
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/db/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  bootstrapData,
+  db,
+}:
+
+bootstrapData
+// {
+  /**
+    All CUDA capabilities, sorted by version.
+
+    NOTE: Since the capabilities are sorted by version and architecture/family-specific features are
+    appended to the minor version component, the sorted list groups capabilities by baseline feature
+    set.
+
+    # Type
+
+    ```
+    allSortedCudaCapabilities :: [CudaCapability]
+    ```
+
+    # Example
+
+    ```
+    allSortedCudaCapabilities = [
+      "5.0"
+      "5.2"
+      "6.0"
+      "6.1"
+      "7.0"
+      "7.2"
+      "7.5"
+      "8.0"
+      "8.6"
+      "8.7"
+      "8.9"
+      "9.0"
+      "9.0a"
+      "10.0"
+      "10.0a"
+      "10.0f"
+      "10.1"
+      "10.1a"
+      "10.1f"
+      "10.3"
+      "10.3a"
+      "10.3f"
+    ];
+    ```
+  */
+  allSortedCudaCapabilities = lib.sort lib.versionOlder (lib.attrNames db.cudaCapabilityToInfo);
+
+  /**
+    Mapping of CUDA micro-architecture name to capabilities belonging to that micro-architecture.
+
+    # Type
+
+    ```
+    cudaArchNameToCapabilities :: AttrSet NonEmptyStr (NonEmptyListOf CudaCapability)
+    ```
+  */
+  cudaArchNameToCapabilities = lib.groupBy (
+    cudaCapability: db.cudaCapabilityToInfo.${cudaCapability}.archName
+  ) db.allSortedCudaCapabilities;
+}
diff --git a/pkgs/development/cuda-modules/_cuda/default.nix b/pkgs/development/cuda-modules/_cuda/default.nix
new file mode 100644
index 000000000000..4d0c3c4b5d6a
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/default.nix
@@ -0,0 +1,30 @@
+# The _cuda attribute set is a fixed-point which contains the static functionality required to construct CUDA package
+# sets. For example, `_cuda.cudaData` includes information about NVIDIA's redistributables (such as the names NVIDIA
+# uses for different systems), `_cuda.cudaLib` contains utility functions like `formatCapabilities` (which generate
+# common arguments passed to NVCC and `cmakeFlags`), and `_cuda.cudaFixups` contains `callPackage`-able functions
+# which are provided to the corresponding package's `overrideAttrs` attribute to provide package-specific fixups
+# out of scope of the generic redistributable builder.
+#
+# Since this attribute set is used to construct the CUDA package sets, it must exist outside the fixed point of the
+# package sets. Make these attributes available directly in the package set construction could cause confusion if
+# users override the attribute set with the expection that changes will be reflected in the enclosing CUDA package
+# set. To avoid this, we declare `_cuda` and inherit its members here, at top-level. (This also allows us to benefit
+# from import caching, as it should be evaluated once per system, rather than per-system and CUDA package set.)
+
+let
+  lib = import ../../../../lib;
+in
+lib.fixedPoints.makeExtensible (final: {
+  bootstrapData = import ./db/bootstrap {
+    inherit lib;
+  };
+  db = import ./db {
+    inherit (final) bootstrapData db;
+    inherit lib;
+  };
+  fixups = import ./fixups { inherit lib; };
+  lib = import ./lib {
+    _cuda = final;
+    inherit lib;
+  };
+})
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/cuda_compat.nix b/pkgs/development/cuda-modules/_cuda/fixups/cuda_compat.nix
new file mode 100644
index 000000000000..1f5736ba059a
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/cuda_compat.nix
@@ -0,0 +1,12 @@
+{ flags, lib }:
+prevAttrs: {
+  autoPatchelfIgnoreMissingDeps = prevAttrs.autoPatchelfIgnoreMissingDeps or [ ] ++ [
+    "libnvrm_gpu.so"
+    "libnvrm_mem.so"
+    "libnvdla_runtime.so"
+  ];
+  # `cuda_compat` only works on aarch64-linux, and only when building for Jetson devices.
+  badPlatformsConditions = prevAttrs.badPlatformsConditions or { } // {
+    "Trying to use cuda_compat on aarch64-linux targeting non-Jetson devices" = !flags.isJetsonBuild;
+  };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/cuda_cudart.nix b/pkgs/development/cuda-modules/_cuda/fixups/cuda_cudart.nix
new file mode 100644
index 000000000000..67b45ece2026
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/cuda_cudart.nix
@@ -0,0 +1,38 @@
+# TODO(@connorbaker): cuda_cudart.dev depends on crt/host_config.h, which is from
+# (getDev cuda_nvcc). It would be nice to be able to encode that.
+{ addDriverRunpath, lib }:
+prevAttrs: {
+  # Remove once cuda-find-redist-features has a special case for libcuda
+  outputs =
+    prevAttrs.outputs or [ ]
+    ++ lib.lists.optionals (!(builtins.elem "stubs" prevAttrs.outputs)) [ "stubs" ];
+
+  allowFHSReferences = false;
+
+  # The libcuda stub's pkg-config doesn't follow the general pattern:
+  postPatch =
+    prevAttrs.postPatch or ""
+    + ''
+      while IFS= read -r -d $'\0' path; do
+        sed -i \
+          -e "s|^libdir\s*=.*/lib\$|libdir=''${!outputLib}/lib/stubs|" \
+          -e "s|^Libs\s*:\(.*\)\$|Libs: \1 -Wl,-rpath,${addDriverRunpath.driverLink}/lib|" \
+          "$path"
+      done < <(find -iname 'cuda-*.pc' -print0)
+    ''
+    # Namelink may not be enough, add a soname.
+    # Cf. https://gitlab.kitware.com/cmake/cmake/-/issues/25536
+    + ''
+      if [[ -f lib/stubs/libcuda.so && ! -f lib/stubs/libcuda.so.1 ]]; then
+        ln -s libcuda.so lib/stubs/libcuda.so.1
+      fi
+    '';
+
+  postFixup =
+    prevAttrs.postFixup or ""
+    + ''
+      moveToOutput lib/stubs "$stubs"
+      ln -s "$stubs"/lib/stubs/* "$stubs"/lib/
+      ln -s "$stubs"/lib/stubs "''${!outputLib}/lib/stubs"
+    '';
+}
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/cuda_demo_suite.nix b/pkgs/development/cuda-modules/_cuda/fixups/cuda_demo_suite.nix
new file mode 100644
index 000000000000..817f9d1a0302
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/cuda_demo_suite.nix
@@ -0,0 +1,18 @@
+{
+  libglut,
+  libcufft,
+  libcurand,
+  libGLU,
+  libglvnd,
+  libgbm,
+}:
+prevAttrs: {
+  buildInputs = prevAttrs.buildInputs or [ ] ++ [
+    libglut
+    libcufft
+    libcurand
+    libGLU
+    libglvnd
+    libgbm
+  ];
+}
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/cuda_gdb.nix b/pkgs/development/cuda-modules/_cuda/fixups/cuda_gdb.nix
new file mode 100644
index 000000000000..c76e8e131c9d
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/cuda_gdb.nix
@@ -0,0 +1,38 @@
+{
+  cudaAtLeast,
+  gmp,
+  expat,
+  libxcrypt-legacy,
+  ncurses6,
+  python310,
+  python311,
+  python312,
+  stdenv,
+  lib,
+}:
+prevAttrs: {
+  buildInputs =
+    prevAttrs.buildInputs or [ ]
+    # x86_64 only needs gmp from 12.0 and on
+    ++ lib.lists.optionals (cudaAtLeast "12.0") [ gmp ]
+    # Additional dependencies for CUDA 12.5 and later, which
+    # support multiple Python versions.
+    ++ lib.lists.optionals (cudaAtLeast "12.5") [
+      libxcrypt-legacy
+      ncurses6
+      python310
+      python311
+      python312
+    ]
+    # aarch64,sbsa needs expat
+    ++ lib.lists.optionals (stdenv.hostPlatform.isAarch64) [ expat ];
+
+  installPhase =
+    prevAttrs.installPhase or ""
+    # Python 3.8 is not in nixpkgs anymore, delete Python 3.8 cuda-gdb support
+    # to avoid autopatchelf failing to find libpython3.8.so.
+    + lib.optionalString (cudaAtLeast "12.5") ''
+      find $bin -name '*python3.8*' -delete
+      find $bin -name '*python3.9*' -delete
+    '';
+}
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/cuda_nvcc.nix b/pkgs/development/cuda-modules/_cuda/fixups/cuda_nvcc.nix
new file mode 100644
index 000000000000..9ffa5880e140
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/cuda_nvcc.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  backendStdenv,
+  cudaOlder,
+  setupCudaHook,
+}:
+prevAttrs: {
+  # Merge "bin" and "dev" into "out" to avoid circular references
+  outputs = builtins.filter (
+    x:
+    !(builtins.elem x [
+      "dev"
+      "bin"
+    ])
+  ) prevAttrs.outputs or [ ];
+
+  # Patch the nvcc.profile.
+  # Syntax:
+  # - `=` for assignment,
+  # - `?=` for conditional assignment,
+  # - `+=` to "prepend",
+  # - `=+` to "append".
+
+  # Cf. https://web.archive.org/web/20230308044351/https://arcb.csc.ncsu.edu/~mueller/cluster/nvidia/2.0/nvcc_2.0.pdf
+
+  # We set all variables with the lowest priority (=+), but we do force
+  # nvcc to use the fixed backend toolchain. Cf. comments in
+  # backend-stdenv.nix
+
+  postPatch =
+    prevAttrs.postPatch or ""
+    + ''
+      substituteInPlace bin/nvcc.profile \
+        --replace-fail \
+          '$(TOP)/$(_TARGET_DIR_)/include' \
+          "''${!outputDev}/include"
+    ''
+    # Additional patching required pre-CUDA 12.5.
+    + lib.optionalString (cudaOlder "12.5") ''
+      substituteInPlace bin/nvcc.profile \
+        --replace-fail \
+          '$(TOP)/$(_NVVM_BRANCH_)' \
+          "''${!outputBin}/nvvm"
+    ''
+    + ''
+      cat << EOF >> bin/nvcc.profile
+
+      # Fix a compatible backend compiler
+      PATH += "${backendStdenv.cc}/bin":
+
+      # Expose the split-out nvvm
+      LIBRARIES =+ "-L''${!outputBin}/nvvm/lib"
+      INCLUDES =+ "-I''${!outputBin}/nvvm/include"
+      EOF
+    '';
+
+  # Entries here will be in nativeBuildInputs when cuda_nvcc is in nativeBuildInputs.
+  propagatedBuildInputs = prevAttrs.propagatedBuildInputs or [ ] ++ [ setupCudaHook ];
+
+  postInstall =
+    prevAttrs.postInstall or ""
+    + ''
+      moveToOutput "nvvm" "''${!outputBin}"
+    '';
+
+  # The nvcc and cicc binaries contain hard-coded references to /usr
+  allowFHSReferences = true;
+
+  meta = prevAttrs.meta or { } // {
+    mainProgram = "nvcc";
+  };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/cuda_nvprof.nix b/pkgs/development/cuda-modules/_cuda/fixups/cuda_nvprof.nix
new file mode 100644
index 000000000000..7452e41bad7b
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/cuda_nvprof.nix
@@ -0,0 +1 @@
+{ cuda_cupti }: prevAttrs: { buildInputs = prevAttrs.buildInputs or [ ] ++ [ cuda_cupti ]; }
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/cuda_sanitizer_api.nix b/pkgs/development/cuda-modules/_cuda/fixups/cuda_sanitizer_api.nix
new file mode 100644
index 000000000000..df0019f4d827
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/cuda_sanitizer_api.nix
@@ -0,0 +1 @@
+_: _: { outputs = [ "out" ]; }
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/cudnn.nix b/pkgs/development/cuda-modules/_cuda/fixups/cudnn.nix
new file mode 100644
index 000000000000..489142ba2d47
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/cudnn.nix
@@ -0,0 +1,84 @@
+{
+  cudaOlder,
+  cudatoolkit,
+  cudaMajorMinorVersion,
+  fetchurl,
+  lib,
+  libcublas ? null, # cuDNN uses CUDA Toolkit on old releases, where libcublas is not available.
+  patchelf,
+  zlib,
+}:
+let
+  inherit (lib)
+    lists
+    maintainers
+    meta
+    strings
+    ;
+in
+finalAttrs: prevAttrs: {
+  src = fetchurl { inherit (finalAttrs.passthru.redistribRelease) hash url; };
+
+  # Useful for inspecting why something went wrong.
+  badPlatformsConditions =
+    let
+      cudaTooOld = cudaOlder finalAttrs.passthru.featureRelease.minCudaVersion;
+      cudaTooNew =
+        (finalAttrs.passthru.featureRelease.maxCudaVersion != null)
+        && strings.versionOlder finalAttrs.passthru.featureRelease.maxCudaVersion cudaMajorMinorVersion;
+    in
+    prevAttrs.badPlatformsConditions or { }
+    // {
+      "CUDA version is too old" = cudaTooOld;
+      "CUDA version is too new" = cudaTooNew;
+    };
+
+  buildInputs =
+    prevAttrs.buildInputs or [ ]
+    ++ [ zlib ]
+    ++ lists.optionals finalAttrs.passthru.useCudatoolkitRunfile [ cudatoolkit ]
+    ++ lists.optionals (!finalAttrs.passthru.useCudatoolkitRunfile) [ (libcublas.lib or null) ];
+
+  # Tell autoPatchelf about runtime dependencies. *_infer* libraries only
+  # exist in CuDNN 8.
+  # NOTE: Versions from CUDNN releases have four components.
+  postFixup =
+    prevAttrs.postFixup or ""
+    +
+      strings.optionalString
+        (
+          strings.versionAtLeast finalAttrs.version "8.0.5.0"
+          && strings.versionOlder finalAttrs.version "9.0.0.0"
+        )
+        ''
+          ${meta.getExe patchelf} $lib/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
+          ${meta.getExe patchelf} $lib/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
+        '';
+
+  passthru = prevAttrs.passthru or { } // {
+    useCudatoolkitRunfile = cudaOlder "11.3.999";
+  };
+
+  meta = prevAttrs.meta or { } // {
+    homepage = "https://developer.nvidia.com/cudnn";
+    maintainers =
+      prevAttrs.meta.maintainers or [ ]
+      ++ (with maintainers; [
+        mdaiter
+        samuela
+        connorbaker
+      ]);
+    # TODO(@connorbaker): Temporary workaround to avoid changing the derivation hash since introducing more
+    # brokenConditions would change the derivation as they're top-level and __structuredAttrs is set.
+    broken =
+      prevAttrs.meta.broken or false || (finalAttrs.passthru.useCudatoolkitRunfile && libcublas == null);
+    teams = prevAttrs.meta.teams or [ ];
+    license = {
+      shortName = "cuDNN EULA";
+      fullName = "NVIDIA cuDNN Software License Agreement (EULA)";
+      url = "https://docs.nvidia.com/deeplearning/sdk/cudnn-sla/index.html#supplement";
+      free = false;
+      redistributable = !finalAttrs.passthru.useCudatoolkitRunfile;
+    };
+  };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/default.nix b/pkgs/development/cuda-modules/_cuda/fixups/default.nix
new file mode 100644
index 000000000000..0c9874672ce4
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/default.nix
@@ -0,0 +1,11 @@
+{ lib }:
+lib.concatMapAttrs (
+  fileName: _type:
+  let
+    # Fixup is in `./${attrName}.nix` or in `./${fileName}/default.nix`:
+    attrName = lib.removeSuffix ".nix" fileName;
+    fixup = import (./. + "/${fileName}");
+    isFixup = fileName != "default.nix";
+  in
+  lib.optionalAttrs isFixup { ${attrName} = fixup; }
+) (builtins.readDir ./.)
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/driver_assistant.nix b/pkgs/development/cuda-modules/_cuda/fixups/driver_assistant.nix
new file mode 100644
index 000000000000..e9c50b2f4eaf
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/driver_assistant.nix
@@ -0,0 +1,5 @@
+_: prevAttrs: {
+  badPlatformsConditions = prevAttrs.badPlatformsConditions or { } // {
+    "Package is not supported; use drivers from linuxPackages" = true;
+  };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/fabricmanager.nix b/pkgs/development/cuda-modules/_cuda/fixups/fabricmanager.nix
new file mode 100644
index 000000000000..fa2073ce002a
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/fabricmanager.nix
@@ -0,0 +1 @@
+{ zlib }: prevAttrs: { buildInputs = prevAttrs.buildInputs or [ ] ++ [ zlib ]; }
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/imex.nix b/pkgs/development/cuda-modules/_cuda/fixups/imex.nix
new file mode 100644
index 000000000000..fa2073ce002a
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/imex.nix
@@ -0,0 +1 @@
+{ zlib }: prevAttrs: { buildInputs = prevAttrs.buildInputs or [ ] ++ [ zlib ]; }
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/libcufile.nix b/pkgs/development/cuda-modules/_cuda/fixups/libcufile.nix
new file mode 100644
index 000000000000..fe6d52c76d57
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/libcufile.nix
@@ -0,0 +1,18 @@
+{
+  cudaOlder,
+  lib,
+  libcublas,
+  numactl,
+  rdma-core,
+}:
+prevAttrs: {
+  buildInputs = prevAttrs.buildInputs or [ ] ++ [
+    libcublas
+    numactl
+    rdma-core
+  ];
+  # Before 11.7 libcufile depends on itself for some reason.
+  autoPatchelfIgnoreMissingDeps =
+    prevAttrs.autoPatchelfIgnoreMissingDeps or [ ]
+    ++ lib.lists.optionals (cudaOlder "11.7") [ "libcufile.so.0" ];
+}
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/libcusolver.nix b/pkgs/development/cuda-modules/_cuda/fixups/libcusolver.nix
new file mode 100644
index 000000000000..90378d67e09f
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/libcusolver.nix
@@ -0,0 +1,24 @@
+{
+  cudaAtLeast,
+  lib,
+  libcublas,
+  libcusparse ? null,
+  libnvjitlink ? null,
+}:
+prevAttrs: {
+  buildInputs =
+    prevAttrs.buildInputs or [ ]
+    # Always depends on this
+    ++ [ libcublas ]
+    # Dependency from 12.0 and on
+    ++ lib.lists.optionals (cudaAtLeast "12.0") [ libnvjitlink ]
+    # Dependency from 12.1 and on
+    ++ lib.lists.optionals (cudaAtLeast "12.1") [ libcusparse ];
+
+  brokenConditions = prevAttrs.brokenConditions or { } // {
+    "libnvjitlink missing (CUDA >= 12.0)" =
+      !(cudaAtLeast "12.0" -> (libnvjitlink != null && libnvjitlink != null));
+    "libcusparse missing (CUDA >= 12.1)" =
+      !(cudaAtLeast "12.1" -> (libcusparse != null && libcusparse != null));
+  };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/libcusparse.nix b/pkgs/development/cuda-modules/_cuda/fixups/libcusparse.nix
new file mode 100644
index 000000000000..45893e0ca6de
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/libcusparse.nix
@@ -0,0 +1,16 @@
+{
+  cudaAtLeast,
+  lib,
+  libnvjitlink ? null,
+}:
+prevAttrs: {
+  buildInputs =
+    prevAttrs.buildInputs or [ ]
+    # Dependency from 12.0 and on
+    ++ lib.lists.optionals (cudaAtLeast "12.0") [ libnvjitlink ];
+
+  brokenConditions = prevAttrs.brokenConditions or { } // {
+    "libnvjitlink missing (CUDA >= 12.0)" =
+      !(cudaAtLeast "12.0" -> (libnvjitlink != null && libnvjitlink != null));
+  };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/libcusparse_lt.nix b/pkgs/development/cuda-modules/_cuda/fixups/libcusparse_lt.nix
new file mode 100644
index 000000000000..d4e26c533e70
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/libcusparse_lt.nix
@@ -0,0 +1,37 @@
+{
+  cuda_cudart ? null,
+  cudaAtLeast,
+  cudaOlder,
+  cudatoolkit,
+  lib,
+  libcublas ? null,
+}:
+finalAttrs: prevAttrs: {
+  buildInputs =
+    prevAttrs.buildInputs or [ ]
+    ++ lib.optionals (cudaOlder "11.4") [ cudatoolkit ]
+    ++ lib.optionals (cudaAtLeast "11.4") (
+      [ (libcublas.lib or null) ]
+      # For some reason, the 1.4.x release of cusparselt requires the cudart library.
+      ++ lib.optionals (lib.hasPrefix "1.4" finalAttrs.version) [ (cuda_cudart.lib or null) ]
+    );
+  meta = prevAttrs.meta or { } // {
+    description = "cuSPARSELt: A High-Performance CUDA Library for Sparse Matrix-Matrix Multiplication";
+    homepage = "https://developer.nvidia.com/cusparselt-downloads";
+    # TODO(@connorbaker): Temporary workaround to avoid changing the derivation hash since introducing more
+    # brokenConditions would change the derivation as they're top-level and __structuredAttrs is set.
+    broken =
+      prevAttrs.meta.broken or false
+      || (
+        cudaAtLeast "11.4"
+        && (libcublas == null || (lib.hasPrefix "1.4" finalAttrs.version && cuda_cudart == null))
+      );
+    maintainers = prevAttrs.meta.maintainers or [ ] ++ [ lib.maintainers.sepiabrown ];
+    teams = prevAttrs.meta.teams or [ ];
+    license = lib.licenses.unfreeRedistributable // {
+      shortName = "cuSPARSELt EULA";
+      fullName = "cuSPARSELt SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
+      url = "https://docs.nvidia.com/cuda/cusparselt/license.html";
+    };
+  };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/libcutensor.nix b/pkgs/development/cuda-modules/_cuda/fixups/libcutensor.nix
new file mode 100644
index 000000000000..1e3e503eb926
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/libcutensor.nix
@@ -0,0 +1,37 @@
+{
+  cuda_cudart ? null,
+  cudaAtLeast,
+  cudaOlder,
+  cudatoolkit,
+  lib,
+  libcublas ? null,
+}:
+finalAttrs: prevAttrs: {
+  buildInputs =
+    prevAttrs.buildInputs or [ ]
+    ++ lib.optionals (cudaOlder "11.4") [ cudatoolkit ]
+    ++ lib.optionals (cudaAtLeast "11.4") (
+      [ (libcublas.lib or null) ]
+      # For some reason, the 1.4.x release of cuTENSOR requires the cudart library.
+      ++ lib.optionals (lib.hasPrefix "1.4" finalAttrs.version) [ (cuda_cudart.lib or null) ]
+    );
+  meta = prevAttrs.meta or { } // {
+    description = "cuTENSOR: A High-Performance CUDA Library For Tensor Primitives";
+    homepage = "https://developer.nvidia.com/cutensor";
+    # TODO(@connorbaker): Temporary workaround to avoid changing the derivation hash since introducing more
+    # brokenConditions would change the derivation as they're top-level and __structuredAttrs is set.
+    broken =
+      prevAttrs.meta.broken or false
+      || (
+        cudaAtLeast "11.4"
+        && (libcublas == null || (lib.hasPrefix "1.4" finalAttrs.version && cuda_cudart == null))
+      );
+    maintainers = prevAttrs.meta.maintainers or [ ] ++ [ lib.maintainers.obsidian-systems-maintenance ];
+    teams = prevAttrs.meta.teams;
+    license = lib.licenses.unfreeRedistributable // {
+      shortName = "cuTENSOR EULA";
+      fullName = "cuTENSOR SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
+      url = "https://docs.nvidia.com/cuda/cutensor/license.html";
+    };
+  };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix b/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix
new file mode 100644
index 000000000000..babb54fdd0c7
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  qt5 ? null,
+  qt6 ? null,
+  rdma-core,
+  stdenv,
+}:
+prevAttrs:
+let
+  inherit (lib.strings) versionOlder versionAtLeast;
+  inherit (prevAttrs) version;
+  qt = if versionOlder version "2022.2.0" then qt5 else qt6;
+  qtwayland =
+    if lib.versions.major qt.qtbase.version == "5" then
+      lib.getBin qt.qtwayland
+    else
+      lib.getLib qt.qtwayland;
+  inherit (qt) wrapQtAppsHook qtwebview;
+  archDir =
+    {
+      aarch64-linux = "linux-desktop-t210-a64";
+      x86_64-linux = "linux-desktop-glibc_2_11_3-x64";
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+{
+  nativeBuildInputs = prevAttrs.nativeBuildInputs or [ ] ++ [ wrapQtAppsHook ];
+  buildInputs = prevAttrs.buildInputs or [ ] ++ [
+    qtwayland
+    qtwebview
+    (qt.qtwebengine or qt.full)
+    rdma-core
+  ];
+  dontWrapQtApps = true;
+  preInstall =
+    prevAttrs.preInstall or ""
+    + ''
+      rm -rf host/${archDir}/Mesa/
+    '';
+  postInstall =
+    prevAttrs.postInstall or ""
+    + ''
+      moveToOutput 'ncu' "''${!outputBin}/bin"
+      moveToOutput 'ncu-ui' "''${!outputBin}/bin"
+      moveToOutput 'host/${archDir}' "''${!outputBin}/bin"
+      moveToOutput 'target/${archDir}' "''${!outputBin}/bin"
+      wrapQtApp "''${!outputBin}/bin/host/${archDir}/ncu-ui.bin"
+    '';
+  preFixup =
+    prevAttrs.preFixup or ""
+    + ''
+      # lib needs libtiff.so.5, but nixpkgs provides libtiff.so.6
+      patchelf --replace-needed libtiff.so.5 libtiff.so "''${!outputBin}/bin/host/${archDir}/Plugins/imageformats/libqtiff.so"
+    '';
+  autoPatchelfIgnoreMissingDeps = prevAttrs.autoPatchelfIgnoreMissingDeps or [ ] ++ [
+    "libnvidia-ml.so.1"
+  ];
+  brokenConditions = prevAttrs.brokenConditions or { } // {
+    "Qt 5 missing (<2022.2.0)" = !(versionOlder version "2022.2.0" -> qt5 != null);
+    "Qt 6 missing (>=2022.2.0)" = !(versionAtLeast version "2022.2.0" -> qt6 != null);
+  };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/nsight_systems.nix b/pkgs/development/cuda-modules/_cuda/fixups/nsight_systems.nix
new file mode 100644
index 000000000000..5f2319adfb75
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/nsight_systems.nix
@@ -0,0 +1,128 @@
+{
+  boost178,
+  cuda_cudart,
+  cudaOlder,
+  gst_all_1,
+  lib,
+  nss,
+  numactl,
+  pulseaudio,
+  qt5 ? null,
+  qt6 ? null,
+  rdma-core,
+  stdenv,
+  ucx,
+  wayland,
+  xorg,
+}:
+prevAttrs:
+let
+  inherit (lib.strings) versionOlder versionAtLeast;
+  inherit (prevAttrs) version;
+  qt = if lib.strings.versionOlder prevAttrs.version "2022.4.2.1" then qt5 else qt6;
+  qtwayland =
+    if lib.versions.major qt.qtbase.version == "5" then
+      lib.getBin qt.qtwayland
+    else
+      lib.getLib qt.qtwayland;
+  qtWaylandPlugins = "${qtwayland}/${qt.qtbase.qtPluginPrefix}";
+  hostDir =
+    {
+      aarch64-linux = "host-linux-armv8";
+      x86_64-linux = "host-linux-x64";
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  targetDir =
+    {
+      aarch64-linux = "target-linux-sbsa-armv8";
+      x86_64-linux = "target-linux-x64";
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  versionString = with lib.versions; "${majorMinor version}.${patch version}";
+in
+{
+  # An ad hoc replacement for
+  # https://github.com/ConnorBaker/cuda-redist-find-features/issues/11
+  env = prevAttrs.env or { } // {
+    rmPatterns =
+      prevAttrs.env.rmPatterns or ""
+      + toString [
+        "nsight-systems/${versionString}/${hostDir}/lib{arrow,jpeg}*"
+        "nsight-systems/${versionString}/${hostDir}/lib{ssl,ssh,crypto}*"
+        "nsight-systems/${versionString}/${hostDir}/libboost*"
+        "nsight-systems/${versionString}/${hostDir}/libexec"
+        "nsight-systems/${versionString}/${hostDir}/libstdc*"
+        "nsight-systems/${versionString}/${hostDir}/python/bin/python"
+        "nsight-systems/${versionString}/${hostDir}/Mesa"
+      ];
+  };
+  postPatch =
+    prevAttrs.postPatch or ""
+    + ''
+      for path in $rmPatterns; do
+        rm -r "$path"
+      done
+      patchShebangs nsight-systems
+    '';
+  nativeBuildInputs = prevAttrs.nativeBuildInputs or [ ] ++ [ qt.wrapQtAppsHook ];
+  dontWrapQtApps = true;
+  buildInputs = prevAttrs.buildInputs or [ ] ++ [
+    (qt.qtdeclarative or qt.full)
+    (qt.qtsvg or qt.full)
+    (qt.qtimageformats or qt.full)
+    (qt.qtpositioning or qt.full)
+    (qt.qtscxml or qt.full)
+    (qt.qttools or qt.full)
+    (qt.qtwebengine or qt.full)
+    (qt.qtwayland or qt.full)
+    boost178
+    cuda_cudart.stubs
+    gst_all_1.gst-plugins-base
+    gst_all_1.gstreamer
+    nss
+    numactl
+    pulseaudio
+    qt.qtbase
+    qtWaylandPlugins
+    rdma-core
+    ucx
+    wayland
+    xorg.libXcursor
+    xorg.libXdamage
+    xorg.libXrandr
+    xorg.libXtst
+  ];
+
+  postInstall =
+    prevAttrs.postInstall or ""
+    # 1. Move dependencies of nsys, nsys-ui binaries to bin output
+    # 2. Fix paths in wrapper scripts
+    + ''
+      moveToOutput 'nsight-systems/${versionString}/${hostDir}' "''${!outputBin}"
+      moveToOutput 'nsight-systems/${versionString}/${targetDir}' "''${!outputBin}"
+      moveToOutput 'nsight-systems/${versionString}/bin' "''${!outputBin}"
+      substituteInPlace $bin/bin/nsys $bin/bin/nsys-ui \
+        --replace-fail 'nsight-systems-#VERSION_RSPLIT#' nsight-systems/${versionString}
+      wrapQtApp "$bin/nsight-systems/${versionString}/${hostDir}/nsys-ui.bin"
+    '';
+
+  preFixup =
+    prevAttrs.preFixup or ""
+    + ''
+      # lib needs libtiff.so.5, but nixpkgs provides libtiff.so.6
+      patchelf --replace-needed libtiff.so.5 libtiff.so $bin/nsight-systems/${versionString}/${hostDir}/Plugins/imageformats/libqtiff.so
+    '';
+
+  autoPatchelfIgnoreMissingDeps = prevAttrs.autoPatchelfIgnoreMissingDeps or [ ] ++ [
+    "libnvidia-ml.so.1"
+  ];
+
+  brokenConditions = prevAttrs.brokenConditions or { } // {
+    "Qt 5 missing (<2022.4.2.1)" = !(versionOlder version "2022.4.2.1" -> qt5 != null);
+    "Qt 6 missing (>=2022.4.2.1)" = !(versionAtLeast version "2022.4.2.1" -> qt6 != null);
+  };
+  badPlatformsConditions = prevAttrs.badPlatformsConditions or { } // {
+    # Older releases require boost 1.70, which is deprecated in Nixpkgs
+    "CUDA too old (<11.8)" = cudaOlder "11.8";
+  };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/nvidia_driver.nix b/pkgs/development/cuda-modules/_cuda/fixups/nvidia_driver.nix
new file mode 100644
index 000000000000..e9c50b2f4eaf
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/nvidia_driver.nix
@@ -0,0 +1,5 @@
+_: prevAttrs: {
+  badPlatformsConditions = prevAttrs.badPlatformsConditions or { } // {
+    "Package is not supported; use drivers from linuxPackages" = true;
+  };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix b/pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix
new file mode 100644
index 000000000000..2b73e8c2d4be
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix
@@ -0,0 +1,129 @@
+{
+  _cuda,
+  cudaOlder,
+  cudaPackages,
+  cudaMajorMinorVersion,
+  lib,
+  patchelf,
+  requireFile,
+  stdenv,
+}:
+let
+  inherit (lib)
+    attrsets
+    maintainers
+    meta
+    strings
+    versions
+    ;
+  inherit (stdenv) hostPlatform;
+  # targetArch :: String
+  targetArch = attrsets.attrByPath [ hostPlatform.system ] "unsupported" {
+    x86_64-linux = "x86_64-linux-gnu";
+    aarch64-linux = "aarch64-linux-gnu";
+  };
+in
+finalAttrs: prevAttrs: {
+  # Useful for inspecting why something went wrong.
+  brokenConditions =
+    let
+      cudaTooOld = cudaOlder finalAttrs.passthru.featureRelease.minCudaVersion;
+      cudaTooNew =
+        (finalAttrs.passthru.featureRelease.maxCudaVersion != null)
+        && strings.versionOlder finalAttrs.passthru.featureRelease.maxCudaVersion cudaMajorMinorVersion;
+      cudnnVersionIsSpecified = finalAttrs.passthru.featureRelease.cudnnVersion != null;
+      cudnnVersionSpecified = versions.majorMinor finalAttrs.passthru.featureRelease.cudnnVersion;
+      cudnnVersionProvided = versions.majorMinor finalAttrs.passthru.cudnn.version;
+      cudnnTooOld =
+        cudnnVersionIsSpecified && (strings.versionOlder cudnnVersionProvided cudnnVersionSpecified);
+      cudnnTooNew =
+        cudnnVersionIsSpecified && (strings.versionOlder cudnnVersionSpecified cudnnVersionProvided);
+    in
+    prevAttrs.brokenConditions or { }
+    // {
+      "CUDA version is too old" = cudaTooOld;
+      "CUDA version is too new" = cudaTooNew;
+      "CUDNN version is too old" = cudnnTooOld;
+      "CUDNN version is too new" = cudnnTooNew;
+    };
+
+  src = requireFile {
+    name = finalAttrs.passthru.redistribRelease.filename;
+    inherit (finalAttrs.passthru.redistribRelease) hash;
+    message = ''
+      To use the TensorRT derivation, you must join the NVIDIA Developer Program and
+      download the ${finalAttrs.version} TAR package for CUDA ${cudaMajorMinorVersion} from
+      ${finalAttrs.meta.homepage}.
+
+      Once you have downloaded the file, add it to the store with the following
+      command, and try building this derivation again.
+
+      $ nix-store --add-fixed sha256 ${finalAttrs.passthru.redistribRelease.filename}
+    '';
+  };
+
+  # We need to look inside the extracted output to get the files we need.
+  sourceRoot = "TensorRT-${finalAttrs.version}";
+
+  buildInputs = prevAttrs.buildInputs or [ ] ++ [ (finalAttrs.passthru.cudnn.lib or null) ];
+
+  preInstall =
+    prevAttrs.preInstall or ""
+    + strings.optionalString (targetArch != "unsupported") ''
+      # Replace symlinks to bin and lib with the actual directories from targets.
+      for dir in bin lib; do
+        rm "$dir"
+        mv "targets/${targetArch}/$dir" "$dir"
+      done
+
+      # Remove broken symlinks
+      for dir in include samples; do
+        rm "targets/${targetArch}/$dir" || :
+      done
+    '';
+
+  # Tell autoPatchelf about runtime dependencies.
+  postFixup =
+    let
+      versionTriple = "${versions.majorMinor finalAttrs.version}.${versions.patch finalAttrs.version}";
+    in
+    prevAttrs.postFixup or ""
+    + ''
+      ${meta.getExe' patchelf "patchelf"} --add-needed libnvinfer.so \
+        "$lib/lib/libnvinfer.so.${versionTriple}" \
+        "$lib/lib/libnvinfer_plugin.so.${versionTriple}" \
+        "$lib/lib/libnvinfer_builder_resource.so.${versionTriple}"
+    '';
+
+  passthru = prevAttrs.passthru or { } // {
+    useCudatoolkitRunfile = strings.versionOlder cudaMajorMinorVersion "11.3.999";
+    # The CUDNN used with TensorRT.
+    # If null, the default cudnn derivation will be used.
+    # If a version is specified, the cudnn derivation with that version will be used,
+    # unless it is not available, in which case the default cudnn derivation will be used.
+    cudnn =
+      let
+        desiredName = _cuda.lib.mkVersionedName "cudnn" (
+          lib.versions.majorMinor finalAttrs.passthru.featureRelease.cudnnVersion
+        );
+      in
+      if finalAttrs.passthru.featureRelease.cudnnVersion == null || (cudaPackages ? desiredName) then
+        cudaPackages.cudnn
+      else
+        cudaPackages.${desiredName};
+  };
+
+  meta = prevAttrs.meta or { } // {
+    badPlatforms =
+      prevAttrs.meta.badPlatforms or [ ]
+      ++ lib.optionals (targetArch == "unsupported") [ hostPlatform.system ];
+    homepage = "https://developer.nvidia.com/tensorrt";
+    maintainers = prevAttrs.meta.maintainers or [ ] ++ [ maintainers.aidalgol ];
+    teams = prevAttrs.meta.teams or [ ];
+
+    # Building TensorRT on Hydra is impossible because of the non-redistributable
+    # license and because the source needs to be manually downloaded from the
+    # NVIDIA Developer Program (see requireFile above).
+    hydraPlatforms = lib.platforms.none;
+  };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/lib/assertions.nix b/pkgs/development/cuda-modules/_cuda/lib/assertions.nix
new file mode 100644
index 000000000000..f4413b28e4f3
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/lib/assertions.nix
@@ -0,0 +1,139 @@
+{ _cuda, lib }:
+{
+  /**
+    Evaluate assertions and add error context to return value.
+
+    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
+
+    # Type
+
+    ```
+    _evaluateAssertions
+      :: (assertions :: List { assertion :: Bool, message :: String })
+      -> Bool
+    ```
+  */
+  _evaluateAssertions =
+    assertions:
+    let
+      failedAssertionsString = _cuda.lib._mkFailedAssertionsString assertions;
+    in
+    if failedAssertionsString == "" then
+      true
+    else
+      lib.addErrorContext "with failed assertions:${failedAssertionsString}" false;
+
+  /**
+    Function to generate a string of failed assertions.
+
+    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
+
+    # Type
+
+    ```
+    _mkFailedAssertionsString
+      :: (assertions :: List { assertion :: Bool, message :: String })
+      -> String
+    ```
+
+    # Inputs
+
+    `assertions`
+
+    : A list of assertions to evaluate
+
+    # Examples
+
+    :::{.example}
+    ## `_cuda.lib._mkFailedAssertionsString` usage examples
+
+    ```nix
+    _mkFailedAssertionsString [
+      { assertion = false; message = "Assertion 1 failed"; }
+      { assertion = true; message = "Assertion 2 failed"; }
+    ]
+    => "\n- Assertion 1 failed"
+    ```
+
+    ```nix
+    _mkFailedAssertionsString [
+      { assertion = false; message = "Assertion 1 failed"; }
+      { assertion = false; message = "Assertion 2 failed"; }
+    ]
+    => "\n- Assertion 1 failed\n- Assertion 2 failed"
+    ```
+    :::
+  */
+  _mkFailedAssertionsString = lib.foldl' (
+    failedAssertionsString:
+    { assertion, message }:
+    failedAssertionsString + lib.optionalString (!assertion) ("\n- " + message)
+  ) "";
+
+  /**
+    Utility function to generate assertions for missing packages.
+
+    Used to mark a package as unsupported if any of its required packages are missing (null).
+
+    Expects a set of attributes.
+
+    Most commonly used in overrides files on a callPackage-provided attribute set of packages.
+
+    NOTE: We typically use platfromAssertions instead of brokenAssertions because the presence of packages set to null
+    means evaluation will fail if package attributes are accessed without checking for null first. OfBorg evaluation
+    sets allowBroken to true, which means we can't rely on brokenAssertions to prevent evaluation of a package with
+    missing dependencies.
+
+    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
+
+    # Type
+
+    ```
+    _mkMissingPackagesAssertions
+      :: (attrs :: AttrSet)
+      -> (assertions :: List { assertion :: Bool, message :: String })
+    ```
+
+    # Inputs
+
+    `attrs`
+
+    : The attributes to check for null
+
+    # Examples
+
+    :::{.example}
+    ## `_cuda.lib._mkMissingPackagesAssertions` usage examples
+
+    ```nix
+    {
+      lib,
+      libcal ? null,
+      libcublas,
+      utils,
+    }:
+    let
+      inherit (lib.attrsets) recursiveUpdate;
+      inherit (_cuda.lib) _mkMissingPackagesAssertions;
+    in
+    prevAttrs: {
+      passthru = prevAttrs.passthru or { } // {
+        platformAssertions =
+          prevAttrs.passthru.platformAssertions or [ ]
+          ++ _mkMissingPackagesAssertions { inherit libcal; };
+      };
+    }
+    ```
+    :::
+  */
+  _mkMissingPackagesAssertions = lib.flip lib.pipe [
+    # Take the attributes that are null.
+    (lib.filterAttrs (_: value: value == null))
+    lib.attrNames
+    # Map them to assertions.
+    (lib.map (name: {
+      message = "${name} is available";
+      assertion = false;
+    }))
+  ];
+}
diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
new file mode 100644
index 000000000000..16f99e57709a
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
@@ -0,0 +1,129 @@
+{ lib }:
+{
+  /**
+    Returns whether a capability should be built by default for a particular CUDA version.
+
+    Capabilities built by default are baseline, non-Jetson capabilities with relatively recent CUDA support.
+
+    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
+
+    # Type
+
+    ```
+    _cudaCapabilityIsDefault
+      :: (cudaMajorMinorVersion :: Version)
+      -> (cudaCapabilityInfo :: CudaCapabilityInfo)
+      -> Bool
+    ```
+
+    # Inputs
+
+    `cudaMajorMinorVersion`
+
+    : The CUDA version to check
+
+    `cudaCapabilityInfo`
+
+    : The capability information to check
+  */
+  _cudaCapabilityIsDefault =
+    cudaMajorMinorVersion: cudaCapabilityInfo:
+    let
+      recentCapability =
+        cudaCapabilityInfo.dontDefaultAfterCudaMajorMinorVersion == null
+        || lib.versionAtLeast cudaCapabilityInfo.dontDefaultAfterCudaMajorMinorVersion cudaMajorMinorVersion;
+    in
+    recentCapability
+    && !cudaCapabilityInfo.isJetson
+    && !cudaCapabilityInfo.isArchitectureSpecific
+    && !cudaCapabilityInfo.isFamilySpecific;
+
+  /**
+    Returns whether a capability is supported for a particular CUDA version.
+
+    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
+
+    # Type
+
+    ```
+    _cudaCapabilityIsSupported
+      :: (cudaMajorMinorVersion :: Version)
+      -> (cudaCapabilityInfo :: CudaCapabilityInfo)
+      -> Bool
+    ```
+
+    # Inputs
+
+    `cudaMajorMinorVersion`
+
+    : The CUDA version to check
+
+    `cudaCapabilityInfo`
+
+    : The capability information to check
+  */
+  _cudaCapabilityIsSupported =
+    cudaMajorMinorVersion: cudaCapabilityInfo:
+    let
+      lowerBoundSatisfied = lib.versionAtLeast cudaMajorMinorVersion cudaCapabilityInfo.minCudaMajorMinorVersion;
+      upperBoundSatisfied =
+        cudaCapabilityInfo.maxCudaMajorMinorVersion == null
+        || lib.versionAtLeast cudaCapabilityInfo.maxCudaMajorMinorVersion cudaMajorMinorVersion;
+    in
+    lowerBoundSatisfied && upperBoundSatisfied;
+
+  /**
+    Generates a CUDA variant name from a version.
+
+    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
+
+    # Type
+
+    ```
+    _mkCudaVariant :: (version :: String) -> String
+    ```
+
+    # Inputs
+
+    `version`
+
+    : The version string
+
+    # Examples
+
+    :::{.example}
+    ## `_cuda.lib._mkCudaVariant` usage examples
+
+    ```nix
+    _mkCudaVariant "11.0"
+    => "cuda11"
+    ```
+    :::
+  */
+  _mkCudaVariant = version: "cuda${lib.versions.major version}";
+
+  /**
+    A predicate which, given a package, returns true if the package has a free license or one of NVIDIA's licenses.
+
+    This function is intended to be provided as `config.allowUnfreePredicate` when `import`-ing Nixpkgs.
+
+    # Type
+
+    ```
+    allowUnfreeCudaPredicate :: (package :: Package) -> Bool
+    ```
+  */
+  allowUnfreeCudaPredicate =
+    package:
+    lib.all (
+      license:
+      license.free
+      || lib.elem license.shortName [
+        "CUDA EULA"
+        "cuDNN EULA"
+        "cuSPARSELt EULA"
+        "cuTENSOR EULA"
+        "NVidia OptiX EULA"
+      ]
+    ) (lib.toList package.meta.license);
+}
diff --git a/pkgs/development/cuda-modules/_cuda/lib/default.nix b/pkgs/development/cuda-modules/_cuda/lib/default.nix
new file mode 100644
index 000000000000..b2fe9838de61
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/lib/default.nix
@@ -0,0 +1,52 @@
+{
+  _cuda,
+  lib,
+}:
+{
+  # See ./assertions.nix for documentation.
+  inherit (import ./assertions.nix { inherit _cuda lib; })
+    _evaluateAssertions
+    _mkFailedAssertionsString
+    _mkMissingPackagesAssertions
+    ;
+
+  # See ./cuda.nix for documentation.
+  inherit (import ./cuda.nix { inherit lib; })
+    _cudaCapabilityIsDefault
+    _cudaCapabilityIsSupported
+    _mkCudaVariant
+    allowUnfreeCudaPredicate
+    ;
+
+  # See ./meta.nix for documentation.
+  inherit (import ./meta.nix { inherit _cuda lib; })
+    _mkMetaBadPlatforms
+    _mkMetaBroken
+    ;
+
+  # See ./redist.nix for documentation.
+  inherit (import ./redist.nix { inherit _cuda lib; })
+    _redistSystemIsSupported
+    getNixSystems
+    getRedistSystem
+    mkRedistUrl
+    ;
+
+  # See ./strings.nix for documentation.
+  inherit (import ./strings.nix { inherit _cuda lib; })
+    dotsToUnderscores
+    dropDots
+    formatCapabilities
+    mkCmakeCudaArchitecturesString
+    mkGencodeFlag
+    mkRealArchitecture
+    mkVersionedName
+    mkVirtualArchitecture
+    ;
+
+  # See ./versions.nix for documentation.
+  inherit (import ./versions.nix { inherit _cuda lib; })
+    majorMinorPatch
+    trimComponents
+    ;
+}
diff --git a/pkgs/development/cuda-modules/_cuda/lib/meta.nix b/pkgs/development/cuda-modules/_cuda/lib/meta.nix
new file mode 100644
index 000000000000..72f71973b0cd
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/lib/meta.nix
@@ -0,0 +1,71 @@
+{ _cuda, lib }:
+{
+  /**
+    Returns a list of bad platforms for a given package if assertsions in `finalAttrs.passthru.platformAssertions`
+    fail, optionally logging evaluation warnings for each reason.
+
+    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
+
+    NOTE: This function requires `finalAttrs.passthru.platformAssertions` to be a list of assertions and
+    `finalAttrs.finalPackage.name` and `finalAttrs.finalPackage.stdenv` to be available.
+
+    # Type
+
+    ```
+    _mkMetaBadPlatforms :: (warn :: Bool) -> (finalAttrs :: AttrSet) -> List String
+    ```
+  */
+  _mkMetaBadPlatforms =
+    warn: finalAttrs:
+    let
+      failedAssertionsString = _cuda.lib._mkFailedAssertionsString finalAttrs.passthru.platformAssertions;
+      hasFailedAssertions = failedAssertionsString != "";
+      finalStdenv = finalAttrs.finalPackage.stdenv;
+    in
+    lib.warnIf (warn && hasFailedAssertions)
+      "Package ${finalAttrs.finalPackage.name} is unsupported on this platform due to the following failed assertions:${failedAssertionsString}"
+      (
+        lib.optionals hasFailedAssertions (
+          lib.unique [
+            finalStdenv.buildPlatform.system
+            finalStdenv.hostPlatform.system
+            finalStdenv.targetPlatform.system
+          ]
+        )
+      );
+
+  /**
+    Returns a boolean indicating whether the package is broken as a result of `finalAttrs.passthru.brokenAssertions`,
+    optionally logging evaluation warnings for each reason.
+
+    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
+
+    NOTE: This function requires `finalAttrs.passthru.brokenAssertions` to be a list of assertions and
+    `finalAttrs.finalPackage.name` to be available.
+
+    # Type
+
+    ```
+    _mkMetaBroken :: (warn :: Bool) -> (finalAttrs :: AttrSet) -> Bool
+    ```
+
+    # Inputs
+
+    `warn`
+
+    : A boolean indicating whether to log warnings
+
+    `finalAttrs`
+
+    : The final attributes of the package
+  */
+  _mkMetaBroken =
+    warn: finalAttrs:
+    let
+      failedAssertionsString = _cuda.lib._mkFailedAssertionsString finalAttrs.passthru.brokenAssertions;
+      hasFailedAssertions = failedAssertionsString != "";
+    in
+    lib.warnIf (warn && hasFailedAssertions)
+      "Package ${finalAttrs.finalPackage.name} is marked as broken due to the following failed assertions:${failedAssertionsString}"
+      hasFailedAssertions;
+}
diff --git a/pkgs/development/cuda-modules/_cuda/lib/redist.nix b/pkgs/development/cuda-modules/_cuda/lib/redist.nix
new file mode 100644
index 000000000000..a7053dc582c4
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/lib/redist.nix
@@ -0,0 +1,196 @@
+{ _cuda, lib }:
+{
+  /**
+    Returns a boolean indicating whether the provided redist system is supported by any of the provided redist systems.
+
+    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
+
+    # Type
+
+    ```
+    _redistSystemIsSupported
+      :: (redistSystem :: RedistSystem)
+      -> (redistSystems :: List RedistSystem)
+      -> Bool
+    ```
+
+    # Inputs
+
+    `redistSystem`
+
+    : The redist system to check
+
+    `redistSystems`
+
+    : The list of redist systems to check against
+
+    # Examples
+
+    :::{.example}
+    ## `cudaLib._redistSystemIsSupported` usage examples
+
+    ```nix
+    _redistSystemIsSupported "linux-x86_64" [ "linux-x86_64" ]
+    => true
+    ```
+
+    ```nix
+    _redistSystemIsSupported "linux-x86_64" [ "linux-aarch64" ]
+    => false
+    ```
+
+    ```nix
+    _redistSystemIsSupported "linux-x86_64" [ "linux-aarch64" "linux-x86_64" ]
+    => true
+    ```
+
+    ```nix
+    _redistSystemIsSupported "linux-x86_64" [ "linux-aarch64" "linux-all" ]
+    => true
+    ```
+    :::
+  */
+  _redistSystemIsSupported =
+    redistSystem: redistSystems:
+    lib.findFirst (
+      redistSystem':
+      redistSystem' == redistSystem || redistSystem' == "linux-all" || redistSystem' == "source"
+    ) null redistSystems != null;
+
+  /**
+    Maps a NVIDIA redistributable system to Nix systems.
+
+    NOTE: This function returns a list of systems because the redistributable systems `"linux-all"` and `"source"` can
+    be built on multiple systems.
+
+    NOTE: This function *will* be called by unsupported systems because `cudaPackages` is evaluated on all systems. As
+    such, we need to handle unsupported systems gracefully.
+
+    # Type
+
+    ```
+    getNixSystems :: (redistSystem :: RedistSystem) -> [String]
+    ```
+
+    # Inputs
+
+    `redistSystem`
+
+    : The NVIDIA redistributable system
+
+    # Examples
+
+    :::{.example}
+    ## `cudaLib.getNixSystems` usage examples
+
+    ```nix
+    getNixSystems "linux-sbsa"
+    => [ "aarch64-linux" ]
+    ```
+
+    ```nix
+    getNixSystems "linux-aarch64"
+    => [ "aarch64-linux" ]
+    ```
+    :::
+  */
+  getNixSystems =
+    redistSystem:
+    if redistSystem == "linux-x86_64" then
+      [ "x86_64-linux" ]
+    else if redistSystem == "linux-sbsa" || redistSystem == "linux-aarch64" then
+      [ "aarch64-linux" ]
+    else if redistSystem == "linux-all" || redistSystem == "source" then
+      [
+        "aarch64-linux"
+        "x86_64-linux"
+      ]
+    else
+      [ ];
+
+  /**
+    Maps a Nix system to a NVIDIA redistributable system.
+
+    NOTE: We swap out the default `linux-sbsa` redist (for server-grade ARM chips) with the `linux-aarch64` redist
+    (which is for Jetson devices) if we're building any Jetson devices. Since both are based on aarch64, we can only
+    have one or the other, otherwise there's an ambiguity as to which should be used.
+
+    NOTE: This function *will* be called by unsupported systems because `cudaPackages` is evaluated on all systems. As
+    such, we need to handle unsupported systems gracefully.
+
+    # Type
+
+    ```
+    getRedistSystem :: (hasJetsonCudaCapability :: Bool) -> (nixSystem :: String) -> String
+    ```
+
+    # Inputs
+
+    `hasJetsonCudaCapability`
+
+    : If configured for a Jetson device
+
+    `nixSystem`
+
+    : The Nix system
+
+    # Examples
+
+    :::{.example}
+    ## `cudaLib.getRedistSystem` usage examples
+
+    ```nix
+    getRedistSystem true "aarch64-linux"
+    => "linux-aarch64"
+    ```
+
+    ```nix
+    getRedistSystem false "aarch64-linux"
+    => "linux-sbsa"
+    ```
+    :::
+  */
+  getRedistSystem =
+    hasJetsonCudaCapability: nixSystem:
+    if nixSystem == "x86_64-linux" then
+      "linux-x86_64"
+    else if nixSystem == "aarch64-linux" then
+      if hasJetsonCudaCapability then "linux-aarch64" else "linux-sbsa"
+    else
+      "unsupported";
+
+  /**
+    Function to generate a URL for something in the redistributable tree.
+
+    # Type
+
+    ```
+    mkRedistUrl :: (redistName :: RedistName) -> (relativePath :: NonEmptyStr) -> RedistUrl
+    ```
+
+    # Inputs
+
+    `redistName`
+
+    : The name of the redistributable
+
+    `relativePath`
+
+    : The relative path to a file in the redistributable tree
+  */
+  mkRedistUrl =
+    redistName: relativePath:
+    lib.concatStringsSep "/" (
+      [ _cuda.db.redistUrlPrefix ]
+      ++ (
+        if redistName != "tensorrt" then
+          [
+            redistName
+            "redist"
+          ]
+        else
+          [ "machine-learning" ]
+      )
+      ++ [ relativePath ]
+    );
+}
diff --git a/pkgs/development/cuda-modules/_cuda/lib/strings.nix b/pkgs/development/cuda-modules/_cuda/lib/strings.nix
new file mode 100644
index 000000000000..f25157b4da4c
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/lib/strings.nix
@@ -0,0 +1,382 @@
+{ _cuda, lib }:
+let
+  cudaLib = _cuda.lib;
+in
+{
+  /**
+    Replaces dots in a string with underscores.
+
+    # Type
+
+    ```
+    dotsToUnderscores :: (str :: String) -> String
+    ```
+
+    # Inputs
+
+    `str`
+
+    : The string for which dots shall be replaced by underscores
+
+    # Examples
+
+    :::{.example}
+    ## `cudaLib.dotsToUnderscores` usage examples
+
+    ```nix
+    dotsToUnderscores "1.2.3"
+    => "1_2_3"
+    ```
+    :::
+  */
+  dotsToUnderscores = lib.replaceStrings [ "." ] [ "_" ];
+
+  /**
+    Removes the dots from a string.
+
+    # Type
+
+    ```
+    dropDots :: (str :: String) -> String
+    ```
+
+    # Inputs
+
+    `str`
+
+    : The string to remove dots from
+
+    # Examples
+
+    :::{.example}
+    ## `cudaLib.dropDots` usage examples
+
+    ```nix
+    dropDots "1.2.3"
+    => "123"
+    ```
+    :::
+  */
+  dropDots = lib.replaceStrings [ "." ] [ "" ];
+
+  /**
+    Produces an attribute set of useful data and functionality for packaging CUDA software within Nixpkgs.
+
+    # Type
+
+    ```
+    formatCapabilities
+      :: { cudaCapabilityToInfo :: AttrSet CudaCapability CudaCapabilityInfo
+         , cudaCapabilities :: List CudaCapability
+         , cudaForwardCompat :: Bool
+         }
+      -> { cudaCapabilities :: List CudaCapability
+         , cudaForwardCompat :: Bool
+         , gencode :: List String
+         , realArches :: List String
+         , virtualArches :: List String
+         , archNames :: List String
+         , arches :: List String
+         , gencodeString :: String
+         , cmakeCudaArchitecturesString :: String
+         }
+    ```
+
+    # Inputs
+
+    `cudaCapabilityToInfo`
+
+    : A mapping of CUDA capabilities to their information
+
+    `cudaCapabilities`
+
+    : A list of CUDA capabilities to use
+
+    `cudaForwardCompat`
+
+    : A boolean indicating whether to include the forward compatibility gencode (+PTX) to support future GPU
+      generations
+  */
+  formatCapabilities =
+    {
+      cudaCapabilityToInfo,
+      cudaCapabilities,
+      cudaForwardCompat,
+    }:
+    let
+      /**
+        The real architectures for the given CUDA capabilities.
+
+        # Type
+
+        ```
+        realArches :: List String
+        ```
+      */
+      realArches = lib.map cudaLib.mkRealArchitecture cudaCapabilities;
+
+      /**
+        The virtual architectures for the given CUDA capabilities.
+
+        These are typically used for forward compatibility, when trying to support an architecture newer than the CUDA
+        version allows.
+
+        # Type
+
+        ```
+        virtualArches :: List String
+        ```
+      */
+      virtualArches = lib.map cudaLib.mkVirtualArchitecture cudaCapabilities;
+
+      /**
+        The gencode flags for the given CUDA capabilities.
+
+        # Type
+
+        ```
+        gencode :: List String
+        ```
+      */
+      gencode =
+        let
+          base = lib.map (cudaLib.mkGencodeFlag "sm") cudaCapabilities;
+          forward = cudaLib.mkGencodeFlag "compute" (lib.last cudaCapabilities);
+        in
+        base ++ lib.optionals cudaForwardCompat [ forward ];
+    in
+    {
+      inherit
+        cudaCapabilities
+        cudaForwardCompat
+        gencode
+        realArches
+        virtualArches
+        ;
+
+      /**
+        The architecture names for the given CUDA capabilities.
+
+        # Type
+
+        ```
+        archNames :: List String
+        ```
+      */
+      # E.g. [ "Ampere" "Turing" ]
+      archNames = lib.pipe cudaCapabilities [
+        (lib.map (cudaCapability: cudaCapabilityToInfo.${cudaCapability}.archName))
+        lib.unique
+        lib.naturalSort
+      ];
+
+      /**
+        The architectures for the given CUDA capabilities, including both real and virtual architectures.
+
+        When `cudaForwardCompat` is enabled, the last architecture in the list is used as the forward compatibility architecture.
+
+        # Type
+
+        ```
+        arches :: List String
+        ```
+      */
+      # E.g. [ "sm_75" "sm_86" "compute_86" ]
+      arches = realArches ++ lib.optionals cudaForwardCompat [ (lib.last virtualArches) ];
+
+      /**
+        The CMake-compatible CUDA architectures string for the given CUDA capabilities.
+
+        # Type
+
+        ```
+        cmakeCudaArchitecturesString :: String
+        ```
+      */
+      cmakeCudaArchitecturesString = cudaLib.mkCmakeCudaArchitecturesString cudaCapabilities;
+
+      /**
+        The gencode string for the given CUDA capabilities.
+
+        # Type
+
+        ```
+        gencodeString :: String
+        ```
+      */
+      gencodeString = lib.concatStringsSep " " gencode;
+    };
+
+  /**
+    Produces a CMake-compatible CUDA architecture string from a list of CUDA capabilities.
+
+    # Type
+
+    ```
+    mkCmakeCudaArchitecturesString :: (cudaCapabilities :: List String) -> String
+    ```
+
+    # Inputs
+
+    `cudaCapabilities`
+
+    : The CUDA capabilities to convert
+
+    # Examples
+
+    :::{.example}
+    ## `cudaLib.mkCmakeCudaArchitecturesString` usage examples
+
+    ```nix
+    mkCmakeCudaArchitecturesString [ "8.9" "10.0a" ]
+    => "89;100a"
+    ```
+    :::
+  */
+  mkCmakeCudaArchitecturesString = lib.concatMapStringsSep ";" cudaLib.dropDots;
+
+  /**
+    Produces a gencode flag from a CUDA capability.
+
+    # Type
+
+    ```
+    mkGencodeFlag :: (archPrefix :: String) -> (cudaCapability :: String) -> String
+    ```
+
+    # Inputs
+
+    `archPrefix`
+
+    : The architecture prefix to use for the `code` field
+
+    `cudaCapability`
+
+    : The CUDA capability to convert
+
+    # Examples
+
+    :::{.example}
+    ## `cudaLib.mkGencodeFlag` usage examples
+
+    ```nix
+    mkGencodeFlag "sm" "8.9"
+    => "-gencode=arch=compute_89,code=sm_89"
+    ```
+
+    ```nix
+    mkGencodeFlag "compute" "10.0a"
+    => "-gencode=arch=compute_100a,code=compute_100a"
+    ```
+    :::
+  */
+  mkGencodeFlag =
+    archPrefix: cudaCapability:
+    let
+      cap = cudaLib.dropDots cudaCapability;
+    in
+    "-gencode=arch=compute_${cap},code=${archPrefix}_${cap}";
+
+  /**
+    Produces a real architecture string from a CUDA capability.
+
+    # Type
+
+    ```
+    mkRealArchitecture :: (cudaCapability :: String) -> String
+    ```
+
+    # Inputs
+
+    `cudaCapability`
+
+    : The CUDA capability to convert
+
+    # Examples
+
+    :::{.example}
+    ## `cudaLib.mkRealArchitecture` usage examples
+
+    ```nix
+    mkRealArchitecture "8.9"
+    => "sm_89"
+    ```
+
+    ```nix
+    mkRealArchitecture "10.0a"
+    => "sm_100a"
+    ```
+    :::
+  */
+  mkRealArchitecture = cudaCapability: "sm_" + cudaLib.dropDots cudaCapability;
+
+  /**
+    Create a versioned attribute name from a version by replacing dots with underscores.
+
+    # Type
+
+    ```
+    mkVersionedName :: (name :: String) -> (version :: Version) -> String
+    ```
+
+    # Inputs
+
+    `name`
+
+    : The name to use
+
+    `version`
+
+    : The version to use
+
+    # Examples
+
+    :::{.example}
+    ## `cudaLib.mkVersionedName` usage examples
+
+    ```nix
+    mkVersionedName "hello" "1.2.3"
+    => "hello_1_2_3"
+    ```
+
+    ```nix
+    mkVersionedName "cudaPackages" "12.8"
+    => "cudaPackages_12_8"
+    ```
+    :::
+  */
+  mkVersionedName = name: version: "${name}_${cudaLib.dotsToUnderscores version}";
+
+  /**
+    Produces a virtual architecture string from a CUDA capability.
+
+    # Type
+
+    ```
+    mkVirtualArchitecture :: (cudaCapability :: String) -> String
+    ```
+
+    # Inputs
+
+    `cudaCapability`
+
+    : The CUDA capability to convert
+
+    # Examples
+
+    :::{.example}
+    ## `cudaLib.mkVirtualArchitecture` usage examples
+
+    ```nix
+    mkVirtualArchitecture "8.9"
+    => "compute_89"
+    ```
+
+    ```nix
+    mkVirtualArchitecture "10.0a"
+    => "compute_100a"
+    ```
+    :::
+  */
+  mkVirtualArchitecture = cudaCapability: "compute_" + cudaLib.dropDots cudaCapability;
+}
diff --git a/pkgs/development/cuda-modules/_cuda/lib/versions.nix b/pkgs/development/cuda-modules/_cuda/lib/versions.nix
new file mode 100644
index 000000000000..e231f795f13f
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/lib/versions.nix
@@ -0,0 +1,79 @@
+{ _cuda, lib }:
+let
+  cudaLib = _cuda.lib;
+in
+{
+  /**
+    Extracts the major, minor, and patch version from a string.
+
+    # Type
+
+    ```
+    majorMinorPatch :: (version :: String) -> String
+    ```
+
+    # Inputs
+
+    `version`
+
+    : The version string
+
+    # Examples
+
+    :::{.example}
+    ## `_cuda.lib.majorMinorPatch` usage examples
+
+    ```nix
+    majorMinorPatch "11.0.3.4"
+    => "11.0.3"
+    ```
+    :::
+  */
+  majorMinorPatch = cudaLib.trimComponents 3;
+
+  /**
+    Get a version string with no more than than the specified number of components.
+
+    # Type
+
+    ```
+    trimComponents :: (numComponents :: Integer) -> (version :: String) -> String
+    ```
+
+    # Inputs
+
+    `numComponents`
+    : A positive integer corresponding to the maximum number of components to keep
+
+    `version`
+    : A version string
+
+    # Examples
+
+    :::{.example}
+    ## `_cuda.lib.trimComponents` usage examples
+
+    ```nix
+    trimComponents 1 "1.2.3.4"
+    => "1"
+    ```
+
+    ```nix
+    trimComponents 3 "1.2.3.4"
+    => "1.2.3"
+    ```
+
+    ```nix
+    trimComponents 9 "1.2.3.4"
+    => "1.2.3.4"
+    ```
+    :::
+  */
+  trimComponents =
+    n: v:
+    lib.pipe v [
+      lib.splitVersion
+      (lib.take n)
+      (lib.concatStringsSep ".")
+    ];
+}
diff --git a/pkgs/development/cuda-modules/cusparselt/extension.nix b/pkgs/development/cuda-modules/cusparselt/extension.nix
index 56308973c341..f53405e3d099 100644
--- a/pkgs/development/cuda-modules/cusparselt/extension.nix
+++ b/pkgs/development/cuda-modules/cusparselt/extension.nix
@@ -69,7 +69,7 @@ let
   # Patch version changes should not break the build, so we only use major and minor
   # computeName :: RedistribRelease -> String
   computeName =
-    { version, ... }: cudaLib.utils.mkVersionedName redistName (lib.versions.majorMinor version);
+    { version, ... }: cudaLib.mkVersionedName redistName (lib.versions.majorMinor version);
 in
 final: _:
 let
diff --git a/pkgs/development/cuda-modules/cutensor/extension.nix b/pkgs/development/cuda-modules/cutensor/extension.nix
index 5f59cfb15bb6..57de518aa7ac 100644
--- a/pkgs/development/cuda-modules/cutensor/extension.nix
+++ b/pkgs/development/cuda-modules/cutensor/extension.nix
@@ -108,7 +108,7 @@ let
   # Patch version changes should not break the build, so we only use major and minor
   # computeName :: RedistribRelease -> String
   computeName =
-    { version, ... }: cudaLib.utils.mkVersionedName redistName (lib.versions.majorMinor version);
+    { version, ... }: cudaLib.mkVersionedName redistName (lib.versions.majorMinor version);
 in
 final: _:
 let
diff --git a/pkgs/development/cuda-modules/fixups/cuda_compat.nix b/pkgs/development/cuda-modules/fixups/cuda_compat.nix
deleted file mode 100644
index 1f5736ba059a..000000000000
--- a/pkgs/development/cuda-modules/fixups/cuda_compat.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ flags, lib }:
-prevAttrs: {
-  autoPatchelfIgnoreMissingDeps = prevAttrs.autoPatchelfIgnoreMissingDeps or [ ] ++ [
-    "libnvrm_gpu.so"
-    "libnvrm_mem.so"
-    "libnvdla_runtime.so"
-  ];
-  # `cuda_compat` only works on aarch64-linux, and only when building for Jetson devices.
-  badPlatformsConditions = prevAttrs.badPlatformsConditions or { } // {
-    "Trying to use cuda_compat on aarch64-linux targeting non-Jetson devices" = !flags.isJetsonBuild;
-  };
-}
diff --git a/pkgs/development/cuda-modules/fixups/cuda_cudart.nix b/pkgs/development/cuda-modules/fixups/cuda_cudart.nix
deleted file mode 100644
index 67b45ece2026..000000000000
--- a/pkgs/development/cuda-modules/fixups/cuda_cudart.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-# TODO(@connorbaker): cuda_cudart.dev depends on crt/host_config.h, which is from
-# (getDev cuda_nvcc). It would be nice to be able to encode that.
-{ addDriverRunpath, lib }:
-prevAttrs: {
-  # Remove once cuda-find-redist-features has a special case for libcuda
-  outputs =
-    prevAttrs.outputs or [ ]
-    ++ lib.lists.optionals (!(builtins.elem "stubs" prevAttrs.outputs)) [ "stubs" ];
-
-  allowFHSReferences = false;
-
-  # The libcuda stub's pkg-config doesn't follow the general pattern:
-  postPatch =
-    prevAttrs.postPatch or ""
-    + ''
-      while IFS= read -r -d $'\0' path; do
-        sed -i \
-          -e "s|^libdir\s*=.*/lib\$|libdir=''${!outputLib}/lib/stubs|" \
-          -e "s|^Libs\s*:\(.*\)\$|Libs: \1 -Wl,-rpath,${addDriverRunpath.driverLink}/lib|" \
-          "$path"
-      done < <(find -iname 'cuda-*.pc' -print0)
-    ''
-    # Namelink may not be enough, add a soname.
-    # Cf. https://gitlab.kitware.com/cmake/cmake/-/issues/25536
-    + ''
-      if [[ -f lib/stubs/libcuda.so && ! -f lib/stubs/libcuda.so.1 ]]; then
-        ln -s libcuda.so lib/stubs/libcuda.so.1
-      fi
-    '';
-
-  postFixup =
-    prevAttrs.postFixup or ""
-    + ''
-      moveToOutput lib/stubs "$stubs"
-      ln -s "$stubs"/lib/stubs/* "$stubs"/lib/
-      ln -s "$stubs"/lib/stubs "''${!outputLib}/lib/stubs"
-    '';
-}
diff --git a/pkgs/development/cuda-modules/fixups/cuda_demo_suite.nix b/pkgs/development/cuda-modules/fixups/cuda_demo_suite.nix
deleted file mode 100644
index 817f9d1a0302..000000000000
--- a/pkgs/development/cuda-modules/fixups/cuda_demo_suite.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  libglut,
-  libcufft,
-  libcurand,
-  libGLU,
-  libglvnd,
-  libgbm,
-}:
-prevAttrs: {
-  buildInputs = prevAttrs.buildInputs or [ ] ++ [
-    libglut
-    libcufft
-    libcurand
-    libGLU
-    libglvnd
-    libgbm
-  ];
-}
diff --git a/pkgs/development/cuda-modules/fixups/cuda_gdb.nix b/pkgs/development/cuda-modules/fixups/cuda_gdb.nix
deleted file mode 100644
index c76e8e131c9d..000000000000
--- a/pkgs/development/cuda-modules/fixups/cuda_gdb.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  cudaAtLeast,
-  gmp,
-  expat,
-  libxcrypt-legacy,
-  ncurses6,
-  python310,
-  python311,
-  python312,
-  stdenv,
-  lib,
-}:
-prevAttrs: {
-  buildInputs =
-    prevAttrs.buildInputs or [ ]
-    # x86_64 only needs gmp from 12.0 and on
-    ++ lib.lists.optionals (cudaAtLeast "12.0") [ gmp ]
-    # Additional dependencies for CUDA 12.5 and later, which
-    # support multiple Python versions.
-    ++ lib.lists.optionals (cudaAtLeast "12.5") [
-      libxcrypt-legacy
-      ncurses6
-      python310
-      python311
-      python312
-    ]
-    # aarch64,sbsa needs expat
-    ++ lib.lists.optionals (stdenv.hostPlatform.isAarch64) [ expat ];
-
-  installPhase =
-    prevAttrs.installPhase or ""
-    # Python 3.8 is not in nixpkgs anymore, delete Python 3.8 cuda-gdb support
-    # to avoid autopatchelf failing to find libpython3.8.so.
-    + lib.optionalString (cudaAtLeast "12.5") ''
-      find $bin -name '*python3.8*' -delete
-      find $bin -name '*python3.9*' -delete
-    '';
-}
diff --git a/pkgs/development/cuda-modules/fixups/cuda_nvcc.nix b/pkgs/development/cuda-modules/fixups/cuda_nvcc.nix
deleted file mode 100644
index 9ffa5880e140..000000000000
--- a/pkgs/development/cuda-modules/fixups/cuda_nvcc.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  backendStdenv,
-  cudaOlder,
-  setupCudaHook,
-}:
-prevAttrs: {
-  # Merge "bin" and "dev" into "out" to avoid circular references
-  outputs = builtins.filter (
-    x:
-    !(builtins.elem x [
-      "dev"
-      "bin"
-    ])
-  ) prevAttrs.outputs or [ ];
-
-  # Patch the nvcc.profile.
-  # Syntax:
-  # - `=` for assignment,
-  # - `?=` for conditional assignment,
-  # - `+=` to "prepend",
-  # - `=+` to "append".
-
-  # Cf. https://web.archive.org/web/20230308044351/https://arcb.csc.ncsu.edu/~mueller/cluster/nvidia/2.0/nvcc_2.0.pdf
-
-  # We set all variables with the lowest priority (=+), but we do force
-  # nvcc to use the fixed backend toolchain. Cf. comments in
-  # backend-stdenv.nix
-
-  postPatch =
-    prevAttrs.postPatch or ""
-    + ''
-      substituteInPlace bin/nvcc.profile \
-        --replace-fail \
-          '$(TOP)/$(_TARGET_DIR_)/include' \
-          "''${!outputDev}/include"
-    ''
-    # Additional patching required pre-CUDA 12.5.
-    + lib.optionalString (cudaOlder "12.5") ''
-      substituteInPlace bin/nvcc.profile \
-        --replace-fail \
-          '$(TOP)/$(_NVVM_BRANCH_)' \
-          "''${!outputBin}/nvvm"
-    ''
-    + ''
-      cat << EOF >> bin/nvcc.profile
-
-      # Fix a compatible backend compiler
-      PATH += "${backendStdenv.cc}/bin":
-
-      # Expose the split-out nvvm
-      LIBRARIES =+ "-L''${!outputBin}/nvvm/lib"
-      INCLUDES =+ "-I''${!outputBin}/nvvm/include"
-      EOF
-    '';
-
-  # Entries here will be in nativeBuildInputs when cuda_nvcc is in nativeBuildInputs.
-  propagatedBuildInputs = prevAttrs.propagatedBuildInputs or [ ] ++ [ setupCudaHook ];
-
-  postInstall =
-    prevAttrs.postInstall or ""
-    + ''
-      moveToOutput "nvvm" "''${!outputBin}"
-    '';
-
-  # The nvcc and cicc binaries contain hard-coded references to /usr
-  allowFHSReferences = true;
-
-  meta = prevAttrs.meta or { } // {
-    mainProgram = "nvcc";
-  };
-}
diff --git a/pkgs/development/cuda-modules/fixups/cuda_nvprof.nix b/pkgs/development/cuda-modules/fixups/cuda_nvprof.nix
deleted file mode 100644
index 7452e41bad7b..000000000000
--- a/pkgs/development/cuda-modules/fixups/cuda_nvprof.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ cuda_cupti }: prevAttrs: { buildInputs = prevAttrs.buildInputs or [ ] ++ [ cuda_cupti ]; }
diff --git a/pkgs/development/cuda-modules/fixups/cuda_sanitizer_api.nix b/pkgs/development/cuda-modules/fixups/cuda_sanitizer_api.nix
deleted file mode 100644
index df0019f4d827..000000000000
--- a/pkgs/development/cuda-modules/fixups/cuda_sanitizer_api.nix
+++ /dev/null
@@ -1 +0,0 @@
-_: _: { outputs = [ "out" ]; }
diff --git a/pkgs/development/cuda-modules/fixups/cudnn.nix b/pkgs/development/cuda-modules/fixups/cudnn.nix
deleted file mode 100644
index 489142ba2d47..000000000000
--- a/pkgs/development/cuda-modules/fixups/cudnn.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  cudaOlder,
-  cudatoolkit,
-  cudaMajorMinorVersion,
-  fetchurl,
-  lib,
-  libcublas ? null, # cuDNN uses CUDA Toolkit on old releases, where libcublas is not available.
-  patchelf,
-  zlib,
-}:
-let
-  inherit (lib)
-    lists
-    maintainers
-    meta
-    strings
-    ;
-in
-finalAttrs: prevAttrs: {
-  src = fetchurl { inherit (finalAttrs.passthru.redistribRelease) hash url; };
-
-  # Useful for inspecting why something went wrong.
-  badPlatformsConditions =
-    let
-      cudaTooOld = cudaOlder finalAttrs.passthru.featureRelease.minCudaVersion;
-      cudaTooNew =
-        (finalAttrs.passthru.featureRelease.maxCudaVersion != null)
-        && strings.versionOlder finalAttrs.passthru.featureRelease.maxCudaVersion cudaMajorMinorVersion;
-    in
-    prevAttrs.badPlatformsConditions or { }
-    // {
-      "CUDA version is too old" = cudaTooOld;
-      "CUDA version is too new" = cudaTooNew;
-    };
-
-  buildInputs =
-    prevAttrs.buildInputs or [ ]
-    ++ [ zlib ]
-    ++ lists.optionals finalAttrs.passthru.useCudatoolkitRunfile [ cudatoolkit ]
-    ++ lists.optionals (!finalAttrs.passthru.useCudatoolkitRunfile) [ (libcublas.lib or null) ];
-
-  # Tell autoPatchelf about runtime dependencies. *_infer* libraries only
-  # exist in CuDNN 8.
-  # NOTE: Versions from CUDNN releases have four components.
-  postFixup =
-    prevAttrs.postFixup or ""
-    +
-      strings.optionalString
-        (
-          strings.versionAtLeast finalAttrs.version "8.0.5.0"
-          && strings.versionOlder finalAttrs.version "9.0.0.0"
-        )
-        ''
-          ${meta.getExe patchelf} $lib/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
-          ${meta.getExe patchelf} $lib/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
-        '';
-
-  passthru = prevAttrs.passthru or { } // {
-    useCudatoolkitRunfile = cudaOlder "11.3.999";
-  };
-
-  meta = prevAttrs.meta or { } // {
-    homepage = "https://developer.nvidia.com/cudnn";
-    maintainers =
-      prevAttrs.meta.maintainers or [ ]
-      ++ (with maintainers; [
-        mdaiter
-        samuela
-        connorbaker
-      ]);
-    # TODO(@connorbaker): Temporary workaround to avoid changing the derivation hash since introducing more
-    # brokenConditions would change the derivation as they're top-level and __structuredAttrs is set.
-    broken =
-      prevAttrs.meta.broken or false || (finalAttrs.passthru.useCudatoolkitRunfile && libcublas == null);
-    teams = prevAttrs.meta.teams or [ ];
-    license = {
-      shortName = "cuDNN EULA";
-      fullName = "NVIDIA cuDNN Software License Agreement (EULA)";
-      url = "https://docs.nvidia.com/deeplearning/sdk/cudnn-sla/index.html#supplement";
-      free = false;
-      redistributable = !finalAttrs.passthru.useCudatoolkitRunfile;
-    };
-  };
-}
diff --git a/pkgs/development/cuda-modules/fixups/default.nix b/pkgs/development/cuda-modules/fixups/default.nix
deleted file mode 100644
index a5ec4a90e817..000000000000
--- a/pkgs/development/cuda-modules/fixups/default.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-let
-  lib = import ../../../../lib;
-in
-lib.concatMapAttrs (
-  fileName: _type:
-  let
-    # Fixup is in `./${attrName}.nix` or in `./${fileName}/default.nix`:
-    attrName = lib.removeSuffix ".nix" fileName;
-    fixup = import (./. + "/${fileName}");
-    isFixup = fileName != "default.nix";
-  in
-  lib.optionalAttrs isFixup { ${attrName} = fixup; }
-) (builtins.readDir ./.)
diff --git a/pkgs/development/cuda-modules/fixups/driver_assistant.nix b/pkgs/development/cuda-modules/fixups/driver_assistant.nix
deleted file mode 100644
index e9c50b2f4eaf..000000000000
--- a/pkgs/development/cuda-modules/fixups/driver_assistant.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-_: prevAttrs: {
-  badPlatformsConditions = prevAttrs.badPlatformsConditions or { } // {
-    "Package is not supported; use drivers from linuxPackages" = true;
-  };
-}
diff --git a/pkgs/development/cuda-modules/fixups/fabricmanager.nix b/pkgs/development/cuda-modules/fixups/fabricmanager.nix
deleted file mode 100644
index fa2073ce002a..000000000000
--- a/pkgs/development/cuda-modules/fixups/fabricmanager.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ zlib }: prevAttrs: { buildInputs = prevAttrs.buildInputs or [ ] ++ [ zlib ]; }
diff --git a/pkgs/development/cuda-modules/fixups/imex.nix b/pkgs/development/cuda-modules/fixups/imex.nix
deleted file mode 100644
index fa2073ce002a..000000000000
--- a/pkgs/development/cuda-modules/fixups/imex.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ zlib }: prevAttrs: { buildInputs = prevAttrs.buildInputs or [ ] ++ [ zlib ]; }
diff --git a/pkgs/development/cuda-modules/fixups/libcufile.nix b/pkgs/development/cuda-modules/fixups/libcufile.nix
deleted file mode 100644
index fe6d52c76d57..000000000000
--- a/pkgs/development/cuda-modules/fixups/libcufile.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  cudaOlder,
-  lib,
-  libcublas,
-  numactl,
-  rdma-core,
-}:
-prevAttrs: {
-  buildInputs = prevAttrs.buildInputs or [ ] ++ [
-    libcublas
-    numactl
-    rdma-core
-  ];
-  # Before 11.7 libcufile depends on itself for some reason.
-  autoPatchelfIgnoreMissingDeps =
-    prevAttrs.autoPatchelfIgnoreMissingDeps or [ ]
-    ++ lib.lists.optionals (cudaOlder "11.7") [ "libcufile.so.0" ];
-}
diff --git a/pkgs/development/cuda-modules/fixups/libcusolver.nix b/pkgs/development/cuda-modules/fixups/libcusolver.nix
deleted file mode 100644
index 90378d67e09f..000000000000
--- a/pkgs/development/cuda-modules/fixups/libcusolver.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  cudaAtLeast,
-  lib,
-  libcublas,
-  libcusparse ? null,
-  libnvjitlink ? null,
-}:
-prevAttrs: {
-  buildInputs =
-    prevAttrs.buildInputs or [ ]
-    # Always depends on this
-    ++ [ libcublas ]
-    # Dependency from 12.0 and on
-    ++ lib.lists.optionals (cudaAtLeast "12.0") [ libnvjitlink ]
-    # Dependency from 12.1 and on
-    ++ lib.lists.optionals (cudaAtLeast "12.1") [ libcusparse ];
-
-  brokenConditions = prevAttrs.brokenConditions or { } // {
-    "libnvjitlink missing (CUDA >= 12.0)" =
-      !(cudaAtLeast "12.0" -> (libnvjitlink != null && libnvjitlink != null));
-    "libcusparse missing (CUDA >= 12.1)" =
-      !(cudaAtLeast "12.1" -> (libcusparse != null && libcusparse != null));
-  };
-}
diff --git a/pkgs/development/cuda-modules/fixups/libcusparse.nix b/pkgs/development/cuda-modules/fixups/libcusparse.nix
deleted file mode 100644
index 45893e0ca6de..000000000000
--- a/pkgs/development/cuda-modules/fixups/libcusparse.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{
-  cudaAtLeast,
-  lib,
-  libnvjitlink ? null,
-}:
-prevAttrs: {
-  buildInputs =
-    prevAttrs.buildInputs or [ ]
-    # Dependency from 12.0 and on
-    ++ lib.lists.optionals (cudaAtLeast "12.0") [ libnvjitlink ];
-
-  brokenConditions = prevAttrs.brokenConditions or { } // {
-    "libnvjitlink missing (CUDA >= 12.0)" =
-      !(cudaAtLeast "12.0" -> (libnvjitlink != null && libnvjitlink != null));
-  };
-}
diff --git a/pkgs/development/cuda-modules/fixups/libcusparse_lt.nix b/pkgs/development/cuda-modules/fixups/libcusparse_lt.nix
deleted file mode 100644
index d4e26c533e70..000000000000
--- a/pkgs/development/cuda-modules/fixups/libcusparse_lt.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  cuda_cudart ? null,
-  cudaAtLeast,
-  cudaOlder,
-  cudatoolkit,
-  lib,
-  libcublas ? null,
-}:
-finalAttrs: prevAttrs: {
-  buildInputs =
-    prevAttrs.buildInputs or [ ]
-    ++ lib.optionals (cudaOlder "11.4") [ cudatoolkit ]
-    ++ lib.optionals (cudaAtLeast "11.4") (
-      [ (libcublas.lib or null) ]
-      # For some reason, the 1.4.x release of cusparselt requires the cudart library.
-      ++ lib.optionals (lib.hasPrefix "1.4" finalAttrs.version) [ (cuda_cudart.lib or null) ]
-    );
-  meta = prevAttrs.meta or { } // {
-    description = "cuSPARSELt: A High-Performance CUDA Library for Sparse Matrix-Matrix Multiplication";
-    homepage = "https://developer.nvidia.com/cusparselt-downloads";
-    # TODO(@connorbaker): Temporary workaround to avoid changing the derivation hash since introducing more
-    # brokenConditions would change the derivation as they're top-level and __structuredAttrs is set.
-    broken =
-      prevAttrs.meta.broken or false
-      || (
-        cudaAtLeast "11.4"
-        && (libcublas == null || (lib.hasPrefix "1.4" finalAttrs.version && cuda_cudart == null))
-      );
-    maintainers = prevAttrs.meta.maintainers or [ ] ++ [ lib.maintainers.sepiabrown ];
-    teams = prevAttrs.meta.teams or [ ];
-    license = lib.licenses.unfreeRedistributable // {
-      shortName = "cuSPARSELt EULA";
-      fullName = "cuSPARSELt SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
-      url = "https://docs.nvidia.com/cuda/cusparselt/license.html";
-    };
-  };
-}
diff --git a/pkgs/development/cuda-modules/fixups/libcutensor.nix b/pkgs/development/cuda-modules/fixups/libcutensor.nix
deleted file mode 100644
index 1e3e503eb926..000000000000
--- a/pkgs/development/cuda-modules/fixups/libcutensor.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  cuda_cudart ? null,
-  cudaAtLeast,
-  cudaOlder,
-  cudatoolkit,
-  lib,
-  libcublas ? null,
-}:
-finalAttrs: prevAttrs: {
-  buildInputs =
-    prevAttrs.buildInputs or [ ]
-    ++ lib.optionals (cudaOlder "11.4") [ cudatoolkit ]
-    ++ lib.optionals (cudaAtLeast "11.4") (
-      [ (libcublas.lib or null) ]
-      # For some reason, the 1.4.x release of cuTENSOR requires the cudart library.
-      ++ lib.optionals (lib.hasPrefix "1.4" finalAttrs.version) [ (cuda_cudart.lib or null) ]
-    );
-  meta = prevAttrs.meta or { } // {
-    description = "cuTENSOR: A High-Performance CUDA Library For Tensor Primitives";
-    homepage = "https://developer.nvidia.com/cutensor";
-    # TODO(@connorbaker): Temporary workaround to avoid changing the derivation hash since introducing more
-    # brokenConditions would change the derivation as they're top-level and __structuredAttrs is set.
-    broken =
-      prevAttrs.meta.broken or false
-      || (
-        cudaAtLeast "11.4"
-        && (libcublas == null || (lib.hasPrefix "1.4" finalAttrs.version && cuda_cudart == null))
-      );
-    maintainers = prevAttrs.meta.maintainers or [ ] ++ [ lib.maintainers.obsidian-systems-maintenance ];
-    teams = prevAttrs.meta.teams;
-    license = lib.licenses.unfreeRedistributable // {
-      shortName = "cuTENSOR EULA";
-      fullName = "cuTENSOR SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
-      url = "https://docs.nvidia.com/cuda/cutensor/license.html";
-    };
-  };
-}
diff --git a/pkgs/development/cuda-modules/fixups/nsight_compute.nix b/pkgs/development/cuda-modules/fixups/nsight_compute.nix
deleted file mode 100644
index babb54fdd0c7..000000000000
--- a/pkgs/development/cuda-modules/fixups/nsight_compute.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  qt5 ? null,
-  qt6 ? null,
-  rdma-core,
-  stdenv,
-}:
-prevAttrs:
-let
-  inherit (lib.strings) versionOlder versionAtLeast;
-  inherit (prevAttrs) version;
-  qt = if versionOlder version "2022.2.0" then qt5 else qt6;
-  qtwayland =
-    if lib.versions.major qt.qtbase.version == "5" then
-      lib.getBin qt.qtwayland
-    else
-      lib.getLib qt.qtwayland;
-  inherit (qt) wrapQtAppsHook qtwebview;
-  archDir =
-    {
-      aarch64-linux = "linux-desktop-t210-a64";
-      x86_64-linux = "linux-desktop-glibc_2_11_3-x64";
-    }
-    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-in
-{
-  nativeBuildInputs = prevAttrs.nativeBuildInputs or [ ] ++ [ wrapQtAppsHook ];
-  buildInputs = prevAttrs.buildInputs or [ ] ++ [
-    qtwayland
-    qtwebview
-    (qt.qtwebengine or qt.full)
-    rdma-core
-  ];
-  dontWrapQtApps = true;
-  preInstall =
-    prevAttrs.preInstall or ""
-    + ''
-      rm -rf host/${archDir}/Mesa/
-    '';
-  postInstall =
-    prevAttrs.postInstall or ""
-    + ''
-      moveToOutput 'ncu' "''${!outputBin}/bin"
-      moveToOutput 'ncu-ui' "''${!outputBin}/bin"
-      moveToOutput 'host/${archDir}' "''${!outputBin}/bin"
-      moveToOutput 'target/${archDir}' "''${!outputBin}/bin"
-      wrapQtApp "''${!outputBin}/bin/host/${archDir}/ncu-ui.bin"
-    '';
-  preFixup =
-    prevAttrs.preFixup or ""
-    + ''
-      # lib needs libtiff.so.5, but nixpkgs provides libtiff.so.6
-      patchelf --replace-needed libtiff.so.5 libtiff.so "''${!outputBin}/bin/host/${archDir}/Plugins/imageformats/libqtiff.so"
-    '';
-  autoPatchelfIgnoreMissingDeps = prevAttrs.autoPatchelfIgnoreMissingDeps or [ ] ++ [
-    "libnvidia-ml.so.1"
-  ];
-  brokenConditions = prevAttrs.brokenConditions or { } // {
-    "Qt 5 missing (<2022.2.0)" = !(versionOlder version "2022.2.0" -> qt5 != null);
-    "Qt 6 missing (>=2022.2.0)" = !(versionAtLeast version "2022.2.0" -> qt6 != null);
-  };
-}
diff --git a/pkgs/development/cuda-modules/fixups/nsight_systems.nix b/pkgs/development/cuda-modules/fixups/nsight_systems.nix
deleted file mode 100644
index 5f2319adfb75..000000000000
--- a/pkgs/development/cuda-modules/fixups/nsight_systems.nix
+++ /dev/null
@@ -1,128 +0,0 @@
-{
-  boost178,
-  cuda_cudart,
-  cudaOlder,
-  gst_all_1,
-  lib,
-  nss,
-  numactl,
-  pulseaudio,
-  qt5 ? null,
-  qt6 ? null,
-  rdma-core,
-  stdenv,
-  ucx,
-  wayland,
-  xorg,
-}:
-prevAttrs:
-let
-  inherit (lib.strings) versionOlder versionAtLeast;
-  inherit (prevAttrs) version;
-  qt = if lib.strings.versionOlder prevAttrs.version "2022.4.2.1" then qt5 else qt6;
-  qtwayland =
-    if lib.versions.major qt.qtbase.version == "5" then
-      lib.getBin qt.qtwayland
-    else
-      lib.getLib qt.qtwayland;
-  qtWaylandPlugins = "${qtwayland}/${qt.qtbase.qtPluginPrefix}";
-  hostDir =
-    {
-      aarch64-linux = "host-linux-armv8";
-      x86_64-linux = "host-linux-x64";
-    }
-    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-  targetDir =
-    {
-      aarch64-linux = "target-linux-sbsa-armv8";
-      x86_64-linux = "target-linux-x64";
-    }
-    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-  versionString = with lib.versions; "${majorMinor version}.${patch version}";
-in
-{
-  # An ad hoc replacement for
-  # https://github.com/ConnorBaker/cuda-redist-find-features/issues/11
-  env = prevAttrs.env or { } // {
-    rmPatterns =
-      prevAttrs.env.rmPatterns or ""
-      + toString [
-        "nsight-systems/${versionString}/${hostDir}/lib{arrow,jpeg}*"
-        "nsight-systems/${versionString}/${hostDir}/lib{ssl,ssh,crypto}*"
-        "nsight-systems/${versionString}/${hostDir}/libboost*"
-        "nsight-systems/${versionString}/${hostDir}/libexec"
-        "nsight-systems/${versionString}/${hostDir}/libstdc*"
-        "nsight-systems/${versionString}/${hostDir}/python/bin/python"
-        "nsight-systems/${versionString}/${hostDir}/Mesa"
-      ];
-  };
-  postPatch =
-    prevAttrs.postPatch or ""
-    + ''
-      for path in $rmPatterns; do
-        rm -r "$path"
-      done
-      patchShebangs nsight-systems
-    '';
-  nativeBuildInputs = prevAttrs.nativeBuildInputs or [ ] ++ [ qt.wrapQtAppsHook ];
-  dontWrapQtApps = true;
-  buildInputs = prevAttrs.buildInputs or [ ] ++ [
-    (qt.qtdeclarative or qt.full)
-    (qt.qtsvg or qt.full)
-    (qt.qtimageformats or qt.full)
-    (qt.qtpositioning or qt.full)
-    (qt.qtscxml or qt.full)
-    (qt.qttools or qt.full)
-    (qt.qtwebengine or qt.full)
-    (qt.qtwayland or qt.full)
-    boost178
-    cuda_cudart.stubs
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
-    nss
-    numactl
-    pulseaudio
-    qt.qtbase
-    qtWaylandPlugins
-    rdma-core
-    ucx
-    wayland
-    xorg.libXcursor
-    xorg.libXdamage
-    xorg.libXrandr
-    xorg.libXtst
-  ];
-
-  postInstall =
-    prevAttrs.postInstall or ""
-    # 1. Move dependencies of nsys, nsys-ui binaries to bin output
-    # 2. Fix paths in wrapper scripts
-    + ''
-      moveToOutput 'nsight-systems/${versionString}/${hostDir}' "''${!outputBin}"
-      moveToOutput 'nsight-systems/${versionString}/${targetDir}' "''${!outputBin}"
-      moveToOutput 'nsight-systems/${versionString}/bin' "''${!outputBin}"
-      substituteInPlace $bin/bin/nsys $bin/bin/nsys-ui \
-        --replace-fail 'nsight-systems-#VERSION_RSPLIT#' nsight-systems/${versionString}
-      wrapQtApp "$bin/nsight-systems/${versionString}/${hostDir}/nsys-ui.bin"
-    '';
-
-  preFixup =
-    prevAttrs.preFixup or ""
-    + ''
-      # lib needs libtiff.so.5, but nixpkgs provides libtiff.so.6
-      patchelf --replace-needed libtiff.so.5 libtiff.so $bin/nsight-systems/${versionString}/${hostDir}/Plugins/imageformats/libqtiff.so
-    '';
-
-  autoPatchelfIgnoreMissingDeps = prevAttrs.autoPatchelfIgnoreMissingDeps or [ ] ++ [
-    "libnvidia-ml.so.1"
-  ];
-
-  brokenConditions = prevAttrs.brokenConditions or { } // {
-    "Qt 5 missing (<2022.4.2.1)" = !(versionOlder version "2022.4.2.1" -> qt5 != null);
-    "Qt 6 missing (>=2022.4.2.1)" = !(versionAtLeast version "2022.4.2.1" -> qt6 != null);
-  };
-  badPlatformsConditions = prevAttrs.badPlatformsConditions or { } // {
-    # Older releases require boost 1.70, which is deprecated in Nixpkgs
-    "CUDA too old (<11.8)" = cudaOlder "11.8";
-  };
-}
diff --git a/pkgs/development/cuda-modules/fixups/nvidia_driver.nix b/pkgs/development/cuda-modules/fixups/nvidia_driver.nix
deleted file mode 100644
index e9c50b2f4eaf..000000000000
--- a/pkgs/development/cuda-modules/fixups/nvidia_driver.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-_: prevAttrs: {
-  badPlatformsConditions = prevAttrs.badPlatformsConditions or { } // {
-    "Package is not supported; use drivers from linuxPackages" = true;
-  };
-}
diff --git a/pkgs/development/cuda-modules/fixups/tensorrt.nix b/pkgs/development/cuda-modules/fixups/tensorrt.nix
deleted file mode 100644
index c55844eac0d9..000000000000
--- a/pkgs/development/cuda-modules/fixups/tensorrt.nix
+++ /dev/null
@@ -1,129 +0,0 @@
-{
-  cudaLib,
-  cudaOlder,
-  cudaPackages,
-  cudaMajorMinorVersion,
-  lib,
-  patchelf,
-  requireFile,
-  stdenv,
-}:
-let
-  inherit (lib)
-    attrsets
-    maintainers
-    meta
-    strings
-    versions
-    ;
-  inherit (stdenv) hostPlatform;
-  # targetArch :: String
-  targetArch = attrsets.attrByPath [ hostPlatform.system ] "unsupported" {
-    x86_64-linux = "x86_64-linux-gnu";
-    aarch64-linux = "aarch64-linux-gnu";
-  };
-in
-finalAttrs: prevAttrs: {
-  # Useful for inspecting why something went wrong.
-  brokenConditions =
-    let
-      cudaTooOld = cudaOlder finalAttrs.passthru.featureRelease.minCudaVersion;
-      cudaTooNew =
-        (finalAttrs.passthru.featureRelease.maxCudaVersion != null)
-        && strings.versionOlder finalAttrs.passthru.featureRelease.maxCudaVersion cudaMajorMinorVersion;
-      cudnnVersionIsSpecified = finalAttrs.passthru.featureRelease.cudnnVersion != null;
-      cudnnVersionSpecified = versions.majorMinor finalAttrs.passthru.featureRelease.cudnnVersion;
-      cudnnVersionProvided = versions.majorMinor finalAttrs.passthru.cudnn.version;
-      cudnnTooOld =
-        cudnnVersionIsSpecified && (strings.versionOlder cudnnVersionProvided cudnnVersionSpecified);
-      cudnnTooNew =
-        cudnnVersionIsSpecified && (strings.versionOlder cudnnVersionSpecified cudnnVersionProvided);
-    in
-    prevAttrs.brokenConditions or { }
-    // {
-      "CUDA version is too old" = cudaTooOld;
-      "CUDA version is too new" = cudaTooNew;
-      "CUDNN version is too old" = cudnnTooOld;
-      "CUDNN version is too new" = cudnnTooNew;
-    };
-
-  src = requireFile {
-    name = finalAttrs.passthru.redistribRelease.filename;
-    inherit (finalAttrs.passthru.redistribRelease) hash;
-    message = ''
-      To use the TensorRT derivation, you must join the NVIDIA Developer Program and
-      download the ${finalAttrs.version} TAR package for CUDA ${cudaMajorMinorVersion} from
-      ${finalAttrs.meta.homepage}.
-
-      Once you have downloaded the file, add it to the store with the following
-      command, and try building this derivation again.
-
-      $ nix-store --add-fixed sha256 ${finalAttrs.passthru.redistribRelease.filename}
-    '';
-  };
-
-  # We need to look inside the extracted output to get the files we need.
-  sourceRoot = "TensorRT-${finalAttrs.version}";
-
-  buildInputs = prevAttrs.buildInputs or [ ] ++ [ (finalAttrs.passthru.cudnn.lib or null) ];
-
-  preInstall =
-    prevAttrs.preInstall or ""
-    + strings.optionalString (targetArch != "unsupported") ''
-      # Replace symlinks to bin and lib with the actual directories from targets.
-      for dir in bin lib; do
-        rm "$dir"
-        mv "targets/${targetArch}/$dir" "$dir"
-      done
-
-      # Remove broken symlinks
-      for dir in include samples; do
-        rm "targets/${targetArch}/$dir" || :
-      done
-    '';
-
-  # Tell autoPatchelf about runtime dependencies.
-  postFixup =
-    let
-      versionTriple = "${versions.majorMinor finalAttrs.version}.${versions.patch finalAttrs.version}";
-    in
-    prevAttrs.postFixup or ""
-    + ''
-      ${meta.getExe' patchelf "patchelf"} --add-needed libnvinfer.so \
-        "$lib/lib/libnvinfer.so.${versionTriple}" \
-        "$lib/lib/libnvinfer_plugin.so.${versionTriple}" \
-        "$lib/lib/libnvinfer_builder_resource.so.${versionTriple}"
-    '';
-
-  passthru = prevAttrs.passthru or { } // {
-    useCudatoolkitRunfile = strings.versionOlder cudaMajorMinorVersion "11.3.999";
-    # The CUDNN used with TensorRT.
-    # If null, the default cudnn derivation will be used.
-    # If a version is specified, the cudnn derivation with that version will be used,
-    # unless it is not available, in which case the default cudnn derivation will be used.
-    cudnn =
-      let
-        desiredName = cudaLib.utils.mkVersionedName "cudnn" (
-          lib.versions.majorMinor finalAttrs.passthru.featureRelease.cudnnVersion
-        );
-      in
-      if finalAttrs.passthru.featureRelease.cudnnVersion == null || (cudaPackages ? desiredName) then
-        cudaPackages.cudnn
-      else
-        cudaPackages.${desiredName};
-  };
-
-  meta = prevAttrs.meta or { } // {
-    badPlatforms =
-      prevAttrs.meta.badPlatforms or [ ]
-      ++ lib.optionals (targetArch == "unsupported") [ hostPlatform.system ];
-    homepage = "https://developer.nvidia.com/tensorrt";
-    maintainers = prevAttrs.meta.maintainers or [ ] ++ [ maintainers.aidalgol ];
-    teams = prevAttrs.meta.teams or [ ];
-
-    # Building TensorRT on Hydra is impossible because of the non-redistributable
-    # license and because the source needs to be manually downloaded from the
-    # NVIDIA Developer Program (see requireFile above).
-    hydraPlatforms = lib.platforms.none;
-  };
-}
diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
index 712db3bd5b99..36872cf9682f 100644
--- a/pkgs/development/cuda-modules/generic-builders/manifest.nix
+++ b/pkgs/development/cuda-modules/generic-builders/manifest.nix
@@ -5,8 +5,7 @@
   autoPatchelfHook,
   backendStdenv,
   callPackage,
-  cudaFixups,
-  cudaLib,
+  _cuda,
   fetchurl,
   lib,
   markForCudatoolkitRootHook,
@@ -45,7 +44,7 @@ let
   # Last step before returning control to `callPackage` (adds the `.override` method)
   # we'll apply (`overrideAttrs`) necessary package-specific "fixup" functions.
   # Order is significant.
-  maybeFixup = cudaFixups.${pname} or null;
+  maybeFixup = _cuda.fixups.${pname} or null;
   fixup = if maybeFixup != null then callPackage maybeFixup { } else { };
 
   # Get the redist systems for which package provides distributables.
@@ -54,9 +53,9 @@ let
   # redistSystem :: String
   # The redistSystem is the name of the system for which the redistributable is built.
   # It is `"unsupported"` if the redistributable is not supported on the target system.
-  redistSystem = cudaLib.utils.getRedistSystem backendStdenv.hasJetsonCudaCapability hostPlatform.system;
+  redistSystem = _cuda.lib.getRedistSystem backendStdenv.hasJetsonCudaCapability hostPlatform.system;
 
-  sourceMatchesHost = lib.elem hostPlatform.system (cudaLib.utils.getNixSystems redistSystem);
+  sourceMatchesHost = lib.elem hostPlatform.system (_cuda.lib.getNixSystems redistSystem);
 in
 (backendStdenv.mkDerivation (finalAttrs: {
   # NOTE: Even though there's no actual buildPhase going on here, the derivations of the
@@ -327,7 +326,7 @@ in
     broken = lists.any trivial.id (attrsets.attrValues finalAttrs.brokenConditions);
     platforms = trivial.pipe supportedRedistSystems [
       # Map each redist system to the equivalent nix systems.
-      (lib.concatMap cudaLib.utils.getNixSystems)
+      (lib.concatMap _cuda.lib.getNixSystems)
       # Take all the unique values.
       lib.unique
       # Sort the list.
diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
index 0a6d101eaf9d..3085ae3e4610 100644
--- a/pkgs/development/cuda-modules/generic-builders/multiplex.nix
+++ b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
@@ -64,8 +64,7 @@ let
   # Compute versioned attribute name to be used in this package set
   # Patch version changes should not break the build, so we only use major and minor
   # computeName :: Package -> String
-  computeName =
-    { version, ... }: cudaLib.utils.mkVersionedName pname (lib.versions.majorMinor version);
+  computeName = { version, ... }: cudaLib.mkVersionedName pname (lib.versions.majorMinor version);
 
   # The newest package for each major-minor version, with newest first.
   # newestPackages :: List Package
diff --git a/pkgs/development/cuda-modules/lib/data/cuda.nix b/pkgs/development/cuda-modules/lib/data/cuda.nix
deleted file mode 100644
index 0b97645c420d..000000000000
--- a/pkgs/development/cuda-modules/lib/data/cuda.nix
+++ /dev/null
@@ -1,357 +0,0 @@
-{ cudaLib, lib }:
-{
-  /**
-    All CUDA capabilities, sorted by version.
-
-    NOTE: Since the capabilities are sorted by version and architecture/family-specific features are
-    appended to the minor version component, the sorted list groups capabilities by baseline feature
-    set.
-
-    # Type
-
-    ```
-    allSortedCudaCapabilities :: [CudaCapability]
-    ```
-
-    # Example
-
-    ```
-    allSortedCudaCapabilities = [
-      "5.0"
-      "5.2"
-      "6.0"
-      "6.1"
-      "7.0"
-      "7.2"
-      "7.5"
-      "8.0"
-      "8.6"
-      "8.7"
-      "8.9"
-      "9.0"
-      "9.0a"
-      "10.0"
-      "10.0a"
-      "10.0f"
-      "10.1"
-      "10.1a"
-      "10.1f"
-      "10.3"
-      "10.3a"
-      "10.3f"
-    ];
-    ```
-  */
-  allSortedCudaCapabilities = lib.sort lib.versionOlder (
-    lib.attrNames cudaLib.data.cudaCapabilityToInfo
-  );
-
-  /**
-    Mapping of CUDA micro-architecture name to capabilities belonging to that micro-architecture.
-
-    # Type
-
-    ```
-    cudaArchNameToCapabilities :: AttrSet NonEmptyStr (NonEmptyListOf CudaCapability)
-    ```
-  */
-  cudaArchNameToCapabilities = lib.groupBy (
-    cudaCapability: cudaLib.data.cudaCapabilityToInfo.${cudaCapability}.archName
-  ) cudaLib.data.allSortedCudaCapabilities;
-
-  /**
-    Attribute set of supported CUDA capability mapped to information about that capability.
-
-    NOTE: For more on baseline, architecture-specific, and family-specific feature sets, see
-    https://developer.nvidia.com/blog/nvidia-blackwell-and-nvidia-cuda-12-9-introduce-family-specific-architecture-features.
-
-    NOTE: For information on when support for a given architecture was added, see
-    https://docs.nvidia.com/cuda/parallel-thread-execution/#release-notes
-
-    NOTE: For baseline feature sets, `dontDefaultAfterCudaMajorMinorVersion` is generally set to the CUDA release
-    immediately prior to TensorRT removing support for that architecture.
-
-    Many thanks to Arnon Shimoni for maintaining a list of these architectures and capabilities.
-    Without your work, this would have been much more difficult.
-    https://arnon.dk/matching-sm-architectures-arch-and-gencode-for-various-nvidia-cards/
-
-    # Type
-
-    ```
-    cudaCapabilityToInfo ::
-      AttrSet
-        CudaCapability
-        { archName :: String
-        , cudaCapability :: CudaCapability
-        , isJetson :: Bool
-        , isArchitectureSpecific :: Bool
-        , isFamilySpecific :: Bool
-        , minCudaMajorMinorVersion :: MajorMinorVersion
-        , maxCudaMajorMinorVersion :: MajorMinorVersion
-        , dontDefaultAfterCudaMajorMinorVersion :: Null | MajorMinorVersion
-        }
-    ```
-
-    `archName`
-
-    : The name of the microarchitecture
-
-    `cudaCapability`
-
-    : The CUDA capability
-
-    `isJetson`
-
-    : Whether this capability is part of NVIDIA's line of Jetson embedded computers. This field is notable
-      because it tells us what architecture to build for (as Jetson devices are aarch64).
-      More on Jetson devices here: https://www.nvidia.com/en-us/autonomous-machines/embedded-systems/
-      NOTE: These architectures are only built upon request.
-
-    `isArchitectureSpecific`
-
-    : Whether this capability is an architecture-specific feature set.
-      NOTE: These architectures are only built upon request.
-
-    `isFamilySpecific`
-
-    : Whether this capability is a family-specific feature set.
-      NOTE: These architectures are only built upon request.
-
-    `minCudaMajorMinorVersion`
-
-    : The minimum (inclusive) CUDA version that supports this capability.
-
-    `maxCudaMajorMinorVersion`
-
-    : The maximum (exclusive) CUDA version that supports this capability.
-      `null` means there is no maximum.
-
-    `dontDefaultAfterCudaMajorMinorVersion`
-
-    : The CUDA version after which to exclude this capability from the list of default capabilities we build.
-  */
-  cudaCapabilityToInfo =
-    lib.mapAttrs
-      (
-        cudaCapability:
-        # Supplies default values.
-        {
-          archName,
-          isJetson ? false,
-          isArchitectureSpecific ? (lib.hasSuffix "a" cudaCapability),
-          isFamilySpecific ? (lib.hasSuffix "f" cudaCapability),
-          minCudaMajorMinorVersion,
-          maxCudaMajorMinorVersion ? null,
-          dontDefaultAfterCudaMajorMinorVersion ? null,
-        }:
-        {
-          inherit
-            archName
-            cudaCapability
-            isJetson
-            isArchitectureSpecific
-            isFamilySpecific
-            minCudaMajorMinorVersion
-            maxCudaMajorMinorVersion
-            dontDefaultAfterCudaMajorMinorVersion
-            ;
-        }
-      )
-      {
-        # Tesla K40
-        "3.5" = {
-          archName = "Kepler";
-          minCudaMajorMinorVersion = "10.0";
-          dontDefaultAfterCudaMajorMinorVersion = "11.0";
-          maxCudaMajorMinorVersion = "11.8";
-        };
-
-        # Tesla K80
-        "3.7" = {
-          archName = "Kepler";
-          minCudaMajorMinorVersion = "10.0";
-          dontDefaultAfterCudaMajorMinorVersion = "11.0";
-          maxCudaMajorMinorVersion = "11.8";
-        };
-
-        # Tesla/Quadro M series
-        "5.0" = {
-          archName = "Maxwell";
-          minCudaMajorMinorVersion = "10.0";
-          dontDefaultAfterCudaMajorMinorVersion = "11.0";
-        };
-
-        # Quadro M6000 , GeForce 900, GTX-970, GTX-980, GTX Titan X
-        "5.2" = {
-          archName = "Maxwell";
-          minCudaMajorMinorVersion = "10.0";
-          dontDefaultAfterCudaMajorMinorVersion = "11.0";
-        };
-
-        # Quadro GP100, Tesla P100, DGX-1 (Generic Pascal)
-        "6.0" = {
-          archName = "Pascal";
-          minCudaMajorMinorVersion = "10.0";
-          # Removed from TensorRT 10.0, which corresponds to CUDA 12.4 release.
-          # https://docs.nvidia.com/deeplearning/tensorrt/archives/tensorrt-1001/support-matrix/index.html
-          dontDefaultAfterCudaMajorMinorVersion = "12.3";
-        };
-
-        # GTX 1080, GTX 1070, GTX 1060, GTX 1050, GTX 1030 (GP108), GT 1010 (GP108) Titan Xp, Tesla
-        # P40, Tesla P4, Discrete GPU on the NVIDIA Drive PX2
-        "6.1" = {
-          archName = "Pascal";
-          minCudaMajorMinorVersion = "10.0";
-          # Removed from TensorRT 10.0, which corresponds to CUDA 12.4 release.
-          # https://docs.nvidia.com/deeplearning/tensorrt/archives/tensorrt-1001/support-matrix/index.html
-          dontDefaultAfterCudaMajorMinorVersion = "12.3";
-        };
-
-        # DGX-1 with Volta, Tesla V100, GTX 1180 (GV104), Titan V, Quadro GV100
-        "7.0" = {
-          archName = "Volta";
-          minCudaMajorMinorVersion = "10.0";
-          # Removed from TensorRT 10.5, which corresponds to CUDA 12.6 release.
-          # https://docs.nvidia.com/deeplearning/tensorrt/archives/tensorrt-1050/support-matrix/index.html
-          dontDefaultAfterCudaMajorMinorVersion = "12.5";
-        };
-
-        # Jetson AGX Xavier, Drive AGX Pegasus, Xavier NX
-        "7.2" = {
-          archName = "Volta";
-          minCudaMajorMinorVersion = "10.0";
-          # Note: without `cuda_compat`, maxCudaMajorMinorVersion is 11.8
-          # https://docs.nvidia.com/cuda/cuda-for-tegra-appnote/index.html#deployment-considerations-for-cuda-upgrade-package
-          maxCudaMajorMinorVersion = "12.2";
-          isJetson = true;
-        };
-
-        # GTX/RTX Turing – GTX 1660 Ti, RTX 2060, RTX 2070, RTX 2080, Titan RTX, Quadro RTX 4000,
-        # Quadro RTX 5000, Quadro RTX 6000, Quadro RTX 8000, Quadro T1000/T2000, Tesla T4
-        "7.5" = {
-          archName = "Turing";
-          minCudaMajorMinorVersion = "10.0";
-        };
-
-        # NVIDIA A100 (the name “Tesla” has been dropped – GA100), NVIDIA DGX-A100
-        "8.0" = {
-          archName = "Ampere";
-          minCudaMajorMinorVersion = "11.2";
-        };
-
-        # Tesla GA10x cards, RTX Ampere – RTX 3080, GA102 – RTX 3090, RTX A2000, A3000, RTX A4000,
-        # A5000, A6000, NVIDIA A40, GA106 – RTX 3060, GA104 – RTX 3070, GA107 – RTX 3050, RTX A10, RTX
-        # A16, RTX A40, A2 Tensor Core GPU
-        "8.6" = {
-          archName = "Ampere";
-          minCudaMajorMinorVersion = "11.2";
-        };
-
-        # Jetson AGX Orin and Drive AGX Orin only
-        "8.7" = {
-          archName = "Ampere";
-          minCudaMajorMinorVersion = "11.5";
-          isJetson = true;
-        };
-
-        # NVIDIA GeForce RTX 4090, RTX 4080, RTX 6000, Tesla L40
-        "8.9" = {
-          archName = "Ada";
-          minCudaMajorMinorVersion = "11.8";
-        };
-
-        # NVIDIA H100 (GH100)
-        "9.0" = {
-          archName = "Hopper";
-          minCudaMajorMinorVersion = "11.8";
-        };
-
-        "9.0a" = {
-          archName = "Hopper";
-          minCudaMajorMinorVersion = "12.0";
-        };
-
-        # NVIDIA B100
-        "10.0" = {
-          archName = "Blackwell";
-          minCudaMajorMinorVersion = "12.7";
-        };
-
-        "10.0a" = {
-          archName = "Blackwell";
-          minCudaMajorMinorVersion = "12.7";
-        };
-
-        "10.0f" = {
-          archName = "Blackwell";
-          minCudaMajorMinorVersion = "12.9";
-        };
-
-        # NVIDIA Jetson Thor Blackwell
-        "10.1" = {
-          archName = "Blackwell";
-          minCudaMajorMinorVersion = "12.7";
-          isJetson = true;
-        };
-
-        "10.1a" = {
-          archName = "Blackwell";
-          minCudaMajorMinorVersion = "12.7";
-          isJetson = true;
-        };
-
-        "10.1f" = {
-          archName = "Blackwell";
-          minCudaMajorMinorVersion = "12.9";
-          isJetson = true;
-        };
-
-        # NVIDIA ???
-        "10.3" = {
-          archName = "Blackwell";
-          minCudaMajorMinorVersion = "12.9";
-        };
-
-        "10.3a" = {
-          archName = "Blackwell";
-          minCudaMajorMinorVersion = "12.9";
-        };
-
-        "10.3f" = {
-          archName = "Blackwell";
-          minCudaMajorMinorVersion = "12.9";
-        };
-
-        # NVIDIA GeForce RTX 5090 (GB202) etc.
-        "12.0" = {
-          archName = "Blackwell";
-          minCudaMajorMinorVersion = "12.8";
-        };
-
-        "12.0a" = {
-          archName = "Blackwell";
-          minCudaMajorMinorVersion = "12.8";
-        };
-
-        "12.0f" = {
-          archName = "Blackwell";
-          minCudaMajorMinorVersion = "12.9";
-        };
-
-        # NVIDIA ???
-        "12.1" = {
-          archName = "Blackwell";
-          minCudaMajorMinorVersion = "12.9";
-        };
-
-        "12.1a" = {
-          archName = "Blackwell";
-          minCudaMajorMinorVersion = "12.9";
-        };
-
-        "12.1f" = {
-          archName = "Blackwell";
-          minCudaMajorMinorVersion = "12.9";
-        };
-      };
-}
diff --git a/pkgs/development/cuda-modules/lib/data/default.nix b/pkgs/development/cuda-modules/lib/data/default.nix
deleted file mode 100644
index 60924cbb4f9e..000000000000
--- a/pkgs/development/cuda-modules/lib/data/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ cudaLib, lib }:
-{
-  # See ./cuda.nix for documentation.
-  inherit (import ./cuda.nix { inherit cudaLib lib; })
-    allSortedCudaCapabilities
-    cudaArchNameToCapabilities
-    cudaCapabilityToInfo
-    ;
-
-  # See ./nvcc.nix for documentation.
-  inherit (import ./nvcc.nix)
-    nvccCompatibilities
-    ;
-
-  # See ./redist.nix for documentation.
-  inherit (import ./redist.nix)
-    redistNames
-    redistSystems
-    redistUrlPrefix
-    ;
-
-  /**
-    The path to the CUDA packages root directory, for use with `callPackage` to create new package sets.
-
-    # Type
-
-    ```
-    cudaPackagesPath :: Path
-    ```
-  */
-  cudaPackagesPath = ./..;
-}
diff --git a/pkgs/development/cuda-modules/lib/data/nvcc.nix b/pkgs/development/cuda-modules/lib/data/nvcc.nix
deleted file mode 100644
index 535f64b40991..000000000000
--- a/pkgs/development/cuda-modules/lib/data/nvcc.nix
+++ /dev/null
@@ -1,268 +0,0 @@
-{
-  /**
-      Mapping of CUDA versions to NVCC compatibilities
-
-      Taken from
-      https://docs.nvidia.com/cuda/cuda-installation-guide-linux/index.html#host-compiler-support-policy
-
-        NVCC performs a version check on the host compiler's major version and so newer minor versions
-        of the compilers listed below will be supported, but major versions falling outside the range
-        will not be supported.
-
-      NOTE: These constraints don't apply to Jetson, which uses something else.
-
-      NOTE: NVIDIA can and will add support for newer compilers even during patch releases.
-      E.g.: CUDA 12.2.1 maxxed out with support for Clang 15.0; 12.2.2 added support for Clang 16.0.
-
-      NOTE: Because all platforms NVIDIA supports use GCC and Clang, we omit the architectures here.
-
-      # Type
-
-      ```
-      nvccCompatibilities ::
-        AttrSet
-          String
-          { clang :: { maxMajorVersion :: String, minMajorVersion :: String }
-          , gcc :: { maxMajorVersion :: String, minMajorVersion :: String }
-          }
-      ```
-  */
-  nvccCompatibilities = {
-    # Our baseline
-    # https://docs.nvidia.com/cuda/archive/11.0/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
-    "11.0" = {
-      clang = {
-        maxMajorVersion = "9";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "9";
-        minMajorVersion = "6";
-      };
-    };
-
-    # Added support for Clang 10 and GCC 10
-    # https://docs.nvidia.com/cuda/archive/11.1.1/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
-    "11.1" = {
-      clang = {
-        maxMajorVersion = "10";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "10";
-        minMajorVersion = "6";
-      };
-    };
-
-    # Added support for Clang 11
-    # https://docs.nvidia.com/cuda/archive/11.2.2/cuda-installation-guide-linux/index.html#system-requirements
-    "11.2" = {
-      clang = {
-        maxMajorVersion = "11";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "10";
-        minMajorVersion = "6";
-      };
-    };
-
-    # No changes from 11.2 to 11.3
-    "11.3" = {
-      clang = {
-        maxMajorVersion = "11";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "10";
-        minMajorVersion = "6";
-      };
-    };
-
-    # Added support for Clang 12 and GCC 11
-    # https://docs.nvidia.com/cuda/archive/11.4.4/cuda-toolkit-release-notes/index.html#cuda-general-new-features
-    # NOTE: There is a bug in the version of GLIBC that GCC 11 uses which causes it to fail to compile some CUDA
-    # code. As such, we skip it for this release, and do the bump in 11.6 (skipping 11.5).
-    # https://forums.developer.nvidia.com/t/cuda-11-5-samples-throw-multiple-error-attribute-malloc-does-not-take-arguments/192750/15
-    "11.4" = {
-      clang = {
-        maxMajorVersion = "12";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "10";
-        minMajorVersion = "6";
-      };
-    };
-
-    # No changes from 11.4 to 11.5
-    "11.5" = {
-      clang = {
-        maxMajorVersion = "12";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "10";
-        minMajorVersion = "6";
-      };
-    };
-
-    # No changes from 11.5 to 11.6
-    # However, as mentioned above, we add GCC 11 this release.
-    "11.6" = {
-      clang = {
-        maxMajorVersion = "12";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "11";
-        minMajorVersion = "6";
-      };
-    };
-
-    # Added support for Clang 13
-    # https://docs.nvidia.com/cuda/archive/11.7.1/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
-    "11.7" = {
-      clang = {
-        maxMajorVersion = "13";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "11";
-        minMajorVersion = "6";
-      };
-    };
-
-    # Added support for Clang 14
-    # https://docs.nvidia.com/cuda/archive/11.8.0/cuda-installation-guide-linux/index.html#system-requirements
-    "11.8" = {
-      clang = {
-        maxMajorVersion = "14";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "11";
-        minMajorVersion = "6";
-      };
-    };
-
-    # Added support for GCC 12
-    # https://docs.nvidia.com/cuda/archive/12.0.1/cuda-installation-guide-linux/index.html#system-requirements
-    "12.0" = {
-      clang = {
-        maxMajorVersion = "14";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "12";
-        minMajorVersion = "6";
-      };
-    };
-
-    # Added support for Clang 15
-    # https://docs.nvidia.com/cuda/archive/12.1.1/cuda-toolkit-release-notes/index.html#cuda-compilers-new-features
-    "12.1" = {
-      clang = {
-        maxMajorVersion = "15";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "12";
-        minMajorVersion = "6";
-      };
-    };
-
-    # Added support for Clang 16
-    # https://docs.nvidia.com/cuda/archive/12.2.2/cuda-installation-guide-linux/index.html#host-compiler-support-policy
-    "12.2" = {
-      clang = {
-        maxMajorVersion = "16";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "12";
-        minMajorVersion = "6";
-      };
-    };
-
-    # No changes from 12.2 to 12.3
-    # https://docs.nvidia.com/cuda/archive/12.3.2/cuda-installation-guide-linux/index.html#host-compiler-support-policy
-    "12.3" = {
-      clang = {
-        maxMajorVersion = "16";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "12";
-        minMajorVersion = "6";
-      };
-    };
-
-    # Maximum Clang version is 17
-    # Minimum GCC version is still 6, but all versions prior to GCC 7.3 are deprecated.
-    # Maximum GCC version is 13.2
-    # https://docs.nvidia.com/cuda/archive/12.4.1/cuda-installation-guide-linux/index.html#host-compiler-support-policy
-    "12.4" = {
-      clang = {
-        maxMajorVersion = "17";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "13";
-        minMajorVersion = "6";
-      };
-    };
-
-    # No changes from 12.4 to 12.5
-    # https://docs.nvidia.com/cuda/archive/12.5.1/cuda-installation-guide-linux/index.html#host-compiler-support-policy
-    "12.5" = {
-      clang = {
-        maxMajorVersion = "17";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "13";
-        minMajorVersion = "6";
-      };
-    };
-
-    # Maximum Clang version is 18
-    # https://docs.nvidia.com/cuda/archive/12.6.0/cuda-installation-guide-linux/index.html#host-compiler-support-policy
-    "12.6" = {
-      clang = {
-        maxMajorVersion = "18";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "13";
-        minMajorVersion = "6";
-      };
-    };
-
-    # Maximum Clang version is 19, maximum GCC version is 14
-    # https://docs.nvidia.com/cuda/archive/12.8.1/cuda-installation-guide-linux/index.html#host-compiler-support-policy
-    "12.8" = {
-      clang = {
-        maxMajorVersion = "19";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "14";
-        minMajorVersion = "6";
-      };
-    };
-
-    # No changes from 12.8 to 12.9
-    # https://docs.nvidia.com/cuda/cuda-installation-guide-linux/index.html#host-compiler-support-policy
-    "12.9" = {
-      clang = {
-        maxMajorVersion = "19";
-        minMajorVersion = "7";
-      };
-      gcc = {
-        maxMajorVersion = "14";
-        minMajorVersion = "6";
-      };
-    };
-  };
-}
diff --git a/pkgs/development/cuda-modules/lib/data/redist.nix b/pkgs/development/cuda-modules/lib/data/redist.nix
deleted file mode 100644
index 52e91f81c35c..000000000000
--- a/pkgs/development/cuda-modules/lib/data/redist.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  /**
-    A list of redistributable names to use in creation of the `redistName` option type.
-
-    # Type
-
-    ```
-    redistNames :: [String]
-    ```
-  */
-  redistNames = [
-    "cublasmp"
-    "cuda"
-    "cudnn"
-    "cudss"
-    "cuquantum"
-    "cusolvermp"
-    "cusparselt"
-    "cutensor"
-    "nppplus"
-    "nvcomp"
-    # "nvidia-driver",  # NOTE: Some of the earlier manifests don't follow our scheme.
-    "nvjpeg2000"
-    "nvpl"
-    "nvtiff"
-    "tensorrt" # NOTE: not truly a redist; uses different naming convention
-  ];
-
-  /**
-    A list of redistributable systems to use in creation of the `redistSystem` option type.
-
-    # Type
-
-    ```
-    redistSystems :: [String]
-    ```
-  */
-  redistSystems = [
-    "linux-aarch64"
-    "linux-all" # Taken to mean all other linux systems
-    "linux-sbsa"
-    "linux-x86_64"
-    "source" # Source-agnostic platform
-  ];
-
-  /**
-    The prefix of the URL for redistributable files.
-
-    # Type
-
-    ```
-    redistUrlPrefix :: String
-    ```
-  */
-  redistUrlPrefix = "https://developer.download.nvidia.com/compute";
-}
diff --git a/pkgs/development/cuda-modules/lib/default.nix b/pkgs/development/cuda-modules/lib/default.nix
deleted file mode 100644
index 6918d9ca5053..000000000000
--- a/pkgs/development/cuda-modules/lib/default.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-let
-  lib = import ../../../../lib;
-in
-lib.fixedPoints.makeExtensible (final: {
-  data = import ./data {
-    inherit lib;
-    cudaLib = final;
-  };
-  utils = import ./utils {
-    inherit lib;
-    cudaLib = final;
-  };
-})
diff --git a/pkgs/development/cuda-modules/lib/utils/assertions.nix b/pkgs/development/cuda-modules/lib/utils/assertions.nix
deleted file mode 100644
index 5fc940889b7f..000000000000
--- a/pkgs/development/cuda-modules/lib/utils/assertions.nix
+++ /dev/null
@@ -1,139 +0,0 @@
-{ cudaLib, lib }:
-{
-  /**
-    Evaluate assertions and add error context to return value.
-
-    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
-
-    # Type
-
-    ```
-    _evaluateAssertions
-      :: (assertions :: List { assertion :: Bool, message :: String })
-      -> Bool
-    ```
-  */
-  _evaluateAssertions =
-    assertions:
-    let
-      failedAssertionsString = cudaLib.utils._mkFailedAssertionsString assertions;
-    in
-    if failedAssertionsString == "" then
-      true
-    else
-      lib.addErrorContext "with failed assertions:${failedAssertionsString}" false;
-
-  /**
-    Function to generate a string of failed assertions.
-
-    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
-
-    # Type
-
-    ```
-    _mkFailedAssertionsString
-      :: (assertions :: List { assertion :: Bool, message :: String })
-      -> String
-    ```
-
-    # Inputs
-
-    `assertions`
-
-    : A list of assertions to evaluate
-
-    # Examples
-
-    :::{.example}
-    ## `cudaLib.utils._mkFailedAssertionsString` usage examples
-
-    ```nix
-    _mkFailedAssertionsString [
-      { assertion = false; message = "Assertion 1 failed"; }
-      { assertion = true; message = "Assertion 2 failed"; }
-    ]
-    => "\n- Assertion 1 failed"
-    ```
-
-    ```nix
-    _mkFailedAssertionsString [
-      { assertion = false; message = "Assertion 1 failed"; }
-      { assertion = false; message = "Assertion 2 failed"; }
-    ]
-    => "\n- Assertion 1 failed\n- Assertion 2 failed"
-    ```
-    :::
-  */
-  _mkFailedAssertionsString = lib.foldl' (
-    failedAssertionsString:
-    { assertion, message }:
-    failedAssertionsString + lib.optionalString (!assertion) ("\n- " + message)
-  ) "";
-
-  /**
-    Utility function to generate assertions for missing packages.
-
-    Used to mark a package as unsupported if any of its required packages are missing (null).
-
-    Expects a set of attributes.
-
-    Most commonly used in overrides files on a callPackage-provided attribute set of packages.
-
-    NOTE: We typically use platfromAssertions instead of brokenAssertions because the presence of packages set to null
-    means evaluation will fail if package attributes are accessed without checking for null first. OfBorg evaluation
-    sets allowBroken to true, which means we can't rely on brokenAssertions to prevent evaluation of a package with
-    missing dependencies.
-
-    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
-
-    # Type
-
-    ```
-    _mkMissingPackagesAssertions
-      :: (attrs :: AttrSet)
-      -> (assertions :: List { assertion :: Bool, message :: String })
-    ```
-
-    # Inputs
-
-    `attrs`
-
-    : The attributes to check for null
-
-    # Examples
-
-    :::{.example}
-    ## `cudaLib.utils._mkMissingPackagesAssertions` usage examples
-
-    ```nix
-    {
-      lib,
-      libcal ? null,
-      libcublas,
-      utils,
-    }:
-    let
-      inherit (lib.attrsets) recursiveUpdate;
-      inherit (cudaLib.utils) _mkMissingPackagesAssertions;
-    in
-    prevAttrs: {
-      passthru = prevAttrs.passthru or { } // {
-        platformAssertions =
-          prevAttrs.passthru.platformAssertions or [ ]
-          ++ _mkMissingPackagesAssertions { inherit libcal; };
-      };
-    }
-    ```
-    :::
-  */
-  _mkMissingPackagesAssertions = lib.flip lib.pipe [
-    # Take the attributes that are null.
-    (lib.filterAttrs (_: value: value == null))
-    lib.attrNames
-    # Map them to assertions.
-    (lib.map (name: {
-      message = "${name} is available";
-      assertion = false;
-    }))
-  ];
-}
diff --git a/pkgs/development/cuda-modules/lib/utils/cuda.nix b/pkgs/development/cuda-modules/lib/utils/cuda.nix
deleted file mode 100644
index e372fda0d1b5..000000000000
--- a/pkgs/development/cuda-modules/lib/utils/cuda.nix
+++ /dev/null
@@ -1,129 +0,0 @@
-{ lib }:
-{
-  /**
-    Returns whether a capability should be built by default for a particular CUDA version.
-
-    Capabilities built by default are baseline, non-Jetson capabilities with relatively recent CUDA support.
-
-    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
-
-    # Type
-
-    ```
-    _cudaCapabilityIsDefault
-      :: (cudaMajorMinorVersion :: Version)
-      -> (cudaCapabilityInfo :: CudaCapabilityInfo)
-      -> Bool
-    ```
-
-    # Inputs
-
-    `cudaMajorMinorVersion`
-
-    : The CUDA version to check
-
-    `cudaCapabilityInfo`
-
-    : The capability information to check
-  */
-  _cudaCapabilityIsDefault =
-    cudaMajorMinorVersion: cudaCapabilityInfo:
-    let
-      recentCapability =
-        cudaCapabilityInfo.dontDefaultAfterCudaMajorMinorVersion == null
-        || lib.versionAtLeast cudaCapabilityInfo.dontDefaultAfterCudaMajorMinorVersion cudaMajorMinorVersion;
-    in
-    recentCapability
-    && !cudaCapabilityInfo.isJetson
-    && !cudaCapabilityInfo.isArchitectureSpecific
-    && !cudaCapabilityInfo.isFamilySpecific;
-
-  /**
-    Returns whether a capability is supported for a particular CUDA version.
-
-    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
-
-    # Type
-
-    ```
-    _cudaCapabilityIsSupported
-      :: (cudaMajorMinorVersion :: Version)
-      -> (cudaCapabilityInfo :: CudaCapabilityInfo)
-      -> Bool
-    ```
-
-    # Inputs
-
-    `cudaMajorMinorVersion`
-
-    : The CUDA version to check
-
-    `cudaCapabilityInfo`
-
-    : The capability information to check
-  */
-  _cudaCapabilityIsSupported =
-    cudaMajorMinorVersion: cudaCapabilityInfo:
-    let
-      lowerBoundSatisfied = lib.versionAtLeast cudaMajorMinorVersion cudaCapabilityInfo.minCudaMajorMinorVersion;
-      upperBoundSatisfied =
-        cudaCapabilityInfo.maxCudaMajorMinorVersion == null
-        || lib.versionAtLeast cudaCapabilityInfo.maxCudaMajorMinorVersion cudaMajorMinorVersion;
-    in
-    lowerBoundSatisfied && upperBoundSatisfied;
-
-  /**
-    Generates a CUDA variant name from a version.
-
-    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
-
-    # Type
-
-    ```
-    _mkCudaVariant :: (version :: String) -> String
-    ```
-
-    # Inputs
-
-    `version`
-
-    : The version string
-
-    # Examples
-
-    :::{.example}
-    ## `cudaLib.utils._mkCudaVariant` usage examples
-
-    ```nix
-    _mkCudaVariant "11.0"
-    => "cuda11"
-    ```
-    :::
-  */
-  _mkCudaVariant = version: "cuda${lib.versions.major version}";
-
-  /**
-    A predicate which, given a package, returns true if the package has a free license or one of NVIDIA's licenses.
-
-    This function is intended to be provided as `config.allowUnfreePredicate` when `import`-ing Nixpkgs.
-
-    # Type
-
-    ```
-    allowUnfreeCudaPredicate :: (package :: Package) -> Bool
-    ```
-  */
-  allowUnfreeCudaPredicate =
-    package:
-    lib.all (
-      license:
-      license.free
-      || lib.elem license.shortName [
-        "CUDA EULA"
-        "cuDNN EULA"
-        "cuSPARSELt EULA"
-        "cuTENSOR EULA"
-        "NVidia OptiX EULA"
-      ]
-    ) (lib.toList package.meta.license);
-}
diff --git a/pkgs/development/cuda-modules/lib/utils/default.nix b/pkgs/development/cuda-modules/lib/utils/default.nix
deleted file mode 100644
index ee9ace015fae..000000000000
--- a/pkgs/development/cuda-modules/lib/utils/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ cudaLib, lib }:
-{
-  # See ./assertions.nix for documentation.
-  inherit (import ./assertions.nix { inherit cudaLib lib; })
-    _evaluateAssertions
-    _mkFailedAssertionsString
-    _mkMissingPackagesAssertions
-    ;
-
-  # See ./cuda.nix for documentation.
-  inherit (import ./cuda.nix { inherit lib; })
-    _cudaCapabilityIsDefault
-    _cudaCapabilityIsSupported
-    _mkCudaVariant
-    allowUnfreeCudaPredicate
-    ;
-
-  # See ./meta.nix for documentation.
-  inherit (import ./meta.nix { inherit cudaLib lib; })
-    _mkMetaBadPlatforms
-    _mkMetaBroken
-    ;
-
-  # See ./redist.nix for documentation.
-  inherit (import ./redist.nix { inherit cudaLib lib; })
-    _redistSystemIsSupported
-    getNixSystems
-    getRedistSystem
-    mkRedistUrl
-    ;
-
-  # See ./strings.nix for documentation.
-  inherit (import ./strings.nix { inherit cudaLib lib; })
-    dotsToUnderscores
-    dropDots
-    formatCapabilities
-    mkCmakeCudaArchitecturesString
-    mkGencodeFlag
-    mkRealArchitecture
-    mkVersionedName
-    mkVirtualArchitecture
-    ;
-
-  # See ./versions.nix for documentation.
-  inherit (import ./versions.nix { inherit cudaLib lib; })
-    majorMinorPatch
-    trimComponents
-    ;
-}
diff --git a/pkgs/development/cuda-modules/lib/utils/meta.nix b/pkgs/development/cuda-modules/lib/utils/meta.nix
deleted file mode 100644
index 327d4ae97d95..000000000000
--- a/pkgs/development/cuda-modules/lib/utils/meta.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{ cudaLib, lib }:
-{
-  /**
-    Returns a list of bad platforms for a given package if assertsions in `finalAttrs.passthru.platformAssertions`
-    fail, optionally logging evaluation warnings for each reason.
-
-    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
-
-    NOTE: This function requires `finalAttrs.passthru.platformAssertions` to be a list of assertions and
-    `finalAttrs.finalPackage.name` and `finalAttrs.finalPackage.stdenv` to be available.
-
-    # Type
-
-    ```
-    _mkMetaBadPlatforms :: (warn :: Bool) -> (finalAttrs :: AttrSet) -> List String
-    ```
-  */
-  _mkMetaBadPlatforms =
-    warn: finalAttrs:
-    let
-      failedAssertionsString = cudaLib.utils._mkFailedAssertionsString finalAttrs.passthru.platformAssertions;
-      hasFailedAssertions = failedAssertionsString != "";
-      finalStdenv = finalAttrs.finalPackage.stdenv;
-    in
-    lib.warnIf (warn && hasFailedAssertions)
-      "Package ${finalAttrs.finalPackage.name} is unsupported on this platform due to the following failed assertions:${failedAssertionsString}"
-      (
-        lib.optionals hasFailedAssertions (
-          lib.unique [
-            finalStdenv.buildPlatform.system
-            finalStdenv.hostPlatform.system
-            finalStdenv.targetPlatform.system
-          ]
-        )
-      );
-
-  /**
-    Returns a boolean indicating whether the package is broken as a result of `finalAttrs.passthru.brokenAssertions`,
-    optionally logging evaluation warnings for each reason.
-
-    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
-
-    NOTE: This function requires `finalAttrs.passthru.brokenAssertions` to be a list of assertions and
-    `finalAttrs.finalPackage.name` to be available.
-
-    # Type
-
-    ```
-    _mkMetaBroken :: (warn :: Bool) -> (finalAttrs :: AttrSet) -> Bool
-    ```
-
-    # Inputs
-
-    `warn`
-
-    : A boolean indicating whether to log warnings
-
-    `finalAttrs`
-
-    : The final attributes of the package
-  */
-  _mkMetaBroken =
-    warn: finalAttrs:
-    let
-      failedAssertionsString = cudaLib.utils._mkFailedAssertionsString finalAttrs.passthru.brokenAssertions;
-      hasFailedAssertions = failedAssertionsString != "";
-    in
-    lib.warnIf (warn && hasFailedAssertions)
-      "Package ${finalAttrs.finalPackage.name} is marked as broken due to the following failed assertions:${failedAssertionsString}"
-      hasFailedAssertions;
-}
diff --git a/pkgs/development/cuda-modules/lib/utils/redist.nix b/pkgs/development/cuda-modules/lib/utils/redist.nix
deleted file mode 100644
index b9cd2a3b1e0d..000000000000
--- a/pkgs/development/cuda-modules/lib/utils/redist.nix
+++ /dev/null
@@ -1,196 +0,0 @@
-{ cudaLib, lib }:
-{
-  /**
-    Returns a boolean indicating whether the provided redist system is supported by any of the provided redist systems.
-
-    NOTE: No guarantees are made about this function's stability. You may use it at your own risk.
-
-    # Type
-
-    ```
-    _redistSystemIsSupported
-      :: (redistSystem :: RedistSystem)
-      -> (redistSystems :: List RedistSystem)
-      -> Bool
-    ```
-
-    # Inputs
-
-    `redistSystem`
-
-    : The redist system to check
-
-    `redistSystems`
-
-    : The list of redist systems to check against
-
-    # Examples
-
-    :::{.example}
-    ## `cudaLib.utils._redistSystemIsSupported` usage examples
-
-    ```nix
-    _redistSystemIsSupported "linux-x86_64" [ "linux-x86_64" ]
-    => true
-    ```
-
-    ```nix
-    _redistSystemIsSupported "linux-x86_64" [ "linux-aarch64" ]
-    => false
-    ```
-
-    ```nix
-    _redistSystemIsSupported "linux-x86_64" [ "linux-aarch64" "linux-x86_64" ]
-    => true
-    ```
-
-    ```nix
-    _redistSystemIsSupported "linux-x86_64" [ "linux-aarch64" "linux-all" ]
-    => true
-    ```
-    :::
-  */
-  _redistSystemIsSupported =
-    redistSystem: redistSystems:
-    lib.findFirst (
-      redistSystem':
-      redistSystem' == redistSystem || redistSystem' == "linux-all" || redistSystem' == "source"
-    ) null redistSystems != null;
-
-  /**
-    Maps a NVIDIA redistributable system to Nix systems.
-
-    NOTE: This function returns a list of systems because the redistributable systems `"linux-all"` and `"source"` can
-    be built on multiple systems.
-
-    NOTE: This function *will* be called by unsupported systems because `cudaPackages` is evaluated on all systems. As
-    such, we need to handle unsupported systems gracefully.
-
-    # Type
-
-    ```
-    getNixSystems :: (redistSystem :: RedistSystem) -> [String]
-    ```
-
-    # Inputs
-
-    `redistSystem`
-
-    : The NVIDIA redistributable system
-
-    # Examples
-
-    :::{.example}
-    ## `cudaLib.utils.getNixSystems` usage examples
-
-    ```nix
-    getNixSystems "linux-sbsa"
-    => [ "aarch64-linux" ]
-    ```
-
-    ```nix
-    getNixSystems "linux-aarch64"
-    => [ "aarch64-linux" ]
-    ```
-    :::
-  */
-  getNixSystems =
-    redistSystem:
-    if redistSystem == "linux-x86_64" then
-      [ "x86_64-linux" ]
-    else if redistSystem == "linux-sbsa" || redistSystem == "linux-aarch64" then
-      [ "aarch64-linux" ]
-    else if redistSystem == "linux-all" || redistSystem == "source" then
-      [
-        "aarch64-linux"
-        "x86_64-linux"
-      ]
-    else
-      [ ];
-
-  /**
-    Maps a Nix system to a NVIDIA redistributable system.
-
-    NOTE: We swap out the default `linux-sbsa` redist (for server-grade ARM chips) with the `linux-aarch64` redist
-    (which is for Jetson devices) if we're building any Jetson devices. Since both are based on aarch64, we can only
-    have one or the other, otherwise there's an ambiguity as to which should be used.
-
-    NOTE: This function *will* be called by unsupported systems because `cudaPackages` is evaluated on all systems. As
-    such, we need to handle unsupported systems gracefully.
-
-    # Type
-
-    ```
-    getRedistSystem :: (hasJetsonCudaCapability :: Bool) -> (nixSystem :: String) -> String
-    ```
-
-    # Inputs
-
-    `hasJetsonCudaCapability`
-
-    : If configured for a Jetson device
-
-    `nixSystem`
-
-    : The Nix system
-
-    # Examples
-
-    :::{.example}
-    ## `cudaLib.utils.getRedistSystem` usage examples
-
-    ```nix
-    getRedistSystem true "aarch64-linux"
-    => "linux-aarch64"
-    ```
-
-    ```nix
-    getRedistSystem false "aarch64-linux"
-    => "linux-sbsa"
-    ```
-    :::
-  */
-  getRedistSystem =
-    hasJetsonCudaCapability: nixSystem:
-    if nixSystem == "x86_64-linux" then
-      "linux-x86_64"
-    else if nixSystem == "aarch64-linux" then
-      if hasJetsonCudaCapability then "linux-aarch64" else "linux-sbsa"
-    else
-      "unsupported";
-
-  /**
-    Function to generate a URL for something in the redistributable tree.
-
-    # Type
-
-    ```
-    mkRedistUrl :: (redistName :: RedistName) -> (relativePath :: NonEmptyStr) -> RedistUrl
-    ```
-
-    # Inputs
-
-    `redistName`
-
-    : The name of the redistributable
-
-    `relativePath`
-
-    : The relative path to a file in the redistributable tree
-  */
-  mkRedistUrl =
-    redistName: relativePath:
-    lib.concatStringsSep "/" (
-      [ cudaLib.data.redistUrlPrefix ]
-      ++ (
-        if redistName != "tensorrt" then
-          [
-            redistName
-            "redist"
-          ]
-        else
-          [ "machine-learning" ]
-      )
-      ++ [ relativePath ]
-    );
-}
diff --git a/pkgs/development/cuda-modules/lib/utils/strings.nix b/pkgs/development/cuda-modules/lib/utils/strings.nix
deleted file mode 100644
index 47a71b395f4f..000000000000
--- a/pkgs/development/cuda-modules/lib/utils/strings.nix
+++ /dev/null
@@ -1,379 +0,0 @@
-{ cudaLib, lib }:
-{
-  /**
-    Replaces dots in a string with underscores.
-
-    # Type
-
-    ```
-    dotsToUnderscores :: (str :: String) -> String
-    ```
-
-    # Inputs
-
-    `str`
-
-    : The string for which dots shall be replaced by underscores
-
-    # Examples
-
-    :::{.example}
-    ## `cudaLib.utils.dotsToUnderscores` usage examples
-
-    ```nix
-    dotsToUnderscores "1.2.3"
-    => "1_2_3"
-    ```
-    :::
-  */
-  dotsToUnderscores = lib.replaceStrings [ "." ] [ "_" ];
-
-  /**
-    Removes the dots from a string.
-
-    # Type
-
-    ```
-    dropDots :: (str :: String) -> String
-    ```
-
-    # Inputs
-
-    `str`
-
-    : The string to remove dots from
-
-    # Examples
-
-    :::{.example}
-    ## `cudaLib.utils.dropDots` usage examples
-
-    ```nix
-    dropDots "1.2.3"
-    => "123"
-    ```
-    :::
-  */
-  dropDots = lib.replaceStrings [ "." ] [ "" ];
-
-  /**
-    Produces an attribute set of useful data and functionality for packaging CUDA software within Nixpkgs.
-
-    # Type
-
-    ```
-    formatCapabilities
-      :: { cudaCapabilityToInfo :: AttrSet CudaCapability CudaCapabilityInfo
-         , cudaCapabilities :: List CudaCapability
-         , cudaForwardCompat :: Bool
-         }
-      -> { cudaCapabilities :: List CudaCapability
-         , cudaForwardCompat :: Bool
-         , gencode :: List String
-         , realArches :: List String
-         , virtualArches :: List String
-         , archNames :: List String
-         , arches :: List String
-         , gencodeString :: String
-         , cmakeCudaArchitecturesString :: String
-         }
-    ```
-
-    # Inputs
-
-    `cudaCapabilityToInfo`
-
-    : A mapping of CUDA capabilities to their information
-
-    `cudaCapabilities`
-
-    : A list of CUDA capabilities to use
-
-    `cudaForwardCompat`
-
-    : A boolean indicating whether to include the forward compatibility gencode (+PTX) to support future GPU
-      generations
-  */
-  formatCapabilities =
-    {
-      cudaCapabilityToInfo,
-      cudaCapabilities,
-      cudaForwardCompat,
-    }:
-    let
-      /**
-        The real architectures for the given CUDA capabilities.
-
-        # Type
-
-        ```
-        realArches :: List String
-        ```
-      */
-      realArches = lib.map cudaLib.utils.mkRealArchitecture cudaCapabilities;
-
-      /**
-        The virtual architectures for the given CUDA capabilities.
-
-        These are typically used for forward compatibility, when trying to support an architecture newer than the CUDA
-        version allows.
-
-        # Type
-
-        ```
-        virtualArches :: List String
-        ```
-      */
-      virtualArches = lib.map cudaLib.utils.mkVirtualArchitecture cudaCapabilities;
-
-      /**
-        The gencode flags for the given CUDA capabilities.
-
-        # Type
-
-        ```
-        gencode :: List String
-        ```
-      */
-      gencode =
-        let
-          base = lib.map (cudaLib.utils.mkGencodeFlag "sm") cudaCapabilities;
-          forward = cudaLib.utils.mkGencodeFlag "compute" (lib.last cudaCapabilities);
-        in
-        base ++ lib.optionals cudaForwardCompat [ forward ];
-    in
-    {
-      inherit
-        cudaCapabilities
-        cudaForwardCompat
-        gencode
-        realArches
-        virtualArches
-        ;
-
-      /**
-        The architecture names for the given CUDA capabilities.
-
-        # Type
-
-        ```
-        archNames :: List String
-        ```
-      */
-      # E.g. [ "Ampere" "Turing" ]
-      archNames = lib.pipe cudaCapabilities [
-        (lib.map (cudaCapability: cudaCapabilityToInfo.${cudaCapability}.archName))
-        lib.unique
-        lib.naturalSort
-      ];
-
-      /**
-        The architectures for the given CUDA capabilities, including both real and virtual architectures.
-
-        When `cudaForwardCompat` is enabled, the last architecture in the list is used as the forward compatibility architecture.
-
-        # Type
-
-        ```
-        arches :: List String
-        ```
-      */
-      # E.g. [ "sm_75" "sm_86" "compute_86" ]
-      arches = realArches ++ lib.optionals cudaForwardCompat [ (lib.last virtualArches) ];
-
-      /**
-        The CMake-compatible CUDA architectures string for the given CUDA capabilities.
-
-        # Type
-
-        ```
-        cmakeCudaArchitecturesString :: String
-        ```
-      */
-      cmakeCudaArchitecturesString = cudaLib.utils.mkCmakeCudaArchitecturesString cudaCapabilities;
-
-      /**
-        The gencode string for the given CUDA capabilities.
-
-        # Type
-
-        ```
-        gencodeString :: String
-        ```
-      */
-      gencodeString = lib.concatStringsSep " " gencode;
-    };
-
-  /**
-    Produces a CMake-compatible CUDA architecture string from a list of CUDA capabilities.
-
-    # Type
-
-    ```
-    mkCmakeCudaArchitecturesString :: (cudaCapabilities :: List String) -> String
-    ```
-
-    # Inputs
-
-    `cudaCapabilities`
-
-    : The CUDA capabilities to convert
-
-    # Examples
-
-    :::{.example}
-    ## `cudaLib.utils.mkCmakeCudaArchitecturesString` usage examples
-
-    ```nix
-    mkCmakeCudaArchitecturesString [ "8.9" "10.0a" ]
-    => "89;100a"
-    ```
-    :::
-  */
-  mkCmakeCudaArchitecturesString = lib.concatMapStringsSep ";" cudaLib.utils.dropDots;
-
-  /**
-    Produces a gencode flag from a CUDA capability.
-
-    # Type
-
-    ```
-    mkGencodeFlag :: (archPrefix :: String) -> (cudaCapability :: String) -> String
-    ```
-
-    # Inputs
-
-    `archPrefix`
-
-    : The architecture prefix to use for the `code` field
-
-    `cudaCapability`
-
-    : The CUDA capability to convert
-
-    # Examples
-
-    :::{.example}
-    ## `cudaLib.utils.mkGencodeFlag` usage examples
-
-    ```nix
-    mkGencodeFlag "sm" "8.9"
-    => "-gencode=arch=compute_89,code=sm_89"
-    ```
-
-    ```nix
-    mkGencodeFlag "compute" "10.0a"
-    => "-gencode=arch=compute_100a,code=compute_100a"
-    ```
-    :::
-  */
-  mkGencodeFlag =
-    archPrefix: cudaCapability:
-    let
-      cap = cudaLib.utils.dropDots cudaCapability;
-    in
-    "-gencode=arch=compute_${cap},code=${archPrefix}_${cap}";
-
-  /**
-    Produces a real architecture string from a CUDA capability.
-
-    # Type
-
-    ```
-    mkRealArchitecture :: (cudaCapability :: String) -> String
-    ```
-
-    # Inputs
-
-    `cudaCapability`
-
-    : The CUDA capability to convert
-
-    # Examples
-
-    :::{.example}
-    ## `cudaLib.utils.mkRealArchitecture` usage examples
-
-    ```nix
-    mkRealArchitecture "8.9"
-    => "sm_89"
-    ```
-
-    ```nix
-    mkRealArchitecture "10.0a"
-    => "sm_100a"
-    ```
-    :::
-  */
-  mkRealArchitecture = cudaCapability: "sm_" + cudaLib.utils.dropDots cudaCapability;
-
-  /**
-    Create a versioned attribute name from a version by replacing dots with underscores.
-
-    # Type
-
-    ```
-    mkVersionedName :: (name :: String) -> (version :: Version) -> String
-    ```
-
-    # Inputs
-
-    `name`
-
-    : The name to use
-
-    `version`
-
-    : The version to use
-
-    # Examples
-
-    :::{.example}
-    ## `cudaLib.utils.mkVersionedName` usage examples
-
-    ```nix
-    mkVersionedName "hello" "1.2.3"
-    => "hello_1_2_3"
-    ```
-
-    ```nix
-    mkVersionedName "cudaPackages" "12.8"
-    => "cudaPackages_12_8"
-    ```
-    :::
-  */
-  mkVersionedName = name: version: "${name}_${cudaLib.utils.dotsToUnderscores version}";
-
-  /**
-    Produces a virtual architecture string from a CUDA capability.
-
-    # Type
-
-    ```
-    mkVirtualArchitecture :: (cudaCapability :: String) -> String
-    ```
-
-    # Inputs
-
-    `cudaCapability`
-
-    : The CUDA capability to convert
-
-    # Examples
-
-    :::{.example}
-    ## `cudaLib.utils.mkVirtualArchitecture` usage examples
-
-    ```nix
-    mkVirtualArchitecture "8.9"
-    => "compute_89"
-    ```
-
-    ```nix
-    mkVirtualArchitecture "10.0a"
-    => "compute_100a"
-    ```
-    :::
-  */
-  mkVirtualArchitecture = cudaCapability: "compute_" + cudaLib.utils.dropDots cudaCapability;
-}
diff --git a/pkgs/development/cuda-modules/lib/utils/versions.nix b/pkgs/development/cuda-modules/lib/utils/versions.nix
deleted file mode 100644
index 976ad65b2b65..000000000000
--- a/pkgs/development/cuda-modules/lib/utils/versions.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{ cudaLib, lib }:
-{
-  /**
-    Extracts the major, minor, and patch version from a string.
-
-    # Type
-
-    ```
-    majorMinorPatch :: (version :: String) -> String
-    ```
-
-    # Inputs
-
-    `version`
-
-    : The version string
-
-    # Examples
-
-    :::{.example}
-    ## `cudaLib.utils.majorMinorPatch` usage examples
-
-    ```nix
-    majorMinorPatch "11.0.3.4"
-    => "11.0.3"
-    ```
-    :::
-  */
-  majorMinorPatch = cudaLib.utils.trimComponents 3;
-
-  /**
-    Get a version string with no more than than the specified number of components.
-
-    # Type
-
-    ```
-    trimComponents :: (numComponents :: Integer) -> (version :: String) -> String
-    ```
-
-    # Inputs
-
-    `numComponents`
-    : A positive integer corresponding to the maximum number of components to keep
-
-    `version`
-    : A version string
-
-    # Examples
-
-    :::{.example}
-    ## `cudaLib.utils.trimComponents` usage examples
-
-    ```nix
-    trimComponents 1 "1.2.3.4"
-    => "1"
-    ```
-
-    ```nix
-    trimComponents 3 "1.2.3.4"
-    => "1.2.3"
-    ```
-
-    ```nix
-    trimComponents 9 "1.2.3.4"
-    => "1.2.3.4"
-    ```
-    :::
-  */
-  trimComponents =
-    n: v:
-    lib.pipe v [
-      lib.splitVersion
-      (lib.take n)
-      (lib.concatStringsSep ".")
-    ];
-}
diff --git a/pkgs/development/cuda-modules/packages/backendStdenv.nix b/pkgs/development/cuda-modules/packages/backendStdenv.nix
index ac9a8ebaf44f..7122ad2da319 100644
--- a/pkgs/development/cuda-modules/packages/backendStdenv.nix
+++ b/pkgs/development/cuda-modules/packages/backendStdenv.nix
@@ -7,7 +7,7 @@
 # Cf. https://github.com/NixOS/nixpkgs/pull/218265 for context
 {
   config,
-  cudaLib,
+  _cuda,
   cudaMajorMinorVersion,
   lib,
   pkgs,
@@ -16,8 +16,8 @@
 }:
 let
   inherit (builtins) toJSON;
-  inherit (cudaLib.data) allSortedCudaCapabilities cudaCapabilityToInfo nvccCompatibilities;
-  inherit (cudaLib.utils)
+  inherit (_cuda.db) allSortedCudaCapabilities cudaCapabilityToInfo nvccCompatibilities;
+  inherit (_cuda.lib)
     _cudaCapabilityIsDefault
     _cudaCapabilityIsSupported
     _evaluateAssertions
diff --git a/pkgs/development/cuda-modules/tests/flags.nix b/pkgs/development/cuda-modules/tests/flags.nix
index d9ae72231c6c..314f69d1b90a 100644
--- a/pkgs/development/cuda-modules/tests/flags.nix
+++ b/pkgs/development/cuda-modules/tests/flags.nix
@@ -1,4 +1,5 @@
 {
+  cudaData,
   cudaLib,
   cudaNamePrefix,
   lib,
@@ -6,8 +7,8 @@
 }:
 let
   inherit (builtins) deepSeq toJSON tryEval;
-  inherit (cudaLib.data) cudaCapabilityToInfo;
-  inherit (cudaLib.utils) formatCapabilities;
+  inherit (cudaData) cudaCapabilityToInfo;
+  inherit (cudaLib) formatCapabilities;
   inherit (lib.asserts) assertMsg;
 in
 # When changing names or formats: pause, validate, and update the assert
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7499ad9b62b1..4a82d04d231e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2723,9 +2723,8 @@ with pkgs;
 
   cron = isc-cron;
 
-  cudaLib = import ../development/cuda-modules/lib;
-
-  cudaFixups = import ../development/cuda-modules/fixups;
+  # Top-level fix-point used in `cudaPackages`' internals
+  _cuda = import ../development/cuda-modules/_cuda;
 
   cudaPackages_11_0 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.0"; };
   cudaPackages_11_1 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.1"; };
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 5870d383291e..53dd4b6029ea 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -22,7 +22,7 @@
 # I've (@connorbaker) attempted to do that, though I'm unsure of how this will interact with overrides.
 {
   config,
-  cudaLib,
+  _cuda,
   cudaMajorMinorVersion,
   lib,
   newScope,
@@ -38,25 +38,28 @@ let
     versions
     ;
 
+  cudaLib = _cuda.lib;
+
   # Since Jetson capabilities are never built by default, we can check if any of them were requested
   # through final.config.cudaCapabilities and use that to determine if we should change some manifest versions.
   # Copied from backendStdenv.
   jetsonCudaCapabilities = lib.filter (
-    cudaCapability: cudaLib.data.cudaCapabilityToInfo.${cudaCapability}.isJetson
-  ) cudaLib.data.allSortedCudaCapabilities;
+    cudaCapability: _cuda.db.cudaCapabilityToInfo.${cudaCapability}.isJetson
+  ) _cuda.db.allSortedCudaCapabilities;
   hasJetsonCudaCapability =
     lib.intersectLists jetsonCudaCapabilities (config.cudaCapabilities or [ ]) != [ ];
-  redistSystem = cudaLib.utils.getRedistSystem hasJetsonCudaCapability stdenv.hostPlatform.system;
+  redistSystem = _cuda.lib.getRedistSystem hasJetsonCudaCapability stdenv.hostPlatform.system;
 
   passthruFunction = final: {
     # NOTE:
-    # It is important that cudaLib and cudaFixups are not part of the package set fixed-point. As described by
+    # It is important that _cuda is not part of the package set fixed-point. As described by
     # @SomeoneSerge:
     # > The layering should be: configuration -> (identifies/is part of) cudaPackages -> (is built using) cudaLib.
     # > No arrows should point in the reverse directions.
     # That is to say that cudaLib should only know about package sets and configurations, because it implements
     # functionality for interpreting configurations, resolving them against data, and constructing package sets.
     # This decision is driven both by a separation of concerns and by "NAMESET STRICTNESS" (see above).
+    # Also see the comment in `pkgs/top-level/all-packages.nix` about the `_cuda` attribute.
 
     inherit cudaMajorMinorVersion;
 
@@ -77,17 +80,17 @@ let
     };
 
     flags =
-      cudaLib.utils.formatCapabilities {
+      cudaLib.formatCapabilities {
         inherit (final.backendStdenv) cudaCapabilities cudaForwardCompat;
-        inherit (cudaLib.data) cudaCapabilityToInfo;
+        inherit (_cuda.db) cudaCapabilityToInfo;
       }
       # TODO(@connorbaker): Enable the corresponding warnings in `../development/cuda-modules/aliases.nix` after some
       # time to allow users to migrate to cudaLib and backendStdenv.
       // {
-        inherit (cudaLib.utils) dropDots;
+        inherit (cudaLib) dropDots;
         cudaComputeCapabilityToName =
-          cudaCapability: cudaLib.data.cudaCapabilityToInfo.${cudaCapability}.archName;
-        dropDot = cudaLib.utils.dropDots;
+          cudaCapability: _cuda.db.cudaCapabilityToInfo.${cudaCapability}.archName;
+        dropDot = cudaLib.dropDots;
         isJetsonBuild = final.backendStdenv.hasJetsonCudaCapability;
       };
 
diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index 4ddda47a766d..6e6e4811604a 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -14,7 +14,7 @@
 
 let
   lib = import ../../lib;
-  cudaLib = import ../development/cuda-modules/lib;
+  inherit (import ../development/cuda-modules/_cuda) cudaLib;
 in
 
 {
@@ -27,7 +27,7 @@ in
   # Attributes passed to nixpkgs.
   nixpkgsArgs ? {
     config = {
-      allowUnfreePredicate = cudaLib.utils.allowUnfreeCudaPredicate;
+      allowUnfreePredicate = cudaLib.allowUnfreeCudaPredicate;
       "${variant}Support" = true;
       inHydra = true;
 
