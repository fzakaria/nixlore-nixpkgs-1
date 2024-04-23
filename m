From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/71] wip
Date: Tue, 23 Apr 2024 03:54:13 +0000
Message-ID: <306172.patch.edbab0a02531@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/edbab0a025318cf890b6b1dc86f2ccd36c237a7c
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cudaPackages.cudatoolkit: 12.3.0 -> 12.3.2; init 12.4.1

cudaPackages.cudnn: update for 9.x

cudaPackages.cuda_cudart: remove stubs workaround

python3Packages.openai-triton: update substituteInPlace and cudaPackages outputs

individual allowFHSReferences, don't use getOutput, refactor setupCudaHook

fixups

fixup

fixup

switch back to cudaFlags; various simplifications

fixup eval errors

remove extra whitespace

fixups

fixup

fixup

fixups

fixups

fixups

fixups

fixups

fixups

fixups

fixups

fixups

fixups

fixups

fixups

fixup

fixup

fixup

mapAttrs mkOption to avoid forgetting to apply it to an argument

alphabetize

Add latest from cuda-redist-find-features; must update to reflect nesting of index in data.indices

update for data.indices and file shuffle

wip

wip

brain hurt ;(

CUDA packages should be visible on all platforms, but not necessarily buildable

switch to utils.mkMissingPackagesBrokenConditions pattern to avoid missing attribute errors

cudaPackages now evaluates deeply

wip

wip

wip

use lazyAttrsOf to avoid strictly evaluating during checks

wip

overrideAttrs doesn't deeply merge attribute sets

fix missing src for cudnn_samples

cudnn_samples: mark as broken for now

cudaPackages: add major versions to avoid need sort and filter packages

cudaPackages.cudnn: fix selection logic (was not using result of filterAttrs)

cudaPackages.cuquantum: fixup

cudaPackages.nccl: broken on CUDA pre-11.4 due to API changes

cudaPackages: add note about recurseIntoAttrs and nixpkgs-review

cudaPackages: temporarily add recurseIntoAttrs on all package sets

cudaPackages.utils: fix usages of mkMissingPackagesBrokenConditions

cudaPackages.tensorrt: use cudatoolkit prior to CUDA 11.4

cudaPackages: set name expressly to make clear where packages originate

cudaPackages.cudnn: requires CUDA 10.1 or later

cudaPackages.libnvvm_samples: allow FHS references

cudaPackages.nsight_compute: fix

cudaPackages.libcal: correct dependency on ucc

cudaPackages.libcublasmp: correct selection logic

cudaPackages: deep overriding of pkgs

cudaPackages: re-add reference to self to fix package selection

Prior to this change, packages like CUDNN would take the newest version of packages like cudatoolkit (which is to say
packages created through packagesFromDirectoryRecursive). That is, cudaPackages_11_0.cudnn_8_5.buildInputs would
reference cudaPackages.cudatoolkit rather than cudatoolkit from the same cudaPackages.

!fixup 3724a77772ca634bd1a053178e5c9731de7bf1ea

wip

cudaPackages.setupCudaHook: wip

cudaPackages_12_5: fixes

cudaPackages.cudnn_samples: require cudnn be available

cudaPackages: guard invalid eval behind badPlatforms

cudaPackages.tensorrt: don't rely on passthru for buildInputs

While this may complicate overriding the package, it does resolve an infinite recursion error.

cudaPackages: create dummy outputs to avoid missing attribute errors

cudaPackages.libcusparse_lt: add overrides and constraints

cudaPackages.tensorrt: handle constraints for unsupported architectures

cudaPackages.cuda_compat: allow FHS references

cudaPackages: fix src selection logic

TODO: update

cudaPackages: enable override and implement per-output overrides

cudaPackages: add setup hook for cuda_cudart.stubs to add to NIX_LDFLAGS

cudaPackages.cuda_cudart.stubs: set LD_LIBRARY_PATH in setup hook

cudaPackages: move setup-cuda-stubs-hook to manifest-builder

wip

fixup after rebase on 2024-07-10

regen JSON as of cuda-redist-find-features@239ee25f2ed08a27e24762be384361d17b8911b8
---
 TODO-PR-306172.md                             |   143 +
 .../science/math/mxnet/default.nix            |     4 +-
 .../science/misc/colmap/default.nix           |     4 +-
 .../fastdeploy-ppocr.nix                      |    15 +-
 pkgs/by-name/mi/mistral-rs/package.nix        |     4 +-
 pkgs/development/cuda-modules/aliases.nix     |     6 +-
 .../cuda-modules/backend-stdenv.nix           |    24 -
 .../cuda-library-samples/extension.nix        |    16 -
 .../cuda-library-samples/generic.nix          |    85 -
 .../data/default.nix                          |    47 +
 .../data/indices/default.nix                  |     6 +
 .../data/indices/package-info.json            | 25086 ++++++++++++++++
 .../data/indices/package-info.nix             |    17 +
 .../indices/sha256-and-relative-path.json     | 12264 ++++++++
 .../data/indices/sha256-and-relative-path.nix |    28 +
 .../cuda-redist-find-features/default.nix     |     7 +
 .../types/default.nix                         |   189 +
 .../types/feature/cuda-versions-in-lib.nix    |    21 +
 .../types/feature/default.nix                 |     7 +
 .../types/feature/outputs.nix                 |    57 +
 .../cuda-redist-find-features/utils.nix       |   163 +
 .../cuda-modules/cuda-samples/extension.nix   |    44 -
 .../cuda-modules/cuda-samples/generic.nix     |    78 -
 .../cuda-modules/cuda/extension.nix           |   106 -
 .../cuda/manifests/feature_11.4.4.json        |  1212 -
 .../cuda/manifests/feature_11.5.2.json        |  1224 -
 .../cuda/manifests/feature_11.6.2.json        |  1224 -
 .../cuda/manifests/feature_11.7.1.json        |  1244 -
 .../cuda/manifests/feature_11.8.0.json        |  1540 -
 .../cuda/manifests/feature_12.0.1.json        |  1622 -
 .../cuda/manifests/feature_12.1.1.json        |  1622 -
 .../cuda/manifests/feature_12.2.2.json        |  1600 -
 .../cuda/manifests/feature_12.3.0.json        |  1316 -
 .../cuda/manifests/redistrib_11.4.4.json      |   862 -
 .../cuda/manifests/redistrib_11.5.2.json      |   873 -
 .../cuda/manifests/redistrib_11.6.2.json      |   873 -
 .../cuda/manifests/redistrib_11.7.1.json      |   885 -
 .../cuda/manifests/redistrib_11.8.0.json      |  1074 -
 .../cuda/manifests/redistrib_12.0.1.json      |  1127 -
 .../cuda/manifests/redistrib_12.1.1.json      |  1127 -
 .../cuda/manifests/redistrib_12.2.2.json      |  1151 -
 .../cuda/manifests/redistrib_12.3.0.json      |   971 -
 .../cuda-modules/cuda/overrides.nix           |   370 -
 .../cuda-modules/cudatoolkit/default.nix      |   420 -
 .../cudatoolkit/redist-wrapper.nix            |    86 -
 .../cuda-modules/cudatoolkit/releases.nix     |   114 -
 pkgs/development/cuda-modules/cudnn/fixup.nix |    74 -
 .../cuda-modules/cudnn/releases.nix           |   298 -
 pkgs/development/cuda-modules/cudnn/shims.nix |    21 -
 .../cuda-modules/cutensor/extension.nix       |   163 -
 .../cutensor/manifests/feature_1.3.3.json     |    44 -
 .../cutensor/manifests/feature_1.4.0.json     |    44 -
 .../cutensor/manifests/feature_1.5.0.json     |    44 -
 .../cutensor/manifests/feature_1.6.2.json     |    44 -
 .../cutensor/manifests/feature_1.7.0.json     |    44 -
 .../cutensor/manifests/redistrib_1.3.3.json   |    32 -
 .../cutensor/manifests/redistrib_1.4.0.json   |    32 -
 .../cutensor/manifests/redistrib_1.5.0.json   |    32 -
 .../cutensor/manifests/redistrib_1.6.2.json   |    32 -
 .../cutensor/manifests/redistrib_1.7.0.json   |    32 -
 .../data/cudatoolkit-runfile-releases.nix     |   126 +
 .../development/cuda-modules/data/default.nix |    94 +
 pkgs/development/cuda-modules/data/gpus.nix   |   204 +
 .../data/nvcc-compatibilities.nix             |   196 +
 pkgs/development/cuda-modules/default.nix     |     9 +
 pkgs/development/cuda-modules/flags.nix       |   397 -
 .../generic-builders/manifest.nix             |   327 -
 .../generic-builders/multiplex.nix            |   144 -
 pkgs/development/cuda-modules/gpus.nix        |   204 -
 .../cuda-modules/manifest-builder/default.nix |   360 +
 .../manifest-builder/setup-cuda-stubs-hook.sh |    88 +
 .../cuda-modules/modules/README.md            |    56 -
 .../cuda-modules/modules/cuda/default.nix     |     4 -
 .../cuda-modules/modules/cudnn/default.nix    |    12 -
 .../cuda-modules/modules/cutensor/default.nix |     4 -
 .../cuda-modules/modules/default.nix          |    10 -
 .../cuda-modules/modules/generic/default.nix  |     7 -
 .../modules/generic/manifests/default.nix     |     7 -
 .../generic/manifests/feature/manifest.nix    |    10 -
 .../generic/manifests/feature/outputs.nix     |    60 -
 .../generic/manifests/feature/package.nix     |    10 -
 .../generic/manifests/feature/release.nix     |    10 -
 .../generic/manifests/redistrib/manifest.nix  |    33 -
 .../generic/manifests/redistrib/package.nix   |    32 -
 .../generic/manifests/redistrib/release.nix   |    36 -
 .../modules/generic/releases/default.nix      |    45 -
 .../modules/generic/types/default.nix         |    39 -
 .../cuda-modules/modules/tensorrt/default.nix |    16 -
 .../cuda-modules/nccl-tests/default.nix       |    82 -
 .../development/cuda-modules/nccl/default.nix |   115 -
 .../cuda-modules/nvcc-compatibilities.nix     |   130 -
 .../cuda-modules/overrides/README.md          |     7 +
 .../overrides/cublasmp/libcal.nix             |     5 +
 .../overrides/cublasmp/libcublasmp.nix        |    23 +
 .../overrides/cuda/cuda_compat.nix            |    13 +
 .../overrides/cuda/cuda_cudart.nix            |    49 +
 .../overrides/cuda/cuda_cupti.nix             |     1 +
 .../overrides/cuda/cuda_demo_suite.nix        |    27 +
 .../overrides/cuda/cuda_documentation.nix     |     1 +
 .../cuda-modules/overrides/cuda/cuda_gdb.nix  |    83 +
 .../overrides/cuda/cuda_nsight.nix            |     1 +
 .../cuda-modules/overrides/cuda/cuda_nvcc.nix |   171 +
 .../cuda-modules/overrides/cuda/cuda_nvml.nix |     1 +
 .../overrides/cuda/cuda_nvml_dev.nix          |     1 +
 .../overrides/cuda/cuda_nvprof.nix            |     8 +
 .../overrides/cuda/cuda_nvrtc.nix             |     1 +
 .../cuda-modules/overrides/cuda/cuda_nvvp.nix |     1 +
 .../overrides/cuda/cuda_sanitizer_api.nix     |     1 +
 .../overrides/cuda/cudnn_samples.nix          |     1 +
 .../overrides/cuda/fabricmanager.nix          |     5 +
 .../cuda-modules/overrides/cuda/imex.nix      |     5 +
 .../cuda-modules/overrides/cuda/libcufile.nix |    24 +
 .../overrides/cuda/libcusolver.nix            |    28 +
 .../overrides/cuda/libcusparse.nix            |    21 +
 .../overrides/cuda/libnvidia_nscq.nix         |     1 +
 .../overrides/cuda/libnvvm_samples.nix        |     1 +
 .../overrides/cuda/nsight_compute.nix         |   129 +
 .../overrides/cuda/nsight_systems.nix         |    87 +
 .../overrides/cuda/nvidia_driver.nix          |     6 +
 .../cuda-modules/overrides/cuda/nvidia_fs.nix |     1 +
 .../cuda-modules/overrides/cudnn/cudnn.nix    |    62 +
 .../overrides/cudnn/cudnn_samples.nix         |    53 +
 .../overrides/cuquantum/cuquantum.nix         |    51 +
 .../overrides/cusolvermp/libcusolvermp.nix    |    32 +
 .../overrides/cusparselt/libcusparse_lt.nix   |    18 +
 .../overrides/cutensor/libcutensor.nix        |    33 +
 .../tensorrt/tensorrt/constraints.nix         |    38 +
 .../overrides/tensorrt/tensorrt/package.nix   |   114 +
 .../development/cuda-modules/package-sets.nix |   257 +
 .../cuda-modules/packages/README.md           |     3 +
 .../auto-add-cuda-compat-runpath.sh           |    27 +
 .../autoAddCudaCompatRunpath/package.nix      |    29 +
 .../cuda-modules/packages/backendStdenv.nix   |    31 +
 .../packages/cuda-library-samples.nix         |   100 +
 .../cuda-modules/packages/cuda-samples.nix    |   144 +
 .../cudatoolkit-legacy-runfile/package.nix    |   423 +
 .../cuda-modules/packages/cudatoolkit.nix     |    88 +
 .../cuda-modules/packages/flags.nix           |   361 +
 .../mark-for-cudatoolkit-root-hook.sh         |    25 +
 .../markForCudatoolkitRootHook/package.nix    |     6 +
 .../cuda-modules/packages/nccl-tests.nix      |    86 +
 .../cuda-modules/packages/nccl.nix            |   130 +
 .../packages/saxpy/CMakeLists.txt             |    12 +
 .../cuda-modules/packages/saxpy/package.nix   |    80 +
 .../cuda-modules/packages/saxpy/saxpy.cu      |    68 +
 .../packages/setupCudaHook/package.nix        |    16 +
 .../packages/setupCudaHook/setup-cuda-hook.sh |   136 +
 .../packages/writeGpuPythonTest.nix           |    29 +
 .../cuda-modules/saxpy/CMakeLists.txt         |    12 -
 .../cuda-modules/saxpy/default.nix            |    77 -
 pkgs/development/cuda-modules/saxpy/saxpy.cu  |    68 -
 .../auto-add-cuda-compat-runpath.sh           |    27 -
 .../cuda-modules/setup-hooks/extension.nix    |    55 -
 .../mark-for-cudatoolkit-root-hook.sh         |    25 -
 .../setup-hooks/setup-cuda-hook.sh            |   122 -
 .../cuda-modules/tensorrt/fixup.nix           |   114 -
 .../cuda-modules/tensorrt/releases.nix        |   130 -
 .../cuda-modules/tensorrt/shims.nix           |    24 -
 pkgs/development/cuda-modules/types.nix       |   144 +
 pkgs/development/cuda-modules/utils.nix       |   580 +
 pkgs/development/libraries/dlib/default.nix   |     6 +-
 .../libraries/onnxruntime/default.nix         |     4 +-
 pkgs/development/libraries/opencv/4.x.nix     |     5 +-
 .../libraries/opensubdiv/default.nix          |     2 +-
 .../libraries/science/math/magma/default.nix  |     2 +-
 .../libraries/science/math/magma/generic.nix  |    16 +-
 .../science/math/tensorrt/extension.nix       |   156 -
 .../science/math/tiny-cuda-nn/default.nix     |     1 +
 pkgs/development/libraries/ucc/default.nix    |     2 +-
 .../python-modules/cupy/default.nix           |     4 +-
 .../python-modules/jaxlib/default.nix         |     4 +-
 .../python-modules/tensorflow/default.nix     |     2 +-
 .../python-modules/torch/default.nix          |     6 +-
 .../python-modules/triton/default.nix         |    35 +-
 pkgs/games/katago/default.nix                 |     3 +
 pkgs/os-specific/linux/dcgm/default.nix       |     7 +-
 pkgs/top-level/all-packages.nix               |    71 +-
 pkgs/top-level/cuda-packages.nix              |   126 -
 178 files changed, 43103 insertions(+), 26643 deletions(-)
 create mode 100644 TODO-PR-306172.md
 delete mode 100644 pkgs/development/cuda-modules/backend-stdenv.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda-library-samples/extension.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda-library-samples/generic.nix
 create mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/data/default.nix
 create mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/default.nix
 create mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/package-info.json
 create mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/package-info.nix
 create mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/sha256-and-relative-path.json
 create mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/sha256-and-relative-path.nix
 create mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/default.nix
 create mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/types/default.nix
 create mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/cuda-versions-in-lib.nix
 create mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/default.nix
 create mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/outputs.nix
 create mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/utils.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda-samples/extension.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda-samples/generic.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda/extension.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.4.4.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.5.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.6.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.7.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.8.0.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.0.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.1.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.2.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.3.0.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.4.4.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.5.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.6.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.7.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.8.0.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.0.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.1.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.2.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.3.0.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/overrides.nix
 delete mode 100644 pkgs/development/cuda-modules/cudatoolkit/default.nix
 delete mode 100644 pkgs/development/cuda-modules/cudatoolkit/redist-wrapper.nix
 delete mode 100644 pkgs/development/cuda-modules/cudatoolkit/releases.nix
 delete mode 100644 pkgs/development/cuda-modules/cudnn/fixup.nix
 delete mode 100644 pkgs/development/cuda-modules/cudnn/releases.nix
 delete mode 100644 pkgs/development/cuda-modules/cudnn/shims.nix
 delete mode 100644 pkgs/development/cuda-modules/cutensor/extension.nix
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_1.3.3.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_1.4.0.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_1.5.0.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_1.6.2.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_1.7.0.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.3.3.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.4.0.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.5.0.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.6.2.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.7.0.json
 create mode 100644 pkgs/development/cuda-modules/data/cudatoolkit-runfile-releases.nix
 create mode 100644 pkgs/development/cuda-modules/data/default.nix
 create mode 100644 pkgs/development/cuda-modules/data/gpus.nix
 create mode 100644 pkgs/development/cuda-modules/data/nvcc-compatibilities.nix
 create mode 100644 pkgs/development/cuda-modules/default.nix
 delete mode 100644 pkgs/development/cuda-modules/flags.nix
 delete mode 100644 pkgs/development/cuda-modules/generic-builders/manifest.nix
 delete mode 100644 pkgs/development/cuda-modules/generic-builders/multiplex.nix
 delete mode 100644 pkgs/development/cuda-modules/gpus.nix
 create mode 100644 pkgs/development/cuda-modules/manifest-builder/default.nix
 create mode 100644 pkgs/development/cuda-modules/manifest-builder/setup-cuda-stubs-hook.sh
 delete mode 100644 pkgs/development/cuda-modules/modules/README.md
 delete mode 100644 pkgs/development/cuda-modules/modules/cuda/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/cudnn/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/cutensor/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/feature/manifest.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/feature/outputs.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/feature/package.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/feature/release.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/redistrib/package.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/releases/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/types/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/tensorrt/default.nix
 delete mode 100644 pkgs/development/cuda-modules/nccl-tests/default.nix
 delete mode 100644 pkgs/development/cuda-modules/nccl/default.nix
 delete mode 100644 pkgs/development/cuda-modules/nvcc-compatibilities.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/README.md
 create mode 100644 pkgs/development/cuda-modules/overrides/cublasmp/libcal.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cublasmp/libcublasmp.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/cuda_compat.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/cuda_cudart.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/cuda_cupti.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/cuda_demo_suite.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/cuda_documentation.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/cuda_gdb.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/cuda_nsight.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/cuda_nvcc.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/cuda_nvml.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/cuda_nvml_dev.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/cuda_nvprof.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/cuda_nvrtc.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/cuda_nvvp.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/cuda_sanitizer_api.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/cudnn_samples.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/fabricmanager.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/imex.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/libcufile.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/libcusolver.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/libcusparse.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/libnvidia_nscq.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/libnvvm_samples.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/nsight_compute.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/nsight_systems.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/nvidia_driver.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuda/nvidia_fs.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cudnn/cudnn.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cudnn/cudnn_samples.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cuquantum/cuquantum.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cusolvermp/libcusolvermp.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cusparselt/libcusparse_lt.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/cutensor/libcutensor.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/tensorrt/tensorrt/constraints.nix
 create mode 100644 pkgs/development/cuda-modules/overrides/tensorrt/tensorrt/package.nix
 create mode 100644 pkgs/development/cuda-modules/package-sets.nix
 create mode 100644 pkgs/development/cuda-modules/packages/README.md
 create mode 100644 pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/auto-add-cuda-compat-runpath.sh
 create mode 100644 pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix
 create mode 100644 pkgs/development/cuda-modules/packages/backendStdenv.nix
 create mode 100644 pkgs/development/cuda-modules/packages/cuda-library-samples.nix
 create mode 100644 pkgs/development/cuda-modules/packages/cuda-samples.nix
 create mode 100644 pkgs/development/cuda-modules/packages/cudatoolkit-legacy-runfile/package.nix
 create mode 100644 pkgs/development/cuda-modules/packages/cudatoolkit.nix
 create mode 100644 pkgs/development/cuda-modules/packages/flags.nix
 create mode 100644 pkgs/development/cuda-modules/packages/markForCudatoolkitRootHook/mark-for-cudatoolkit-root-hook.sh
 create mode 100644 pkgs/development/cuda-modules/packages/markForCudatoolkitRootHook/package.nix
 create mode 100644 pkgs/development/cuda-modules/packages/nccl-tests.nix
 create mode 100644 pkgs/development/cuda-modules/packages/nccl.nix
 create mode 100644 pkgs/development/cuda-modules/packages/saxpy/CMakeLists.txt
 create mode 100644 pkgs/development/cuda-modules/packages/saxpy/package.nix
 create mode 100644 pkgs/development/cuda-modules/packages/saxpy/saxpy.cu
 create mode 100644 pkgs/development/cuda-modules/packages/setupCudaHook/package.nix
 create mode 100644 pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh
 create mode 100644 pkgs/development/cuda-modules/packages/writeGpuPythonTest.nix
 delete mode 100644 pkgs/development/cuda-modules/saxpy/CMakeLists.txt
 delete mode 100644 pkgs/development/cuda-modules/saxpy/default.nix
 delete mode 100644 pkgs/development/cuda-modules/saxpy/saxpy.cu
 delete mode 100644 pkgs/development/cuda-modules/setup-hooks/auto-add-cuda-compat-runpath.sh
 delete mode 100644 pkgs/development/cuda-modules/setup-hooks/extension.nix
 delete mode 100644 pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook.sh
 delete mode 100644 pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook.sh
 delete mode 100644 pkgs/development/cuda-modules/tensorrt/fixup.nix
 delete mode 100644 pkgs/development/cuda-modules/tensorrt/releases.nix
 delete mode 100644 pkgs/development/cuda-modules/tensorrt/shims.nix
 create mode 100644 pkgs/development/cuda-modules/types.nix
 create mode 100644 pkgs/development/cuda-modules/utils.nix
 delete mode 100644 pkgs/development/libraries/science/math/tensorrt/extension.nix
 delete mode 100644 pkgs/top-level/cuda-packages.nix

[nixlore: this patch is 2325185 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/TODO-PR-306172.md b/TODO-PR-306172.md
diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
diff --git a/pkgs/development/cuda-modules/aliases.nix b/pkgs/development/cuda-modules/aliases.nix
diff --git a/pkgs/development/cuda-modules/backend-stdenv.nix b/pkgs/development/cuda-modules/backend-stdenv.nix
diff --git a/pkgs/development/cuda-modules/cuda-library-samples/extension.nix b/pkgs/development/cuda-modules/cuda-library-samples/extension.nix
diff --git a/pkgs/development/cuda-modules/cuda-library-samples/generic.nix b/pkgs/development/cuda-modules/cuda-library-samples/generic.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/data/default.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/data/default.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/default.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/default.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/package-info.json b/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/package-info.json
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/package-info.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/package-info.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/sha256-and-relative-path.json b/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/sha256-and-relative-path.json
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/sha256-and-relative-path.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/sha256-and-relative-path.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/default.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/default.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/types/default.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/types/default.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/cuda-versions-in-lib.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/cuda-versions-in-lib.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/default.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/default.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/outputs.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/outputs.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/utils.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/utils.nix
diff --git a/pkgs/development/cuda-modules/cuda-samples/extension.nix b/pkgs/development/cuda-modules/cuda-samples/extension.nix
diff --git a/pkgs/development/cuda-modules/cuda-samples/generic.nix b/pkgs/development/cuda-modules/cuda-samples/generic.nix
diff --git a/pkgs/development/cuda-modules/cuda/extension.nix b/pkgs/development/cuda-modules/cuda/extension.nix
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.4.4.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.4.4.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.5.2.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.5.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.6.2.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.6.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.7.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.7.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.8.0.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.8.0.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.0.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.0.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.1.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.1.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.2.2.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.2.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.3.0.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.3.0.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.4.4.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.4.4.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.5.2.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.5.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.6.2.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.6.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.7.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.7.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.8.0.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.8.0.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.0.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.0.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.1.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.1.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.2.2.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.2.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.3.0.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.3.0.json
diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
diff --git a/pkgs/development/cuda-modules/cudatoolkit/default.nix b/pkgs/development/cuda-modules/cudatoolkit/default.nix
diff --git a/pkgs/development/cuda-modules/cudatoolkit/redist-wrapper.nix b/pkgs/development/cuda-modules/cudatoolkit/redist-wrapper.nix
diff --git a/pkgs/development/cuda-modules/cudatoolkit/releases.nix b/pkgs/development/cuda-modules/cudatoolkit/releases.nix
diff --git a/pkgs/development/cuda-modules/cudnn/fixup.nix b/pkgs/development/cuda-modules/cudnn/fixup.nix
diff --git a/pkgs/development/cuda-modules/cudnn/releases.nix b/pkgs/development/cuda-modules/cudnn/releases.nix
diff --git a/pkgs/development/cuda-modules/cudnn/shims.nix b/pkgs/development/cuda-modules/cudnn/shims.nix
diff --git a/pkgs/development/cuda-modules/cutensor/extension.nix b/pkgs/development/cuda-modules/cutensor/extension.nix
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.3.3.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.3.3.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.4.0.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.4.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.5.0.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.5.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.6.2.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.6.2.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.7.0.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.7.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.3.3.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.3.3.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.4.0.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.4.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.5.0.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.5.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.6.2.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.6.2.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.7.0.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.7.0.json
diff --git a/pkgs/development/cuda-modules/data/cudatoolkit-runfile-releases.nix b/pkgs/development/cuda-modules/data/cudatoolkit-runfile-releases.nix
diff --git a/pkgs/development/cuda-modules/data/default.nix b/pkgs/development/cuda-modules/data/default.nix
diff --git a/pkgs/development/cuda-modules/data/gpus.nix b/pkgs/development/cuda-modules/data/gpus.nix
diff --git a/pkgs/development/cuda-modules/data/nvcc-compatibilities.nix b/pkgs/development/cuda-modules/data/nvcc-compatibilities.nix
diff --git a/pkgs/development/cuda-modules/default.nix b/pkgs/development/cuda-modules/default.nix
diff --git a/pkgs/development/cuda-modules/flags.nix b/pkgs/development/cuda-modules/flags.nix
diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
diff --git a/pkgs/development/cuda-modules/gpus.nix b/pkgs/development/cuda-modules/gpus.nix
diff --git a/pkgs/development/cuda-modules/manifest-builder/default.nix b/pkgs/development/cuda-modules/manifest-builder/default.nix
diff --git a/pkgs/development/cuda-modules/manifest-builder/setup-cuda-stubs-hook.sh b/pkgs/development/cuda-modules/manifest-builder/setup-cuda-stubs-hook.sh
diff --git a/pkgs/development/cuda-modules/modules/README.md b/pkgs/development/cuda-modules/modules/README.md
diff --git a/pkgs/development/cuda-modules/modules/cuda/default.nix b/pkgs/development/cuda-modules/modules/cuda/default.nix
diff --git a/pkgs/development/cuda-modules/modules/cudnn/default.nix b/pkgs/development/cuda-modules/modules/cudnn/default.nix
diff --git a/pkgs/development/cuda-modules/modules/cutensor/default.nix b/pkgs/development/cuda-modules/modules/cutensor/default.nix
diff --git a/pkgs/development/cuda-modules/modules/default.nix b/pkgs/development/cuda-modules/modules/default.nix
diff --git a/pkgs/development/cuda-modules/modules/generic/default.nix b/pkgs/development/cuda-modules/modules/generic/default.nix
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/default.nix b/pkgs/development/cuda-modules/modules/generic/manifests/default.nix
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/feature/manifest.nix b/pkgs/development/cuda-modules/modules/generic/manifests/feature/manifest.nix
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/feature/outputs.nix b/pkgs/development/cuda-modules/modules/generic/manifests/feature/outputs.nix
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/feature/package.nix b/pkgs/development/cuda-modules/modules/generic/manifests/feature/package.nix
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/feature/release.nix b/pkgs/development/cuda-modules/modules/generic/manifests/feature/release.nix
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/package.nix b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/package.nix
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix
diff --git a/pkgs/development/cuda-modules/modules/generic/releases/default.nix b/pkgs/development/cuda-modules/modules/generic/releases/default.nix
diff --git a/pkgs/development/cuda-modules/modules/generic/types/default.nix b/pkgs/development/cuda-modules/modules/generic/types/default.nix
diff --git a/pkgs/development/cuda-modules/modules/tensorrt/default.nix b/pkgs/development/cuda-modules/modules/tensorrt/default.nix
diff --git a/pkgs/development/cuda-modules/nccl-tests/default.nix b/pkgs/development/cuda-modules/nccl-tests/default.nix
diff --git a/pkgs/development/cuda-modules/nccl/default.nix b/pkgs/development/cuda-modules/nccl/default.nix
diff --git a/pkgs/development/cuda-modules/nvcc-compatibilities.nix b/pkgs/development/cuda-modules/nvcc-compatibilities.nix
diff --git a/pkgs/development/cuda-modules/overrides/README.md b/pkgs/development/cuda-modules/overrides/README.md
diff --git a/pkgs/development/cuda-modules/overrides/cublasmp/libcal.nix b/pkgs/development/cuda-modules/overrides/cublasmp/libcal.nix
diff --git a/pkgs/development/cuda-modules/overrides/cublasmp/libcublasmp.nix b/pkgs/development/cuda-modules/overrides/cublasmp/libcublasmp.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_compat.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_compat.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_cudart.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_cudart.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_cupti.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_cupti.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_demo_suite.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_demo_suite.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_documentation.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_documentation.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_gdb.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_gdb.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_nsight.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_nsight.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_nvcc.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_nvcc.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_nvml.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_nvml.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_nvml_dev.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_nvml_dev.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_nvprof.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_nvprof.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_nvrtc.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_nvrtc.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_nvvp.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_nvvp.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_sanitizer_api.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_sanitizer_api.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cudnn_samples.nix b/pkgs/development/cuda-modules/overrides/cuda/cudnn_samples.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/fabricmanager.nix b/pkgs/development/cuda-modules/overrides/cuda/fabricmanager.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/imex.nix b/pkgs/development/cuda-modules/overrides/cuda/imex.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/libcufile.nix b/pkgs/development/cuda-modules/overrides/cuda/libcufile.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/libcusolver.nix b/pkgs/development/cuda-modules/overrides/cuda/libcusolver.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/libcusparse.nix b/pkgs/development/cuda-modules/overrides/cuda/libcusparse.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/libnvidia_nscq.nix b/pkgs/development/cuda-modules/overrides/cuda/libnvidia_nscq.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/libnvvm_samples.nix b/pkgs/development/cuda-modules/overrides/cuda/libnvvm_samples.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/nsight_compute.nix b/pkgs/development/cuda-modules/overrides/cuda/nsight_compute.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/nsight_systems.nix b/pkgs/development/cuda-modules/overrides/cuda/nsight_systems.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/nvidia_driver.nix b/pkgs/development/cuda-modules/overrides/cuda/nvidia_driver.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuda/nvidia_fs.nix b/pkgs/development/cuda-modules/overrides/cuda/nvidia_fs.nix
diff --git a/pkgs/development/cuda-modules/overrides/cudnn/cudnn.nix b/pkgs/development/cuda-modules/overrides/cudnn/cudnn.nix
diff --git a/pkgs/development/cuda-modules/overrides/cudnn/cudnn_samples.nix b/pkgs/development/cuda-modules/overrides/cudnn/cudnn_samples.nix
diff --git a/pkgs/development/cuda-modules/overrides/cuquantum/cuquantum.nix b/pkgs/development/cuda-modules/overrides/cuquantum/cuquantum.nix
diff --git a/pkgs/development/cuda-modules/overrides/cusolvermp/libcusolvermp.nix b/pkgs/development/cuda-modules/overrides/cusolvermp/libcusolvermp.nix
diff --git a/pkgs/development/cuda-modules/overrides/cusparselt/libcusparse_lt.nix b/pkgs/development/cuda-modules/overrides/cusparselt/libcusparse_lt.nix
diff --git a/pkgs/development/cuda-modules/overrides/cutensor/libcutensor.nix b/pkgs/development/cuda-modules/overrides/cutensor/libcutensor.nix
diff --git a/pkgs/development/cuda-modules/overrides/tensorrt/tensorrt/constraints.nix b/pkgs/development/cuda-modules/overrides/tensorrt/tensorrt/constraints.nix
diff --git a/pkgs/development/cuda-modules/overrides/tensorrt/tensorrt/package.nix b/pkgs/development/cuda-modules/overrides/tensorrt/tensorrt/package.nix
diff --git a/pkgs/development/cuda-modules/package-sets.nix b/pkgs/development/cuda-modules/package-sets.nix
diff --git a/pkgs/development/cuda-modules/packages/README.md b/pkgs/development/cuda-modules/packages/README.md
diff --git a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/auto-add-cuda-compat-runpath.sh b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/auto-add-cuda-compat-runpath.sh
diff --git a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix
diff --git a/pkgs/development/cuda-modules/packages/backendStdenv.nix b/pkgs/development/cuda-modules/packages/backendStdenv.nix
diff --git a/pkgs/development/cuda-modules/packages/cuda-library-samples.nix b/pkgs/development/cuda-modules/packages/cuda-library-samples.nix
diff --git a/pkgs/development/cuda-modules/packages/cuda-samples.nix b/pkgs/development/cuda-modules/packages/cuda-samples.nix
diff --git a/pkgs/development/cuda-modules/packages/cudatoolkit-legacy-runfile/package.nix b/pkgs/development/cuda-modules/packages/cudatoolkit-legacy-runfile/package.nix
diff --git a/pkgs/development/cuda-modules/packages/cudatoolkit.nix b/pkgs/development/cuda-modules/packages/cudatoolkit.nix
diff --git a/pkgs/development/cuda-modules/packages/flags.nix b/pkgs/development/cuda-modules/packages/flags.nix
diff --git a/pkgs/development/cuda-modules/packages/markForCudatoolkitRootHook/mark-for-cudatoolkit-root-hook.sh b/pkgs/development/cuda-modules/packages/markForCudatoolkitRootHook/mark-for-cudatoolkit-root-hook.sh
diff --git a/pkgs/development/cuda-modules/packages/markForCudatoolkitRootHook/package.nix b/pkgs/development/cuda-modules/packages/markForCudatoolkitRootHook/package.nix
diff --git a/pkgs/development/cuda-modules/packages/nccl-tests.nix b/pkgs/development/cuda-modules/packages/nccl-tests.nix
diff --git a/pkgs/development/cuda-modules/packages/nccl.nix b/pkgs/development/cuda-modules/packages/nccl.nix
diff --git a/pkgs/development/cuda-modules/packages/saxpy/CMakeLists.txt b/pkgs/development/cuda-modules/packages/saxpy/CMakeLists.txt
diff --git a/pkgs/development/cuda-modules/packages/saxpy/package.nix b/pkgs/development/cuda-modules/packages/saxpy/package.nix
diff --git a/pkgs/development/cuda-modules/packages/saxpy/saxpy.cu b/pkgs/development/cuda-modules/packages/saxpy/saxpy.cu
diff --git a/pkgs/development/cuda-modules/packages/setupCudaHook/package.nix b/pkgs/development/cuda-modules/packages/setupCudaHook/package.nix
diff --git a/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh b/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh
diff --git a/pkgs/development/cuda-modules/packages/writeGpuPythonTest.nix b/pkgs/development/cuda-modules/packages/writeGpuPythonTest.nix
diff --git a/pkgs/development/cuda-modules/saxpy/CMakeLists.txt b/pkgs/development/cuda-modules/saxpy/CMakeLists.txt
diff --git a/pkgs/development/cuda-modules/saxpy/default.nix b/pkgs/development/cuda-modules/saxpy/default.nix
diff --git a/pkgs/development/cuda-modules/saxpy/saxpy.cu b/pkgs/development/cuda-modules/saxpy/saxpy.cu
diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-add-cuda-compat-runpath.sh b/pkgs/development/cuda-modules/setup-hooks/auto-add-cuda-compat-runpath.sh
diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
diff --git a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook.sh b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook.sh
diff --git a/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook.sh b/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook.sh
diff --git a/pkgs/development/cuda-modules/tensorrt/fixup.nix b/pkgs/development/cuda-modules/tensorrt/fixup.nix
diff --git a/pkgs/development/cuda-modules/tensorrt/releases.nix b/pkgs/development/cuda-modules/tensorrt/releases.nix
diff --git a/pkgs/development/cuda-modules/tensorrt/shims.nix b/pkgs/development/cuda-modules/tensorrt/shims.nix
diff --git a/pkgs/development/cuda-modules/types.nix b/pkgs/development/cuda-modules/types.nix
diff --git a/pkgs/development/cuda-modules/utils.nix b/pkgs/development/cuda-modules/utils.nix
diff --git a/pkgs/development/libraries/dlib/default.nix b/pkgs/development/libraries/dlib/default.nix
diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
diff --git a/pkgs/development/libraries/opensubdiv/default.nix b/pkgs/development/libraries/opensubdiv/default.nix
diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
diff --git a/pkgs/development/libraries/science/math/tensorrt/extension.nix b/pkgs/development/libraries/science/math/tensorrt/extension.nix
diff --git a/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix b/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix
diff --git a/pkgs/development/libraries/ucc/default.nix b/pkgs/development/libraries/ucc/default.nix
diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/edbab0a025318cf890b6b1dc86f2ccd36c237a7c.patch
