From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cuda-modules: wip refactor for cross-compilation
Date: Wed, 20 Dec 2023 04:17:45 +0000
Message-ID: <275560.patch.1a71265b7a78@nixpkgs.nixlore.dev>
In-Reply-To: <275560@nixpkgs.nixlore.dev>
References: <275560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275560/commits/1a71265b7a788247f66b3647fd66a98ea633f749
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/backend-stdenv.nix           |   4 +-
 pkgs/development/cuda-modules/cuda/fixups.nix | 174 -------
 .../cuda-modules/cuda/meta-fixup.nix          |  19 -
 pkgs/development/cuda-modules/cudnn/fixup.nix |  69 ---
 pkgs/development/cuda-modules/cudnn/shims.nix |  21 -
 .../cuda-modules/cutensor/extension.nix       | 164 -------
 .../cutensor/manifests/feature_1.3.3.json     |  44 --
 .../cutensor/manifests/feature_1.4.0.json     |  44 --
 .../cutensor/manifests/feature_1.5.0.json     |  44 --
 .../cutensor/manifests/feature_1.6.2.json     |  44 --
 .../cutensor/manifests/feature_1.7.0.json     |  44 --
 .../cutensor/manifests/redistrib_1.3.3.json   |  32 --
 .../cutensor/manifests/redistrib_1.4.0.json   |  32 --
 .../cutensor/manifests/redistrib_1.5.0.json   |  32 --
 .../cutensor/manifests/redistrib_1.6.2.json   |  32 --
 .../cutensor/manifests/redistrib_1.7.0.json   |  32 --
 pkgs/development/cuda-modules/flags.nix       |  37 +-
 .../generic-builders/multiplex.nix            |  41 +-
 pkgs/development/cuda-modules/gpus.nix        | 204 --------
 .../cuda-modules/modules/cuda/default.nix     | 112 +++--
 .../cuda-modules/modules/cuda/fixup.nix       |  18 +
 .../cuda-modules/modules/cuda/fixups.nix      | 174 +++++++
 .../cuda-modules/modules/cudnn/default.nix    |  21 +-
 .../cuda-modules/modules/cudnn/fixup.nix      |  69 +++
 .../cuda-modules/modules/cudnn/shims.nix      |  21 +
 .../cuda-modules/modules/cutensor/default.nix |  58 ++-
 .../cuda-modules/modules/cutensor/fixup.nix   |  30 ++
 .../cutensor/manifests/feature_1.3.3.json     |  44 ++
 .../cutensor/manifests/feature_1.4.0.json     |  44 ++
 .../cutensor/manifests/feature_1.5.0.json     |  44 ++
 .../cutensor/manifests/feature_1.6.2.json     |  44 ++
 .../cutensor/manifests/feature_1.7.0.json     |  44 ++
 .../cutensor/manifests/redistrib_1.3.3.json   |  32 ++
 .../cutensor/manifests/redistrib_1.4.0.json   |  32 ++
 .../cutensor/manifests/redistrib_1.5.0.json   |  32 ++
 .../cutensor/manifests/redistrib_1.6.2.json   |  32 ++
 .../cutensor/manifests/redistrib_1.7.0.json   |  32 ++
 .../cuda-modules/modules/default.nix          |  29 +-
 .../modules/generic/manifests/default.nix     | 104 ++++-
 .../modules/generic/types/default.nix         |  34 +-
 .../development/cuda-modules/modules/gpus.nix | 236 ++++++++++
 .../modules/nvcc-compatibilities.nix          | 149 ++++++
 .../cuda-modules/modules/tensorrt/default.nix |  22 +-
 .../cuda-modules/modules/tensorrt/fixup.nix   | 117 +++++
 .../modules/tensorrt/releases.nix             | 128 +++++
 .../cuda-modules/modules/tensorrt/shims.nix   |  24 +
 .../cuda-modules/modules/versions.nix         |  31 ++
 .../cuda-modules/nvcc-compatibilities.nix     | 124 -----
 .../cuda-modules/setup-hooks/default.nix      |  88 ++--
 .../cuda-modules/tensorrt/fixup.nix           | 113 -----
 .../cuda-modules/tensorrt/releases.nix        | 130 ------
 .../cuda-modules/tensorrt/shims.nix           |  16 -
 pkgs/top-level/all-packages.nix               |  42 +-
 pkgs/top-level/cuda-packages.nix              | 440 +++++++++++-------
 54 files changed, 2035 insertions(+), 1788 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/cuda/fixups.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda/meta-fixup.nix
 delete mode 100644 pkgs/development/cuda-modules/cudnn/fixup.nix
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
 delete mode 100644 pkgs/development/cuda-modules/gpus.nix
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/fixup.nix
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/fixups.nix
 create mode 100644 pkgs/development/cuda-modules/modules/cudnn/fixup.nix
 create mode 100644 pkgs/development/cuda-modules/modules/cudnn/shims.nix
 create mode 100644 pkgs/development/cuda-modules/modules/cutensor/fixup.nix
 create mode 100644 pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.3.3.json
 create mode 100644 pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.4.0.json
 create mode 100644 pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.5.0.json
 create mode 100644 pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.6.2.json
 create mode 100644 pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.7.0.json
 create mode 100644 pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.3.3.json
 create mode 100644 pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.4.0.json
 create mode 100644 pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.5.0.json
 create mode 100644 pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.6.2.json
 create mode 100644 pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.7.0.json
 create mode 100644 pkgs/development/cuda-modules/modules/gpus.nix
 create mode 100644 pkgs/development/cuda-modules/modules/nvcc-compatibilities.nix
 create mode 100644 pkgs/development/cuda-modules/modules/tensorrt/fixup.nix
 create mode 100644 pkgs/development/cuda-modules/modules/tensorrt/releases.nix
 create mode 100644 pkgs/development/cuda-modules/modules/tensorrt/shims.nix
 create mode 100644 pkgs/development/cuda-modules/modules/versions.nix
 delete mode 100644 pkgs/development/cuda-modules/nvcc-compatibilities.nix
 delete mode 100644 pkgs/development/cuda-modules/tensorrt/fixup.nix
 delete mode 100644 pkgs/development/cuda-modules/tensorrt/releases.nix
 delete mode 100644 pkgs/development/cuda-modules/tensorrt/shims.nix

diff --git a/pkgs/development/cuda-modules/backend-stdenv.nix b/pkgs/development/cuda-modules/backend-stdenv.nix
index 10fedd1e6f27..2ad3b92286c8 100644
--- a/pkgs/development/cuda-modules/backend-stdenv.nix
+++ b/pkgs/development/cuda-modules/backend-stdenv.nix
@@ -1,6 +1,6 @@
 {
+  config,
   lib,
-  nvccCompatibilities,
   cudaVersion,
   buildPackages,
   overrideCC,
@@ -8,7 +8,7 @@
   wrapCCWith,
 }:
 let
-  gccMajorVersion = nvccCompatibilities.${cudaVersion}.gccMaxMajorVersion;
+  gccMajorVersion = config.nvccCompatibilities.${cudaVersion}.gccMaxMajorVersion;
   # We use buildPackages (= pkgsBuildHost) because we look for a gcc that
   # runs on our build platform, and that produces executables for the host
   # platform (= platform on which we deploy and run the downstream packages).
diff --git a/pkgs/development/cuda-modules/cuda/fixups.nix b/pkgs/development/cuda-modules/cuda/fixups.nix
deleted file mode 100644
index 0990be103aac..000000000000
--- a/pkgs/development/cuda-modules/cuda/fixups.nix
+++ /dev/null
@@ -1,174 +0,0 @@
-# Attribute set where each package name maps to a function which, when `callPackage` is called on it,
-# returns a function to be provided to `overrideAttrs` to override the attributes of that package.
-# NOTE: Unless a package is always available, do not take it by name in the callPackage arguments;
-# instead, take cudaPackages and use the package you need within a guard (e.g., cudaVersionAtLeast).
-{
-  libcufile =
-    {
-      cudaVersionOlder,
-      lib,
-      libcublas,
-      numactl,
-      rdma-core,
-    }:
-    prevAttrs:
-    (prevAttrs: {
-      buildInputs = prevAttrs.buildInputs ++ [
-        libcublas.lib
-        numactl
-        rdma-core
-      ];
-      # Before 11.7 libcufile depends on itself for some reason.
-      env.autoPatchelfIgnoreMissingDeps =
-        prevAttrs.env.autoPatchelfIgnoreMissingDeps
-        + lib.optionalString (cudaVersionOlder "11.7") " libcufile.so.0";
-    });
-
-  libcusolver =
-    {
-      cudaPackages,
-      cudaVersionAtLeast,
-      lib,
-      libcublas,
-    }:
-    prevAttrs: {
-      buildInputs =
-        prevAttrs.buildInputs
-        # Always depends on this
-        ++ [ libcublas.lib ]
-        # Dependency from 12.0 and on
-        ++ lib.optionals (cudaVersionAtLeast "12.0") [ cudaPackages.libnvjitlink.lib ]
-        # Dependency from 12.1 and on
-        ++ lib.optionals (cudaVersionAtLeast "12.1") [ cudaPackages.libcusparse.lib ];
-    };
-
-  libcusparse =
-    {
-      cudaPackages,
-      cudaVersionAtLeast,
-      lib,
-    }:
-    prevAttrs: {
-      buildInputs =
-        prevAttrs.buildInputs
-        ++ lib.optionals (cudaVersionAtLeast "12.0") [ cudaPackages.libnvjitlink.lib ];
-    };
-
-  cuda_compat =
-    { flags }:
-    prevAttrs: {
-      env.autoPatchelfIgnoreMissingDeps =
-        prevAttrs.env.autoPatchelfIgnoreMissingDeps + " libnvrm_gpu.so libnvrm_mem.so libnvdla_runtime.so";
-      # `cuda_compat` only works on aarch64-linux, and only when building for Jetson devices.
-      brokenConditions = prevAttrs.brokenConditions // {
-        "Trying to use cuda_compat on aarch64-linux targeting non-Jetson devices" = !flags.isJetsonBuild;
-      };
-    };
-
-  cuda_gdb =
-    {
-      cudaVersionAtLeast,
-      gmp,
-      lib,
-    }:
-    prevAttrs: {
-      buildInputs =
-        prevAttrs.buildInputs
-        # x86_64 only needs gmp from 12.0 and on
-        ++ lib.optionals (cudaVersionAtLeast "12.0") [ gmp ];
-    };
-
-  cuda_nvcc =
-    { setupCudaHook }:
-    prevAttrs: {
-      propagatedBuildInputs = [ setupCudaHook ];
-
-      meta = (prevAttrs.meta or { }) // {
-        mainProgram = "nvcc";
-      };
-    };
-
-  cuda_nvprof =
-    { cuda_cupti }: prevAttrs: { buildInputs = prevAttrs.buildInputs ++ [ cuda_cupti.lib ]; };
-
-  cuda_demo_suite =
-    {
-      freeglut,
-      libcufft,
-      libcurand,
-      libGLU,
-      libglvnd,
-      mesa,
-    }:
-    prevAttrs: {
-      buildInputs = prevAttrs.buildInputs ++ [
-        freeglut
-        libcufft.lib
-        libcurand.lib
-        libGLU
-        libglvnd
-        mesa
-      ];
-    };
-
-  nsight_compute =
-    {
-      lib,
-      qt5,
-      qt6,
-    }:
-    prevAttrs: {
-      nativeBuildInputs =
-        prevAttrs.nativeBuildInputs
-        ++ lib.optionals (lib.versionOlder prevAttrs.version "2022.2.0") [ qt5.wrapQtAppsHook ]
-        ++ lib.optionals (lib.versionAtLeast prevAttrs.version "2022.2.0") [ qt6.wrapQtAppsHook ];
-      buildInputs =
-        prevAttrs.buildInputs
-        ++ lib.optionals (lib.versionOlder prevAttrs.version "2022.2.0") [ qt5.qtwebview ]
-        ++ lib.optionals (lib.versionAtLeast prevAttrs.version "2022.2.0") [ qt6.qtwebview ];
-    };
-
-  nsight_systems =
-    {
-      alsa-lib,
-      e2fsprogs,
-      lib,
-      nss,
-      numactl,
-      pulseaudio,
-      qt5,
-      qt6,
-      wayland,
-      xorg,
-    }:
-    prevAttrs: {
-      nativeBuildInputs =
-        prevAttrs.nativeBuildInputs
-        ++ lib.optionals (lib.versionOlder prevAttrs.version "2022.2.0") [ qt5.wrapQtAppsHook ]
-        ++ lib.optionals (lib.versionAtLeast prevAttrs.version "2022.2.0") [ qt6.wrapQtAppsHook ];
-      buildInputs =
-        prevAttrs.buildInputs
-        ++ [
-          alsa-lib
-          e2fsprogs
-          nss
-          numactl
-          pulseaudio
-          wayland
-          xorg.libXcursor
-          xorg.libXdamage
-          xorg.libXrandr
-          xorg.libXtst
-        ]
-        ++ lib.optionals (lib.versionOlder prevAttrs.version "2022.2.0") [ qt5.qtwebview ]
-        ++ lib.optionals (lib.versionAtLeast prevAttrs.version "2022.2.0") [ qt6.qtwebview ];
-    };
-
-  nvidia_driver =
-    { }:
-    {
-      # No need to support this package as we have drivers already
-      # in linuxPackages.
-      meta.broken = true;
-    };
-}
diff --git a/pkgs/development/cuda-modules/cuda/meta-fixup.nix b/pkgs/development/cuda-modules/cuda/meta-fixup.nix
deleted file mode 100644
index 7cbe983b3bc4..000000000000
--- a/pkgs/development/cuda-modules/cuda/meta-fixup.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-# A function which when callPackage'd returns a function to be given to overrideAttrs.
-{
-  lib,
-  manifests,
-  nullableOr,
-  ...
-}:
-prevAttrs:
-prevAttrs
-// {
-  # Add the package-specific license.
-  meta = prevAttrs.meta // {
-    license = lib.licenses.nvidiaCudaRedist // {
-      url =
-        "https://developer.download.nvidia.com/compute/cuda/redist/"
-        + nullableOr "${prevAttrs.pname}/LICENSE.txt" manifests.redistrib.${prevAttrs.pname}.license_path;
-    };
-  };
-}
diff --git a/pkgs/development/cuda-modules/cudnn/fixup.nix b/pkgs/development/cuda-modules/cudnn/fixup.nix
deleted file mode 100644
index 6059863960f0..000000000000
--- a/pkgs/development/cuda-modules/cudnn/fixup.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  cudaVersion,
-  fetchurl,
-  cudaPackages,
-  lib,
-  package,
-  patchelf,
-  zlib,
-  ...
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
-  src = fetchurl {inherit (package) url hash;};
-
-  # Useful for inspecting why something went wrong.
-  brokenConditions =
-    let
-      cudaTooOld = strings.versionOlder cudaVersion package.minCudaVersion;
-      cudaTooNew =
-        (package.maxCudaVersion != null) && strings.versionOlder package.maxCudaVersion cudaVersion;
-    in
-    prevAttrs.brokenConditions
-    // {
-      "CUDA version is too old" = cudaTooOld;
-      "CUDA version is too new" = cudaTooNew;
-    };
-
-  buildInputs =
-    prevAttrs.buildInputs
-    ++ [zlib]
-    ++ lists.optionals finalAttrs.passthru.useCudatoolkitRunfile [cudaPackages.cudatoolkit]
-    ++ lists.optionals (!finalAttrs.passthru.useCudatoolkitRunfile) [cudaPackages.libcublas.lib];
-
-  # Tell autoPatchelf about runtime dependencies.
-  # NOTE: Versions from CUDNN releases have four components.
-  postFixup = strings.optionalString (strings.versionAtLeast finalAttrs.version "8.0.5.0") ''
-    ${meta.getExe' patchelf "patchelf"} $lib/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
-    ${meta.getExe' patchelf "patchelf"} $lib/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
-  '';
-
-  passthru.useCudatoolkitRunfile = strings.versionOlder cudaVersion "11.3.999";
-
-  meta = prevAttrs.meta // {
-    homepage = "https://developer.nvidia.com/cudnn";
-    maintainers =
-      prevAttrs.meta.maintainers
-      ++ (
-        with maintainers; [
-          mdaiter
-          samuela
-          connorbaker
-        ]
-      );
-    license = {
-      shortName = "cuDNN EULA";
-      fullName = "NVIDIA cuDNN Software License Agreement (EULA)";
-      url = "https://docs.nvidia.com/deeplearning/sdk/cudnn-sla/index.html#supplement";
-      free = false;
-      redistributable = !finalAttrs.passthru.useCudatoolkitRunfile;
-    };
-  };
-}
diff --git a/pkgs/development/cuda-modules/cudnn/shims.nix b/pkgs/development/cuda-modules/cudnn/shims.nix
deleted file mode 100644
index 8cfc6847665a..000000000000
--- a/pkgs/development/cuda-modules/cudnn/shims.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-# Shims to mimic the shape of ../modules/generic/manifests/{feature,redistrib}/manifest.nix
-{
-  lib,
-  package,
-  # redistArch :: Optional String
-  # String is null if the given architecture is unsupported.
-  redistArch,
-}:
-{
-  feature.cudnn = lib.optionalAttrs (redistArch != null) {
-    ${redistArch}.outputs = {
-      lib = true;
-      static = true;
-      dev = true;
-    };
-  };
-  redistrib.cudnn = {
-    name = "NVIDIA CUDA Deep Neural Network library (cuDNN)";
-    inherit (package) version;
-  };
-}
diff --git a/pkgs/development/cuda-modules/cutensor/extension.nix b/pkgs/development/cuda-modules/cutensor/extension.nix
deleted file mode 100644
index b762fd22ede8..000000000000
--- a/pkgs/development/cuda-modules/cutensor/extension.nix
+++ /dev/null
@@ -1,164 +0,0 @@
-# Support matrix can be found at
-# https://docs.nvidia.com/deeplearning/cudnn/archives/cudnn-880/support-matrix/index.html
-#
-# TODO(@connorbaker):
-# This is a very similar strategy to CUDA/CUDNN:
-#
-# - Get all versions supported by the current release of CUDA
-# - Build all of them
-# - Make the newest the default
-#
-# Unique twists:
-#
-# - Instead of providing different releases for each version of CUDA, CuTensor has multiple subdirectories in `lib`
-#   -- one for each version of CUDA.
-{
-  cudaVersion,
-  flags,
-  hostPlatform,
-  lib,
-  mkVersionedPackageName,
-}:
-let
-  inherit (lib)
-    attrsets
-    lists
-    modules
-    versions
-    strings
-    trivial
-    ;
-
-  redistName = "cutensor";
-  pname = "libcutensor";
-
-  cutensorVersions = [
-    "1.3.3"
-    "1.4.0"
-    "1.5.0"
-    "1.6.2"
-    "1.7.0"
-  ];
-
-  # Manifests :: { redistrib, feature }
-
-  # Each release of cutensor gets mapped to an evaluated module for that release.
-  # From there, we can get the min/max CUDA versions supported by that release.
-  # listOfManifests :: List Manifests
-  listOfManifests =
-    let
-      configEvaluator =
-        fullCutensorVersion:
-        modules.evalModules {
-          modules = [
-            ../modules
-            # We need to nest the manifests in a config.cutensor.manifests attribute so the
-            # module system can evaluate them.
-            {
-              cutensor.manifests = {
-                redistrib = trivial.importJSON (./manifests + "/redistrib_${fullCutensorVersion}.json");
-                feature = trivial.importJSON (./manifests + "/feature_${fullCutensorVersion}.json");
-              };
-            }
-          ];
-        };
-      # Un-nest the manifests attribute set.
-      releaseGrabber = evaluatedModules: evaluatedModules.config.cutensor.manifests;
-    in
-    lists.map
-      (trivial.flip trivial.pipe [
-        configEvaluator
-        releaseGrabber
-      ])
-      cutensorVersions;
-
-  # Our cudaVersion tells us which version of CUDA we're building against.
-  # The subdirectories in lib/ tell us which versions of CUDA are supported.
-  # Typically the names will look like this:
-  #
-  # - 10.2
-  # - 11
-  # - 11.0
-  # - 12
-
-  # libPath :: String
-  libPath =
-    let
-      cudaMajorMinor = versions.majorMinor cudaVersion;
-      cudaMajor = versions.major cudaVersion;
-    in
-    if cudaMajorMinor == "10.2" then cudaMajorMinor else cudaMajor;
-
-  # A release is supported if it has a libPath that matches our CUDA version for our platform.
-  # LibPath are not constant across the same release -- one platform may support fewer
-  # CUDA versions than another.
-  redistArch = flags.getRedistArch hostPlatform.system;
-  # platformIsSupported :: Manifests -> Boolean
-  platformIsSupported =
-    {feature, ...}:
-    (attrsets.attrByPath
-      [
-        pname
-        redistArch
-      ]
-      null
-      feature
-    ) != null;
-
-  # TODO(@connorbaker): With an auxilliary file keeping track of the CUDA versions each release supports,
-  # we could filter out releases that don't support our CUDA version.
-  # However, we don't have that currently, so we make a best-effort to try to build TensorRT with whatever
-  # libPath corresponds to our CUDA version.
-  # supportedManifests :: List Manifests
-  supportedManifests = builtins.filter platformIsSupported listOfManifests;
-
-  # Compute versioned attribute name to be used in this package set
-  # Patch version changes should not break the build, so we only use major and minor
-  # computeName :: RedistribRelease -> String
-  computeName = {version, ...}: mkVersionedPackageName redistName version;
-in
-final: _:
-let
-  # buildCutensorPackage :: Manifests -> AttrSet Derivation
-  buildCutensorPackage =
-    {redistrib, feature}:
-    let
-      drv = final.callPackage ../generic-builders/manifest.nix {
-        inherit pname redistName libPath;
-        redistribRelease = redistrib.${pname};
-        featureRelease = feature.${pname};
-      };
-      fixedDrv = drv.overrideAttrs (
-        prevAttrs: {
-          buildInputs =
-            prevAttrs.buildInputs
-            ++ lists.optionals (strings.versionOlder cudaVersion "11.4") [final.cudatoolkit]
-            ++ lists.optionals (strings.versionAtLeast cudaVersion "11.4") (
-              [final.libcublas.lib]
-              # For some reason, the 1.4.x release of cuTENSOR requires the cudart library.
-              ++ lists.optionals (strings.hasPrefix "1.4" redistrib.${pname}.version) [final.cuda_cudart.lib]
-            );
-          meta = prevAttrs.meta // {
-            description = "cuTENSOR: A High-Performance CUDA Library For Tensor Primitives";
-            homepage = "https://developer.nvidia.com/cutensor";
-            maintainers = prevAttrs.meta.maintainers ++ [lib.maintainers.obsidian-systems-maintenance];
-            license = lib.licenses.unfreeRedistributable // {
-              shortName = "cuTENSOR EULA";
-              name = "cuTENSOR SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
-              url = "https://docs.nvidia.com/cuda/cutensor/license.html";
-            };
-          };
-        }
-      );
-    in
-    attrsets.nameValuePair (computeName redistrib.${pname}) fixedDrv;
-
-  extension =
-    let
-      nameOfNewest = computeName (lists.last supportedManifests).redistrib.${pname};
-      drvs = builtins.listToAttrs (lists.map buildCutensorPackage supportedManifests);
-      containsDefault = attrsets.optionalAttrs (drvs != {}) {cutensor = drvs.${nameOfNewest};};
-    in
-    drvs // containsDefault;
-in
-extension
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.3.3.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.3.3.json
deleted file mode 100644
index 99679aecbc44..000000000000
--- a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.3.3.json
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  "libcutensor": {
-    "linux-ppc64le": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  }
-}
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.4.0.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.4.0.json
deleted file mode 100644
index 99679aecbc44..000000000000
--- a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.4.0.json
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  "libcutensor": {
-    "linux-ppc64le": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  }
-}
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.5.0.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.5.0.json
deleted file mode 100644
index 99679aecbc44..000000000000
--- a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.5.0.json
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  "libcutensor": {
-    "linux-ppc64le": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  }
-}
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.6.2.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.6.2.json
deleted file mode 100644
index 99679aecbc44..000000000000
--- a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.6.2.json
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  "libcutensor": {
-    "linux-ppc64le": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  }
-}
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.7.0.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.7.0.json
deleted file mode 100644
index 99679aecbc44..000000000000
--- a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.7.0.json
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  "libcutensor": {
-    "linux-ppc64le": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  }
-}
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.3.3.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.3.3.json
deleted file mode 100644
index ca12b8c92e98..000000000000
--- a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.3.3.json
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-    "release_date": "2021-09-22",
-    "libcutensor": {
-        "name": "NVIDIA cuTENSOR",
-        "license": "cuTensor",
-        "version": "1.3.3.2",
-        "linux-x86_64": {
-            "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-1.3.3.2-archive.tar.xz",
-            "sha256": "2e9517f31305872a7e496b6aa8ea329acda6b947b0c1eb1250790eaa2d4e2ecc",
-            "md5": "977699555cfcc8d2ffeff018a0f975b0",
-            "size": "201849628"
-        },
-        "linux-ppc64le": {
-            "relative_path": "libcutensor/linux-ppc64le/libcutensor-linux-ppc64le-1.3.3.2-archive.tar.xz",
-            "sha256": "79f294c4a7933e5acee5f150145c526d6cd4df16eefb63f2d65df1dbc683cd68",
-            "md5": "1f632c9d33ffef9c819e10c95d69a134",
-            "size": "202541908"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-1.3.3.2-archive.tar.xz",
-            "sha256": "0b62d5305abfdfca4776290f16a1796c78c1fa83b203680c012f37d44706fcdb",
-            "md5": "e476675490aff0b154f2f38063f0c10b",
-            "size": "149059520"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-1.3.3.2-archive.zip",
-            "sha256": "3abeacbe7085af7026ca1399a77c681c219c10a1448a062964e97aaac2b05851",
-            "md5": "fe75f031c53260c00ad5f7c5d69d31e5",
-            "size": "374926147"
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.4.0.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.4.0.json
deleted file mode 100644
index 45008c2d0af9..000000000000
--- a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.4.0.json
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-    "release_date": "2021-11-19",
-    "libcutensor": {
-        "name": "NVIDIA cuTENSOR",
-        "license": "cuTensor",
-        "version": "1.4.0.6",
-        "linux-x86_64": {
-            "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-1.4.0.6-archive.tar.xz",
-            "sha256": "467ba189195fcc4b868334fc16a0ae1e51574139605975cc8004cedebf595964",
-            "md5": "5d4009390be0226fc3ee75d225053123",
-            "size": "218277136"
-        },
-        "linux-ppc64le": {
-            "relative_path": "libcutensor/linux-ppc64le/libcutensor-linux-ppc64le-1.4.0.6-archive.tar.xz",
-            "sha256": "5da44ff2562ab7b9286122653e54f28d2222c8aab4bb02e9bdd4cf7e4b7809be",
-            "md5": "6058c728485072c980f652c2de38b016",
-            "size": "218951992"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-1.4.0.6-archive.tar.xz",
-            "sha256": "6b06d63a5bc49c1660be8c307795f8a901c93dcde7b064455a6c81333c7327f4",
-            "md5": "a6f3fd515c052df43fbee9508ea87e1e",
-            "size": "163596044"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-1.4.0.6-archive.zip",
-            "sha256": "4f01a8aac2c25177e928c63381a80e3342f214ec86ad66965dcbfe81fc5c901d",
-            "md5": "d21e0d5f2bd8c29251ffacaa85f0d733",
-            "size": "431385567"
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.5.0.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.5.0.json
deleted file mode 100644
index fe1852f261f2..000000000000
--- a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.5.0.json
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-    "release_date": "2022-03-08",
-    "libcutensor": {
-        "name": "NVIDIA cuTENSOR",
-        "license": "cuTensor",
-        "version": "1.5.0.3",
-        "linux-x86_64": {
-            "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-1.5.0.3-archive.tar.xz",
-            "sha256": "4fdebe94f0ba3933a422cff3dd05a0ef7a18552ca274dd12564056993f55471d",
-            "md5": "7e1b1a613b819d6cf6ee7fbc70f16105",
-            "size": "208925360"
-        },
-        "linux-ppc64le": {
-            "relative_path": "libcutensor/linux-ppc64le/libcutensor-linux-ppc64le-1.5.0.3-archive.tar.xz",
-            "sha256": "ad736acc94e88673b04a3156d7d3a408937cac32d083acdfbd8435582cbe15db",
-            "md5": "bcdafb6d493aceebfb9a420880f1486c",
-            "size": "208384668"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-1.5.0.3-archive.tar.xz",
-            "sha256": "5b9ac479b1dadaf40464ff3076e45f2ec92581c07df1258a155b5bcd142f6090",
-            "md5": "62149d726480d12c9a953d27edc208dc",
-            "size": "156512748"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-1.5.0.3-archive.zip",
-            "sha256": "de76f7d92600dda87a14ac756e9d0b5733cbceb88bcd20b3935a82c99342e6cd",
-            "md5": "66feef08de8c7fccf7269383e663fd06",
-            "size": "421810766"
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.6.2.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.6.2.json
deleted file mode 100644
index 95b3706fc56f..000000000000
--- a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.6.2.json
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-    "release_date": "2022-12-12",
-    "libcutensor": {
-        "name": "NVIDIA cuTENSOR",
-        "license": "cuTensor",
-        "version": "1.6.2.3",
-        "linux-x86_64": {
-            "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-1.6.2.3-archive.tar.xz",
-            "sha256": "0f2745681b1d0556f9f46ff6af4937662793498d7367b5f8f6b8625ac051629e",
-            "md5": "b84a2f6712e39314f6c54b429152339f",
-            "size": "538838404"
-        },
-        "linux-ppc64le": {
-            "relative_path": "libcutensor/linux-ppc64le/libcutensor-linux-ppc64le-1.6.2.3-archive.tar.xz",
-            "sha256": "558329fa05409f914ebbe218a1cf7c9ccffdb7aa2642b96db85fd78b5ad534d1",
-            "md5": "8d5d129aa7863312a95084ab5a27b7e7",
-            "size": "535585612"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-1.6.2.3-archive.tar.xz",
-            "sha256": "7d4d9088c892bb692ffd70750b49625d1ccbb85390f6eb7c70d6cf582df6d935",
-            "md5": "f6e0cce3a3b38ced736e55a19da587a3",
-            "size": "450705724"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-1.6.2.3-archive.zip",
-            "sha256": "07cb312d7cafc7bb2f33d775e1ef5fffd1703d5c6656e785a7a8f0f01939907e",
-            "md5": "5ae1c56bf4d457933dc1acb58a4ac995",
-            "size": "1063805254"
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.7.0.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.7.0.json
deleted file mode 100644
index f09abaa62940..000000000000
--- a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.7.0.json
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-    "release_date": "2023-03-16",
-    "libcutensor": {
-        "name": "NVIDIA cuTENSOR",
-        "license": "cuTensor",
-        "version": "1.7.0.1",
-        "linux-x86_64": {
-            "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-1.7.0.1-archive.tar.xz",
-            "sha256": "dd3557891371a19e73e7c955efe5383b0bee954aba6a30e4892b0e7acb9deb26",
-            "md5": "7c7e655e2ef1c57ede351f5f5c7c59be",
-            "size": "542970468"
-        },
-        "linux-ppc64le": {
-            "relative_path": "libcutensor/linux-ppc64le/libcutensor-linux-ppc64le-1.7.0.1-archive.tar.xz",
-            "sha256": "af4ad5e29dcb636f1bf941ed1fd7fc8053eeec4813fbc0b41581e114438e84c8",
-            "md5": "30739decf9f5267f2a5f28c7c1a1dc3d",
-            "size": "538487672"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-1.7.0.1-archive.tar.xz",
-            "sha256": "c31f8e4386539434a5d1643ebfed74572011783b4e21b62be52003e3a9de3720",
-            "md5": "3185c17e8f32c9c54f591006b917365e",
-            "size": "454324456"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-1.7.0.1-archive.zip",
-            "sha256": "cdbb53bcc1c7b20ee0aa2dee781644a324d2d5e8065944039024fe22d6b822ab",
-            "md5": "7d20a5823e94074e273525b0713f812b",
-            "size": "1070143817"
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/flags.nix b/pkgs/development/cuda-modules/flags.nix
index 139952bc9dfd..3e90c8ac2b86 100644
--- a/pkgs/development/cuda-modules/flags.nix
+++ b/pkgs/development/cuda-modules/flags.nix
@@ -1,15 +1,9 @@
-# Type aliases
-# Gpu :: AttrSet
-#   - See the documentation in ./gpus.nix.
 {
-  config,
-  cudaCapabilities ? (config.cudaCapabilities or []),
-  cudaForwardCompat ? (config.cudaForwardCompat or true),
+  pkgs,
   lib,
+  config,
   cudaVersion,
   hostPlatform,
-  # gpus :: List Gpu
-  gpus,
 }:
 let
   inherit (lib)
@@ -20,23 +14,6 @@ let
     trivial
     ;
 
-  # Flags are determined based on your CUDA toolkit by default.  You may benefit
-  # from improved performance, reduced file size, or greater hardware support by
-  # passing a configuration based on your specific GPU environment.
-  #
-  # cudaCapabilities :: List Capability
-  # List of hardware generations to build.
-  # E.g. [ "8.0" ]
-  # Currently, the last item is considered the optional forward-compatibility arch,
-  # but this may change in the future.
-  #
-  # cudaForwardCompat :: Bool
-  # Whether to include the forward compatibility gencode (+PTX)
-  # to support future GPU generations.
-  # E.g. true
-  #
-  # Please see the accompanying documentation or https://github.com/NixOS/nixpkgs/pull/205351
-
   # isSupported :: Gpu -> Bool
   isSupported =
     gpu:
@@ -61,7 +38,7 @@ let
 
   # supportedGpus :: List Gpu
   # GPUs which are supported by the provided CUDA version.
-  supportedGpus = builtins.filter isSupported gpus;
+  supportedGpus = builtins.filter isSupported config.gpus;
 
   # defaultGpus :: List Gpu
   # GPUs which are supported by the provided CUDA version and we want to build for by default.
@@ -105,7 +82,7 @@ let
   # they must be in the user-specified cudaCapabilities.
   # NOTE: We don't need to worry about mixes of Jetson and non-Jetson devices here -- there's
   # sanity-checking for all that in below.
-  jetsonTargets = lists.intersectLists jetsonComputeCapabilities cudaCapabilities;
+  jetsonTargets = lists.intersectLists jetsonComputeCapabilities config.cudaCapabilities;
 
   # dropDot :: String -> String
   dropDot = ver: builtins.replaceStrings ["."] [""] ver;
@@ -236,7 +213,7 @@ let
             Exactly one of the following must be true:
             - All CUDA capabilities belong to Jetson devices and hostPlatform is aarch64.
             - No CUDA capabilities belong to Jetson devices.
-            See ${./gpus.nix} for a list of architectures supported by this version of Nixpkgs.
+            See cudaPackages.config.gpus for a list of architectures supported by this version of Nixpkgs.
           ''
           jetsonBuildSufficientCondition
         && jetsonBuildNecessaryCondition;
@@ -385,6 +362,6 @@ asserts.assertMsg
     ;
 }
 // formatCapabilities {
-  cudaCapabilities = if cudaCapabilities == [] then defaultCapabilities else cudaCapabilities;
-  enableForwardCompat = cudaForwardCompat;
+  cudaCapabilities = if config.cudaCapabilities == [] then defaultCapabilities else config.cudaCapabilities;
+  enableForwardCompat = config.cudaForwardCompat;
 }
diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
index c33da7032936..d931a3cfaa3a 100644
--- a/pkgs/development/cuda-modules/generic-builders/multiplex.nix
+++ b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
@@ -9,35 +9,7 @@
   mkVersionedPackageName,
   # pname :: String
   pname,
-  evaluatedModules,
-  # shims :: Path
-  # A path to a module which provides a `shims` attribute
-  # The redistribRelease is only used in ./manifest.nix for the package version
-  # and the package description (which NVIDIA's manifest calls the "name").
-  # It's also used for fetching the source, but we override that since we can't
-  # re-use that portion of the functionality (different URLs, etc.).
-  # The featureRelease is used to populate meta.platforms (by way of looking at the attribute names)
-  # and to determine the outputs of the package.
-  # shimFn :: {package, redistArch} -> AttrSet
-  shimsFn ? ({package, redistArch}: throw "shimsFn must be provided"),
-  # fixupFn :: Path
-  # A path (or nix expression) to be evaluated with callPackage and then
-  # provided to the package's overrideAttrs function.
-  # It must accept at least the following arguments:
-  # - final
-  # - cudaVersion
-  # - mkVersionedPackageName
-  # - package
-  fixupFn ? (
-    {
-      final,
-      cudaVersion,
-      mkVersionedPackageName,
-      package,
-      ...
-    }:
-    throw "fixupFn must be provided"
-  ),
+  config,
 }:
 let
   inherit (lib)
@@ -46,15 +18,12 @@ let
     modules
     strings
     ;
+  cfg = config.${pname};
 
   # NOTE: Important types:
   # - Releases: ../modules/${pname}/releases/releases.nix
   # - Package: ../modules/${pname}/releases/package.nix
 
-  # All releases across all platforms
-  # See ../modules/${pname}/releases/releases.nix
-  allReleases = evaluatedModules.config.${pname}.releases;
-
   # Compute versioned attribute name to be used in this package set
   # Patch version changes should not break the build, so we only use major and minor
   # computeName :: Package -> String
@@ -73,7 +42,7 @@ let
   # All the supported packages we can build for our platform.
   # supportedPackages :: List (AttrSet Packages)
   supportedPackages =
-    if redistArch == null then [ ] else builtins.filter isSupported (allReleases.${redistArch} or [ ]);
+    if redistArch == null then [ ] else builtins.filter isSupported (cfg.releases.${redistArch} or [ ]);
 
   # newestToOldestSupportedPackage :: List (AttrSet Packages)
   newestToOldestSupportedPackage = lists.reverseList supportedPackages;
@@ -83,14 +52,14 @@ let
   # A function which takes the `final` overlay and the `package` being built and returns
   # a function to be consumed via `overrideAttrs`.
   overrideAttrsFixupFn =
-    package: callPackage fixupFn { inherit cudaVersion mkVersionedPackageName package; };
+    package: callPackage cfg.fixupFnPath { inherit cudaVersion mkVersionedPackageName package; };
 
   # Builds our package into derivation and wraps it in a nameValuePair, where the name is the versioned name
   # of the package.
   buildPackage =
     package:
     let
-      manifests = callPackage shimsFn { inherit package redistArch; };
+      manifests = callPackage cfg.shimsFnPath { inherit package redistArch; };
       name = computeName package;
       drv = callPackage ./manifest.nix {
         inherit pname manifests;
diff --git a/pkgs/development/cuda-modules/gpus.nix b/pkgs/development/cuda-modules/gpus.nix
deleted file mode 100644
index cf6e0a1eaf36..000000000000
--- a/pkgs/development/cuda-modules/gpus.nix
+++ /dev/null
@@ -1,204 +0,0 @@
-# Type aliases
-#
-# Gpu = {
-#   archName: String
-#     - The name of the microarchitecture.
-#   computeCapability: String
-#     - The compute capability of the GPU.
-#   isJetson: Boolean
-#     - Whether a GPU is part of NVIDIA's line of Jetson embedded computers. This field is
-#       notable because it tells us what architecture to build for (as Jetson devices are
-#       aarch64).
-#       More on Jetson devices here:
-#       https://www.nvidia.com/en-us/autonomous-machines/embedded-systems/
-#       NOTE: These architectures are only built upon request.
-#   minCudaVersion: String
-#     - The minimum (inclusive) CUDA version that supports this GPU.
-#   dontDefaultAfter: null | String
-#     - The CUDA version after which to exclude this GPU from the list of default capabilities
-#       we build. null means we always include this GPU in the default capabilities if it is
-#       supported.
-#   maxCudaVersion: null | String
-#     - The maximum (exclusive) CUDA version that supports this GPU. null means there is no
-#       maximum.
-# }
-#
-# Many thanks to Arnon Shimoni for maintaining a list of these architectures and capabilities.
-# Without your work, this would have been much more difficult.
-# https://arnon.dk/matching-sm-architectures-arch-and-gencode-for-various-nvidia-cards/
-[
-  {
-    # GeForce 700, GT-730
-    archName = "Kepler";
-    computeCapability = "3.0";
-    isJetson = false;
-    minCudaVersion = "10.0";
-    dontDefaultAfter = "10.2";
-    maxCudaVersion = "10.2";
-  }
-  {
-    archName = "Kepler";
-    computeCapability = "3.2";
-    isJetson = false;
-    minCudaVersion = "10.0";
-    dontDefaultAfter = "10.2";
-    maxCudaVersion = "10.2";
-  }
-  {
-    # Tesla K40
-    archName = "Kepler";
-    computeCapability = "3.5";
-    isJetson = false;
-    minCudaVersion = "10.0";
-    dontDefaultAfter = "11.0";
-    maxCudaVersion = "11.8";
-  }
-  {
-    # Tesla K80
-    archName = "Kepler";
-    computeCapability = "3.7";
-    isJetson = false;
-    minCudaVersion = "10.0";
-    dontDefaultAfter = "11.0";
-    maxCudaVersion = "11.8";
-  }
-  {
-    # Tesla/Quadro M series
-    archName = "Maxwell";
-    computeCapability = "5.0";
-    isJetson = false;
-    minCudaVersion = "10.0";
-    dontDefaultAfter = "11.0";
-    maxCudaVersion = null;
-  }
-  {
-    # Quadro M6000 , GeForce 900, GTX-970, GTX-980, GTX Titan X
-    archName = "Maxwell";
-    computeCapability = "5.2";
-    isJetson = false;
-    minCudaVersion = "10.0";
-    dontDefaultAfter = "11.0";
-    maxCudaVersion = null;
-  }
-  {
-    # Tegra (Jetson) TX1 / Tegra X1, Drive CX, Drive PX, Jetson Nano
-    archName = "Maxwell";
-    computeCapability = "5.3";
-    isJetson = true;
-    minCudaVersion = "10.0";
-    dontDefaultAfter = null;
-    maxCudaVersion = null;
-  }
-  {
-    # Quadro GP100, Tesla P100, DGX-1 (Generic Pascal)
-    archName = "Pascal";
-    computeCapability = "6.0";
-    isJetson = false;
-    minCudaVersion = "10.0";
-    dontDefaultAfter = null;
-    maxCudaVersion = null;
-  }
-  {
-    # GTX 1080, GTX 1070, GTX 1060, GTX 1050, GTX 1030 (GP108), GT 1010 (GP108) Titan Xp, Tesla
-    # P40, Tesla P4, Discrete GPU on the NVIDIA Drive PX2
-    archName = "Pascal";
-    computeCapability = "6.1";
-    isJetson = false;
-    minCudaVersion = "10.0";
-    dontDefaultAfter = null;
-    maxCudaVersion = null;
-  }
-  {
-    # Integrated GPU on the NVIDIA Drive PX2, Tegra (Jetson) TX2
-    archName = "Pascal";
-    computeCapability = "6.2";
-    isJetson = true;
-    minCudaVersion = "10.0";
-    dontDefaultAfter = null;
-    maxCudaVersion = null;
-  }
-  {
-    # DGX-1 with Volta, Tesla V100, GTX 1180 (GV104), Titan V, Quadro GV100
-    archName = "Volta";
-    computeCapability = "7.0";
-    isJetson = false;
-    minCudaVersion = "10.0";
-    dontDefaultAfter = null;
-    maxCudaVersion = null;
-  }
-  {
-    # Jetson AGX Xavier, Drive AGX Pegasus, Xavier NX
-    archName = "Volta";
-    computeCapability = "7.2";
-    isJetson = true;
-    minCudaVersion = "10.0";
-    dontDefaultAfter = null;
-    maxCudaVersion = null;
-  }
-  {
-    # GTX/RTX Turing – GTX 1660 Ti, RTX 2060, RTX 2070, RTX 2080, Titan RTX, Quadro RTX 4000,
-    # Quadro RTX 5000, Quadro RTX 6000, Quadro RTX 8000, Quadro T1000/T2000, Tesla T4
-    archName = "Turing";
-    computeCapability = "7.5";
-    isJetson = false;
-    minCudaVersion = "10.0";
-    dontDefaultAfter = null;
-    maxCudaVersion = null;
-  }
-  {
-    # NVIDIA A100 (the name “Tesla” has been dropped – GA100), NVIDIA DGX-A100
-    archName = "Ampere";
-    computeCapability = "8.0";
-    isJetson = false;
-    minCudaVersion = "11.2";
-    dontDefaultAfter = null;
-    maxCudaVersion = null;
-  }
-  {
-    # Tesla GA10x cards, RTX Ampere – RTX 3080, GA102 – RTX 3090, RTX A2000, A3000, RTX A4000,
-    # A5000, A6000, NVIDIA A40, GA106 – RTX 3060, GA104 – RTX 3070, GA107 – RTX 3050, RTX A10, RTX
-    # A16, RTX A40, A2 Tensor Core GPU
-    archName = "Ampere";
-    computeCapability = "8.6";
-    isJetson = false;
-    minCudaVersion = "11.2";
-    dontDefaultAfter = null;
-    maxCudaVersion = null;
-  }
-  {
-    # Jetson AGX Orin and Drive AGX Orin only
-    archName = "Ampere";
-    computeCapability = "8.7";
-    isJetson = true;
-    minCudaVersion = "11.5";
-    dontDefaultAfter = null;
-    maxCudaVersion = null;
-  }
-  {
-    # NVIDIA GeForce RTX 4090, RTX 4080, RTX 6000, Tesla L40
-    archName = "Ada";
-    computeCapability = "8.9";
-    isJetson = false;
-    minCudaVersion = "11.8";
-    dontDefaultAfter = null;
-    maxCudaVersion = null;
-  }
-  {
-    # NVIDIA H100 (GH100)
-    archName = "Hopper";
-    computeCapability = "9.0";
-    isJetson = false;
-    minCudaVersion = "11.8";
-    dontDefaultAfter = null;
-    maxCudaVersion = null;
-  }
-  {
-    # NVIDIA H100 (GH100) (Thor)
-    archName = "Hopper";
-    computeCapability = "9.0a";
-    isJetson = false;
-    minCudaVersion = "12.0";
-    dontDefaultAfter = null;
-    maxCudaVersion = null;
-  }
-]
diff --git a/pkgs/development/cuda-modules/modules/cuda/default.nix b/pkgs/development/cuda-modules/modules/cuda/default.nix
index 6fd52c8f2352..fdaee6ffa3e9 100644
--- a/pkgs/development/cuda-modules/modules/cuda/default.nix
+++ b/pkgs/development/cuda-modules/modules/cuda/default.nix
@@ -1,48 +1,72 @@
-{
-  config,
-  lib,
-  options,
-  ...
-}:
+{ config, lib, ... }:
 let
-  inherit (lib) filesystem trivial versions;
-
-  # Read all the files in the manifests directory
-  # manifestFiles :: [ Path ]
-  cudaVersionMajor = versions.major config.cudaVersion;
-  cudaVersionMinor = versions.minor config.cudaVersion;
-  filenameRegexFn = builtins.match ".+(feature|redistrib)_${cudaVersionMajor}\\.${cudaVersionMinor}\\.[[:digit:]]+\\.json$";
-  manifests =
-    builtins.foldl'
-      (
-        manifestAttrs: filename:
-        let
-          matches = filenameRegexFn (builtins.toString filename);
-        in
-        if matches == null then
-          # No matches!
-          manifestAttrs
-        else
-          let
-            fileKind =
-              trivial.throwIfNot (builtins.length matches == 1)
-                "Unexpected error while processing manifest files: multiple regex matches in filename ${builtins.toString filename}"
-                (builtins.head matches);
-            newAttr =
-              trivial.throwIf (builtins.hasAttr fileKind manifestAttrs)
-                "Unexpected error while processing manifest files: duplicate file kind ${builtins.toString fileKind}"
-                { "${fileKind}" = trivial.importJSON filename; };
-          in
-          manifestAttrs // newAttr
-      )
-      { }
-      (filesystem.listFilesRecursive ./manifests);
+  inherit (lib)
+    filesystem
+    options
+    types
+    ;
+  cfg = config.generic.manifests;
 in
 {
-  options.cuda.manifests = options.generic.manifests;
-  config.cuda.manifests =
-    # It's okay if neither feature nor redistrib manifests are found, but if one is found, the other must be found as well
-    trivial.throwIf (builtins.hasAttr "feature" manifests != builtins.hasAttr "redistrib" manifests)
-      "Both feature and redistrib manifests must be present, or neither"
-      manifests;
+  options.cuda = {
+    # TODO(@connorbaker): Figure out how to move these general options into `generic.manifests.options`
+    # and re-use them here, ideally overriding only the default values to get the effects we want.
+    manifestPathParser = options.mkOption {
+      description = "Function to parse a manifest path into a manifest";
+      default = cfg.utils.manifestPathToManifestMeta;
+      type = types.functionTo cfg.types.manifestMeta;
+    };
+    manifestPaths = options.mkOption {
+      description = "List of paths to CUDA redistributable manifests";
+      default = filesystem.listFilesRecursive ./manifests;
+      type = types.listOf types.path;
+    };
+    manifestMetas = options.mkOption {
+      description = "List of meta information about CUDA redistributable manifests";
+      default = builtins.map cfg.utils.manifestPathToManifestMeta config.cuda.manifestPaths;
+      type = types.listOf cfg.types.manifestMeta;
+    };
+    manifestMetasToManifests = options.mkOption {
+      description = "Function to convert a list of manifest metas to a list of manifests";
+      default = cfg.utils.manifestMetasToManifests;
+      type = types.functionTo cfg.types.manifests;
+    };
+    manifests = options.mkOption {
+      description = "Mapping of manifest version (major and minor) to feature and redistributable manifests";
+      default = cfg.utils.manifestMetasToManifests config.cuda.manifestMetas;
+      type = cfg.types.manifests;
+    };
+    fixupFns = options.mkOption {
+      description = ''
+        Functions to pass to a derivation's overrideAttrs function to perform fixup after being callPackage'd
+      '';
+      default = { };
+      type = types.submodule {
+        options = {
+          generalFixupFn = options.mkOption {
+            description = ''
+              A general fixup applied to all redistributables's. Note that it requires `callPackage` to provide a
+              `manifests` argument.
+              NOTE: The value must be inspectable by `callPackage`. It seems that when functions are exposed via module
+              configurations, they do not preserve functionArgs, and so callPackage will fail because it cannot supply
+              arguments by default.
+            '';
+            default = ./fixup.nix;
+            type = types.path;
+          };
+          indexedFixupFn = options.mkOption {
+            description = ''
+              Attribute set of functions where each key is the `pname` of a redistributable and each value is a
+              function to fixup the derivation's attributes after being callPackage'd
+              NOTE: The value must be inspectable by `callPackage`. It seems that when functions are exposed via module
+              configurations, they do not preserve functionArgs, and so callPackage will fail because it cannot supply
+              arguments by default.
+            '';
+            default = ./fixups.nix;
+            type = types.path;
+          };
+        };
+      };
+    };
+  };
 }
diff --git a/pkgs/development/cuda-modules/modules/cuda/fixup.nix b/pkgs/development/cuda-modules/modules/cuda/fixup.nix
new file mode 100644
index 000000000000..004433b89cfc
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/cuda/fixup.nix
@@ -0,0 +1,18 @@
+# A function which when callPackage'd returns a function to be given to overrideAttrs.
+{ lib, manifests, ... }:
+prevAttrs:
+prevAttrs
+// {
+  # Add the package-specific license.
+  meta = prevAttrs.meta // {
+    license = lib.licenses.nvidiaCudaRedist // {
+      url =
+        let
+          default = "${prevAttrs.pname}/LICENSE.txt";
+          nullableDesired = manifests.redistrib.${prevAttrs.pname}.license_path;
+        in
+        "https://developer.download.nvidia.com/compute/cuda/redist/"
+        + (if nullableDesired != null then nullableDesired else default);
+    };
+  };
+}
diff --git a/pkgs/development/cuda-modules/modules/cuda/fixups.nix b/pkgs/development/cuda-modules/modules/cuda/fixups.nix
new file mode 100644
index 000000000000..0990be103aac
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/cuda/fixups.nix
@@ -0,0 +1,174 @@
+# Attribute set where each package name maps to a function which, when `callPackage` is called on it,
+# returns a function to be provided to `overrideAttrs` to override the attributes of that package.
+# NOTE: Unless a package is always available, do not take it by name in the callPackage arguments;
+# instead, take cudaPackages and use the package you need within a guard (e.g., cudaVersionAtLeast).
+{
+  libcufile =
+    {
+      cudaVersionOlder,
+      lib,
+      libcublas,
+      numactl,
+      rdma-core,
+    }:
+    prevAttrs:
+    (prevAttrs: {
+      buildInputs = prevAttrs.buildInputs ++ [
+        libcublas.lib
+        numactl
+        rdma-core
+      ];
+      # Before 11.7 libcufile depends on itself for some reason.
+      env.autoPatchelfIgnoreMissingDeps =
+        prevAttrs.env.autoPatchelfIgnoreMissingDeps
+        + lib.optionalString (cudaVersionOlder "11.7") " libcufile.so.0";
+    });
+
+  libcusolver =
+    {
+      cudaPackages,
+      cudaVersionAtLeast,
+      lib,
+      libcublas,
+    }:
+    prevAttrs: {
+      buildInputs =
+        prevAttrs.buildInputs
+        # Always depends on this
+        ++ [ libcublas.lib ]
+        # Dependency from 12.0 and on
+        ++ lib.optionals (cudaVersionAtLeast "12.0") [ cudaPackages.libnvjitlink.lib ]
+        # Dependency from 12.1 and on
+        ++ lib.optionals (cudaVersionAtLeast "12.1") [ cudaPackages.libcusparse.lib ];
+    };
+
+  libcusparse =
+    {
+      cudaPackages,
+      cudaVersionAtLeast,
+      lib,
+    }:
+    prevAttrs: {
+      buildInputs =
+        prevAttrs.buildInputs
+        ++ lib.optionals (cudaVersionAtLeast "12.0") [ cudaPackages.libnvjitlink.lib ];
+    };
+
+  cuda_compat =
+    { flags }:
+    prevAttrs: {
+      env.autoPatchelfIgnoreMissingDeps =
+        prevAttrs.env.autoPatchelfIgnoreMissingDeps + " libnvrm_gpu.so libnvrm_mem.so libnvdla_runtime.so";
+      # `cuda_compat` only works on aarch64-linux, and only when building for Jetson devices.
+      brokenConditions = prevAttrs.brokenConditions // {
+        "Trying to use cuda_compat on aarch64-linux targeting non-Jetson devices" = !flags.isJetsonBuild;
+      };
+    };
+
+  cuda_gdb =
+    {
+      cudaVersionAtLeast,
+      gmp,
+      lib,
+    }:
+    prevAttrs: {
+      buildInputs =
+        prevAttrs.buildInputs
+        # x86_64 only needs gmp from 12.0 and on
+        ++ lib.optionals (cudaVersionAtLeast "12.0") [ gmp ];
+    };
+
+  cuda_nvcc =
+    { setupCudaHook }:
+    prevAttrs: {
+      propagatedBuildInputs = [ setupCudaHook ];
+
+      meta = (prevAttrs.meta or { }) // {
+        mainProgram = "nvcc";
+      };
+    };
+
+  cuda_nvprof =
+    { cuda_cupti }: prevAttrs: { buildInputs = prevAttrs.buildInputs ++ [ cuda_cupti.lib ]; };
+
+  cuda_demo_suite =
+    {
+      freeglut,
+      libcufft,
+      libcurand,
+      libGLU,
+      libglvnd,
+      mesa,
+    }:
+    prevAttrs: {
+      buildInputs = prevAttrs.buildInputs ++ [
+        freeglut
+        libcufft.lib
+        libcurand.lib
+        libGLU
+        libglvnd
+        mesa
+      ];
+    };
+
+  nsight_compute =
+    {
+      lib,
+      qt5,
+      qt6,
+    }:
+    prevAttrs: {
+      nativeBuildInputs =
+        prevAttrs.nativeBuildInputs
+        ++ lib.optionals (lib.versionOlder prevAttrs.version "2022.2.0") [ qt5.wrapQtAppsHook ]
+        ++ lib.optionals (lib.versionAtLeast prevAttrs.version "2022.2.0") [ qt6.wrapQtAppsHook ];
+      buildInputs =
+        prevAttrs.buildInputs
+        ++ lib.optionals (lib.versionOlder prevAttrs.version "2022.2.0") [ qt5.qtwebview ]
+        ++ lib.optionals (lib.versionAtLeast prevAttrs.version "2022.2.0") [ qt6.qtwebview ];
+    };
+
+  nsight_systems =
+    {
+      alsa-lib,
+      e2fsprogs,
+      lib,
+      nss,
+      numactl,
+      pulseaudio,
+      qt5,
+      qt6,
+      wayland,
+      xorg,
+    }:
+    prevAttrs: {
+      nativeBuildInputs =
+        prevAttrs.nativeBuildInputs
+        ++ lib.optionals (lib.versionOlder prevAttrs.version "2022.2.0") [ qt5.wrapQtAppsHook ]
+        ++ lib.optionals (lib.versionAtLeast prevAttrs.version "2022.2.0") [ qt6.wrapQtAppsHook ];
+      buildInputs =
+        prevAttrs.buildInputs
+        ++ [
+          alsa-lib
+          e2fsprogs
+          nss
+          numactl
+          pulseaudio
+          wayland
+          xorg.libXcursor
+          xorg.libXdamage
+          xorg.libXrandr
+          xorg.libXtst
+        ]
+        ++ lib.optionals (lib.versionOlder prevAttrs.version "2022.2.0") [ qt5.qtwebview ]
+        ++ lib.optionals (lib.versionAtLeast prevAttrs.version "2022.2.0") [ qt6.qtwebview ];
+    };
+
+  nvidia_driver =
+    { }:
+    {
+      # No need to support this package as we have drivers already
+      # in linuxPackages.
+      meta.broken = true;
+    };
+}
diff --git a/pkgs/development/cuda-modules/modules/cudnn/default.nix b/pkgs/development/cuda-modules/modules/cudnn/default.nix
index e04fda735b9b..8c5c56c80208 100644
--- a/pkgs/development/cuda-modules/modules/cudnn/default.nix
+++ b/pkgs/development/cuda-modules/modules/cudnn/default.nix
@@ -1,7 +1,24 @@
-{options, ...}:
+{lib, options, ...}:
+let
+  inherit (lib) types;
+  inherit (lib.options) mkOption;
+in 
 {
-  options.cudnn.releases = options.generic.releases;
+  options.cudnn = {
+    inherit (options.generic) releases;
+    shimsFnPath = mkOption {
+      description = "The path to a function to transform releases into manifest files";
+      default = ./shims.nix;
+      type = types.path;
+    };
+    fixupFnPath = mkOption {
+      description = "The path to a function to transform releases into manifest files";
+      default = ./fixup.nix;
+      type = types.path;
+    };
+  };
   config.cudnn.releases = builtins.import ./releases.nix;
+
   # TODO(@connorbaker): Figure out how to add additional options to the
   # to the generic release.
   # {
diff --git a/pkgs/development/cuda-modules/modules/cudnn/fixup.nix b/pkgs/development/cuda-modules/modules/cudnn/fixup.nix
new file mode 100644
index 000000000000..6059863960f0
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/cudnn/fixup.nix
@@ -0,0 +1,69 @@
+{
+  cudaVersion,
+  fetchurl,
+  cudaPackages,
+  lib,
+  package,
+  patchelf,
+  zlib,
+  ...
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
+  src = fetchurl {inherit (package) url hash;};
+
+  # Useful for inspecting why something went wrong.
+  brokenConditions =
+    let
+      cudaTooOld = strings.versionOlder cudaVersion package.minCudaVersion;
+      cudaTooNew =
+        (package.maxCudaVersion != null) && strings.versionOlder package.maxCudaVersion cudaVersion;
+    in
+    prevAttrs.brokenConditions
+    // {
+      "CUDA version is too old" = cudaTooOld;
+      "CUDA version is too new" = cudaTooNew;
+    };
+
+  buildInputs =
+    prevAttrs.buildInputs
+    ++ [zlib]
+    ++ lists.optionals finalAttrs.passthru.useCudatoolkitRunfile [cudaPackages.cudatoolkit]
+    ++ lists.optionals (!finalAttrs.passthru.useCudatoolkitRunfile) [cudaPackages.libcublas.lib];
+
+  # Tell autoPatchelf about runtime dependencies.
+  # NOTE: Versions from CUDNN releases have four components.
+  postFixup = strings.optionalString (strings.versionAtLeast finalAttrs.version "8.0.5.0") ''
+    ${meta.getExe' patchelf "patchelf"} $lib/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
+    ${meta.getExe' patchelf "patchelf"} $lib/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
+  '';
+
+  passthru.useCudatoolkitRunfile = strings.versionOlder cudaVersion "11.3.999";
+
+  meta = prevAttrs.meta // {
+    homepage = "https://developer.nvidia.com/cudnn";
+    maintainers =
+      prevAttrs.meta.maintainers
+      ++ (
+        with maintainers; [
+          mdaiter
+          samuela
+          connorbaker
+        ]
+      );
+    license = {
+      shortName = "cuDNN EULA";
+      fullName = "NVIDIA cuDNN Software License Agreement (EULA)";
+      url = "https://docs.nvidia.com/deeplearning/sdk/cudnn-sla/index.html#supplement";
+      free = false;
+      redistributable = !finalAttrs.passthru.useCudatoolkitRunfile;
+    };
+  };
+}
diff --git a/pkgs/development/cuda-modules/modules/cudnn/shims.nix b/pkgs/development/cuda-modules/modules/cudnn/shims.nix
new file mode 100644
index 000000000000..8cfc6847665a
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/cudnn/shims.nix
@@ -0,0 +1,21 @@
+# Shims to mimic the shape of ../modules/generic/manifests/{feature,redistrib}/manifest.nix
+{
+  lib,
+  package,
+  # redistArch :: Optional String
+  # String is null if the given architecture is unsupported.
+  redistArch,
+}:
+{
+  feature.cudnn = lib.optionalAttrs (redistArch != null) {
+    ${redistArch}.outputs = {
+      lib = true;
+      static = true;
+      dev = true;
+    };
+  };
+  redistrib.cudnn = {
+    name = "NVIDIA CUDA Deep Neural Network library (cuDNN)";
+    inherit (package) version;
+  };
+}
diff --git a/pkgs/development/cuda-modules/modules/cutensor/default.nix b/pkgs/development/cuda-modules/modules/cutensor/default.nix
index 8ec2189fee4c..5b997472323b 100644
--- a/pkgs/development/cuda-modules/modules/cutensor/default.nix
+++ b/pkgs/development/cuda-modules/modules/cutensor/default.nix
@@ -1 +1,57 @@
-{options, ...}: {options.cutensor.manifests = options.generic.manifests;}
+{ config, lib, ... }:
+let
+  inherit (lib) filesystem options types;
+  cfg = config.generic.manifests;
+in
+{
+  options.cutensor = {
+    # TODO(@connorbaker): Figure out how to move these general options into `generic.manifests.options`
+    # and re-use them here, ideally overriding only the default values to get the effects we want.
+    manifestPathParser = options.mkOption {
+      description = "Function to parse a manifest path into a manifest";
+      default = cfg.utils.manifestPathToManifestMeta;
+      type = types.functionTo cfg.types.manifestMeta;
+    };
+    manifestPaths = options.mkOption {
+      description = "List of paths to CUDA redistributable manifests";
+      default = filesystem.listFilesRecursive ./manifests;
+      type = types.listOf types.path;
+    };
+    manifestMetas = options.mkOption {
+      description = "List of meta information about CUDA redistributable manifests";
+      default = builtins.map cfg.utils.manifestPathToManifestMeta config.cutensor.manifestPaths;
+      type = types.listOf cfg.types.manifestMeta;
+    };
+    manifestMetasToManifests = options.mkOption {
+      description = "Function to convert a list of manifest metas to a list of manifests";
+      default = cfg.utils.manifestMetasToManifests;
+      type = types.functionTo cfg.types.manifests;
+    };
+    manifests = options.mkOption {
+      description = "Mapping of manifest version (major and minor) to feature and redistributable manifests";
+      default = cfg.utils.manifestMetasToManifests config.cutensor.manifestMetas;
+      type = cfg.types.manifests;
+    };
+    fixupFns = options.mkOption {
+      description = ''
+        Functions to pass to a derivation's overrideAttrs function to perform fixup after being callPackage'd
+      '';
+      default = { };
+      type = types.submodule {
+        options = {
+          generalFixupFn = options.mkOption {
+            description = ''
+              A general fixup applied to all redistributables's.
+
+              NOTE: The value must be inspectable by `callPackage`. It seems that when functions are exposed via module
+              configurations, they do not preserve functionArgs, and so callPackage will fail because it cannot supply
+              arguments by default.
+            '';
+            default = ./fixup.nix;
+            type = types.path;
+          };
+        };
+      };
+    };
+  };
+}
diff --git a/pkgs/development/cuda-modules/modules/cutensor/fixup.nix b/pkgs/development/cuda-modules/modules/cutensor/fixup.nix
new file mode 100644
index 000000000000..ae57a016e520
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/cutensor/fixup.nix
@@ -0,0 +1,30 @@
+# A function which when callPackage'd returns a function to be given to overrideAttrs.
+{
+  cudaVersionOlder,
+  cudaVersionAtLeast,
+  cudaPackages,
+  lib,
+}:
+let
+  inherit (lib) lists strings;
+in
+prevAttrs: {
+  buildInputs =
+    prevAttrs.buildInputs
+    ++ lists.optionals (cudaVersionOlder "11.4") [ cudaPackages.cudatoolkit ]
+    ++ lists.optionals (cudaVersionAtLeast "11.4") (
+      [ cudaPackages.libcublas.lib ]
+      # For some reason, the 1.4.x release of cuTENSOR requires the cudart library.
+      ++ lists.optionals (strings.hasPrefix "1.4" prevAttrs.version) [ cudaPackages.cuda_cudart.lib ]
+    );
+  meta = prevAttrs.meta // {
+    description = "cuTENSOR: A High-Performance CUDA Library For Tensor Primitives";
+    homepage = "https://developer.nvidia.com/cutensor";
+    maintainers = prevAttrs.meta.maintainers ++ [ lib.maintainers.obsidian-systems-maintenance ];
+    license = lib.licenses.unfreeRedistributable // {
+      shortName = "cuTENSOR EULA";
+      name = "cuTENSOR SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
+      url = "https://docs.nvidia.com/cuda/cutensor/license.html";
+    };
+  };
+}
diff --git a/pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.3.3.json b/pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.3.3.json
new file mode 100644
index 000000000000..99679aecbc44
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.3.3.json
@@ -0,0 +1,44 @@
+{
+  "libcutensor": {
+    "linux-ppc64le": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  }
+}
diff --git a/pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.4.0.json b/pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.4.0.json
new file mode 100644
index 000000000000..99679aecbc44
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.4.0.json
@@ -0,0 +1,44 @@
+{
+  "libcutensor": {
+    "linux-ppc64le": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  }
+}
diff --git a/pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.5.0.json b/pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.5.0.json
new file mode 100644
index 000000000000..99679aecbc44
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.5.0.json
@@ -0,0 +1,44 @@
+{
+  "libcutensor": {
+    "linux-ppc64le": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  }
+}
diff --git a/pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.6.2.json b/pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.6.2.json
new file mode 100644
index 000000000000..99679aecbc44
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.6.2.json
@@ -0,0 +1,44 @@
+{
+  "libcutensor": {
+    "linux-ppc64le": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  }
+}
diff --git a/pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.7.0.json b/pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.7.0.json
new file mode 100644
index 000000000000..99679aecbc44
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/cutensor/manifests/feature_1.7.0.json
@@ -0,0 +1,44 @@
+{
+  "libcutensor": {
+    "linux-ppc64le": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  }
+}
diff --git a/pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.3.3.json b/pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.3.3.json
new file mode 100644
index 000000000000..ca12b8c92e98
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.3.3.json
@@ -0,0 +1,32 @@
+{
+    "release_date": "2021-09-22",
+    "libcutensor": {
+        "name": "NVIDIA cuTENSOR",
+        "license": "cuTensor",
+        "version": "1.3.3.2",
+        "linux-x86_64": {
+            "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-1.3.3.2-archive.tar.xz",
+            "sha256": "2e9517f31305872a7e496b6aa8ea329acda6b947b0c1eb1250790eaa2d4e2ecc",
+            "md5": "977699555cfcc8d2ffeff018a0f975b0",
+            "size": "201849628"
+        },
+        "linux-ppc64le": {
+            "relative_path": "libcutensor/linux-ppc64le/libcutensor-linux-ppc64le-1.3.3.2-archive.tar.xz",
+            "sha256": "79f294c4a7933e5acee5f150145c526d6cd4df16eefb63f2d65df1dbc683cd68",
+            "md5": "1f632c9d33ffef9c819e10c95d69a134",
+            "size": "202541908"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-1.3.3.2-archive.tar.xz",
+            "sha256": "0b62d5305abfdfca4776290f16a1796c78c1fa83b203680c012f37d44706fcdb",
+            "md5": "e476675490aff0b154f2f38063f0c10b",
+            "size": "149059520"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-1.3.3.2-archive.zip",
+            "sha256": "3abeacbe7085af7026ca1399a77c681c219c10a1448a062964e97aaac2b05851",
+            "md5": "fe75f031c53260c00ad5f7c5d69d31e5",
+            "size": "374926147"
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.4.0.json b/pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.4.0.json
new file mode 100644
index 000000000000..45008c2d0af9
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.4.0.json
@@ -0,0 +1,32 @@
+{
+    "release_date": "2021-11-19",
+    "libcutensor": {
+        "name": "NVIDIA cuTENSOR",
+        "license": "cuTensor",
+        "version": "1.4.0.6",
+        "linux-x86_64": {
+            "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-1.4.0.6-archive.tar.xz",
+            "sha256": "467ba189195fcc4b868334fc16a0ae1e51574139605975cc8004cedebf595964",
+            "md5": "5d4009390be0226fc3ee75d225053123",
+            "size": "218277136"
+        },
+        "linux-ppc64le": {
+            "relative_path": "libcutensor/linux-ppc64le/libcutensor-linux-ppc64le-1.4.0.6-archive.tar.xz",
+            "sha256": "5da44ff2562ab7b9286122653e54f28d2222c8aab4bb02e9bdd4cf7e4b7809be",
+            "md5": "6058c728485072c980f652c2de38b016",
+            "size": "218951992"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-1.4.0.6-archive.tar.xz",
+            "sha256": "6b06d63a5bc49c1660be8c307795f8a901c93dcde7b064455a6c81333c7327f4",
+            "md5": "a6f3fd515c052df43fbee9508ea87e1e",
+            "size": "163596044"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-1.4.0.6-archive.zip",
+            "sha256": "4f01a8aac2c25177e928c63381a80e3342f214ec86ad66965dcbfe81fc5c901d",
+            "md5": "d21e0d5f2bd8c29251ffacaa85f0d733",
+            "size": "431385567"
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.5.0.json b/pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.5.0.json
new file mode 100644
index 000000000000..fe1852f261f2
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.5.0.json
@@ -0,0 +1,32 @@
+{
+    "release_date": "2022-03-08",
+    "libcutensor": {
+        "name": "NVIDIA cuTENSOR",
+        "license": "cuTensor",
+        "version": "1.5.0.3",
+        "linux-x86_64": {
+            "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-1.5.0.3-archive.tar.xz",
+            "sha256": "4fdebe94f0ba3933a422cff3dd05a0ef7a18552ca274dd12564056993f55471d",
+            "md5": "7e1b1a613b819d6cf6ee7fbc70f16105",
+            "size": "208925360"
+        },
+        "linux-ppc64le": {
+            "relative_path": "libcutensor/linux-ppc64le/libcutensor-linux-ppc64le-1.5.0.3-archive.tar.xz",
+            "sha256": "ad736acc94e88673b04a3156d7d3a408937cac32d083acdfbd8435582cbe15db",
+            "md5": "bcdafb6d493aceebfb9a420880f1486c",
+            "size": "208384668"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-1.5.0.3-archive.tar.xz",
+            "sha256": "5b9ac479b1dadaf40464ff3076e45f2ec92581c07df1258a155b5bcd142f6090",
+            "md5": "62149d726480d12c9a953d27edc208dc",
+            "size": "156512748"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-1.5.0.3-archive.zip",
+            "sha256": "de76f7d92600dda87a14ac756e9d0b5733cbceb88bcd20b3935a82c99342e6cd",
+            "md5": "66feef08de8c7fccf7269383e663fd06",
+            "size": "421810766"
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.6.2.json b/pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.6.2.json
new file mode 100644
index 000000000000..95b3706fc56f
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.6.2.json
@@ -0,0 +1,32 @@
+{
+    "release_date": "2022-12-12",
+    "libcutensor": {
+        "name": "NVIDIA cuTENSOR",
+        "license": "cuTensor",
+        "version": "1.6.2.3",
+        "linux-x86_64": {
+            "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-1.6.2.3-archive.tar.xz",
+            "sha256": "0f2745681b1d0556f9f46ff6af4937662793498d7367b5f8f6b8625ac051629e",
+            "md5": "b84a2f6712e39314f6c54b429152339f",
+            "size": "538838404"
+        },
+        "linux-ppc64le": {
+            "relative_path": "libcutensor/linux-ppc64le/libcutensor-linux-ppc64le-1.6.2.3-archive.tar.xz",
+            "sha256": "558329fa05409f914ebbe218a1cf7c9ccffdb7aa2642b96db85fd78b5ad534d1",
+            "md5": "8d5d129aa7863312a95084ab5a27b7e7",
+            "size": "535585612"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-1.6.2.3-archive.tar.xz",
+            "sha256": "7d4d9088c892bb692ffd70750b49625d1ccbb85390f6eb7c70d6cf582df6d935",
+            "md5": "f6e0cce3a3b38ced736e55a19da587a3",
+            "size": "450705724"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-1.6.2.3-archive.zip",
+            "sha256": "07cb312d7cafc7bb2f33d775e1ef5fffd1703d5c6656e785a7a8f0f01939907e",
+            "md5": "5ae1c56bf4d457933dc1acb58a4ac995",
+            "size": "1063805254"
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.7.0.json b/pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.7.0.json
new file mode 100644
index 000000000000..f09abaa62940
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/cutensor/manifests/redistrib_1.7.0.json
@@ -0,0 +1,32 @@
+{
+    "release_date": "2023-03-16",
+    "libcutensor": {
+        "name": "NVIDIA cuTENSOR",
+        "license": "cuTensor",
+        "version": "1.7.0.1",
+        "linux-x86_64": {
+            "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-1.7.0.1-archive.tar.xz",
+            "sha256": "dd3557891371a19e73e7c955efe5383b0bee954aba6a30e4892b0e7acb9deb26",
+            "md5": "7c7e655e2ef1c57ede351f5f5c7c59be",
+            "size": "542970468"
+        },
+        "linux-ppc64le": {
+            "relative_path": "libcutensor/linux-ppc64le/libcutensor-linux-ppc64le-1.7.0.1-archive.tar.xz",
+            "sha256": "af4ad5e29dcb636f1bf941ed1fd7fc8053eeec4813fbc0b41581e114438e84c8",
+            "md5": "30739decf9f5267f2a5f28c7c1a1dc3d",
+            "size": "538487672"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-1.7.0.1-archive.tar.xz",
+            "sha256": "c31f8e4386539434a5d1643ebfed74572011783b4e21b62be52003e3a9de3720",
+            "md5": "3185c17e8f32c9c54f591006b917365e",
+            "size": "454324456"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-1.7.0.1-archive.zip",
+            "sha256": "cdbb53bcc1c7b20ee0aa2dee781644a324d2d5e8065944039024fe22d6b822ab",
+            "md5": "7d20a5823e94074e273525b0713f812b",
+            "size": "1070143817"
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/modules/default.nix b/pkgs/development/cuda-modules/modules/default.nix
index ccccd871479e..70f9e4696921 100644
--- a/pkgs/development/cuda-modules/modules/default.nix
+++ b/pkgs/development/cuda-modules/modules/default.nix
@@ -1,10 +1,37 @@
+{ config, lib, ... }:
+let
+  inherit (lib) options types;
+in
 {
   imports = [
     ./generic
+    ./gpus.nix
+    ./nvcc-compatibilities.nix
+    ./versions.nix
     # Always after generic
     ./cuda
     ./cudnn
-    ./cutensor
     ./tensorrt
+    ./cutensor
   ];
+
+  # Flags are determined based on your CUDA toolkit by default.  You may benefit
+  # from improved performance, reduced file size, or greater hardware support by
+  # passing a configuration based on your specific GPU environment.
+  # Please see the accompanying documentation or https://github.com/NixOS/nixpkgs/pull/205351
+
+  options = {
+    cudaSupport = options.mkOption {
+      description = "Build packages with CUDA support";
+      type = types.bool;
+    };
+    cudaCapabilities = options.mkOption {
+      description = "CUDA capabilities (hardware generations) to build for";
+      type = types.listOf config.generic.types.cudaCapability;
+    };
+    cudaForwardCompat = options.mkOption {
+      description = "Build with forward compatibility gencode (+PTX) to support future GPU generations";
+      type = types.bool;
+    };
+  };
 }
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/default.nix b/pkgs/development/cuda-modules/modules/generic/manifests/default.nix
index 6c12919ff400..895ae11f581d 100644
--- a/pkgs/development/cuda-modules/modules/generic/manifests/default.nix
+++ b/pkgs/development/cuda-modules/modules/generic/manifests/default.nix
@@ -1,7 +1,105 @@
-{lib, config, ...}:
+{ lib, config, ... }:
+let
+  inherit (lib)
+    attrsets
+    lists
+    options
+    trivial
+    types
+    versions
+    ;
+in
 {
   options.generic.manifests = {
-    feature = import ./feature/manifest.nix {inherit lib config;};
-    redistrib = import ./redistrib/manifest.nix {inherit lib;};
+    utils = {
+      manifestPathToManifestMeta = options.mkOption {
+        type = types.functionTo config.generic.manifests.types.manifestMeta;
+        description = "A function that takes a path to a manifest file and returns a manifestMeta";
+        default =
+          filename:
+          let
+            regex = "^.*(feature|redistrib)_([[:digit:]]+\\.[[:digit:]]+\\.[[:digit:]]+)\\.json$";
+            components = builtins.match regex (builtins.baseNameOf filename);
+          in
+          trivial.throwIf (components == null || builtins.length components != 2)
+            "Unexpected error while processing manifest files: regex failed to match filename ${builtins.toString filename}"
+            {
+              path = filename;
+              kind = builtins.head components;
+              version = versions.majorMinor (lists.last components);
+            };
+      };
+      manifestMetasToManifests = options.mkOption {
+        type = types.functionTo config.generic.manifests.types.manifests;
+        description = "A function that takes a list of manifestMeta an attribute set of manifest version to manifests";
+        default =
+          builtins.foldl'
+            (
+              manifests: manifestMeta:
+              let
+                inherit (manifestMeta) version kind path;
+                nullableExistingEntry =
+                  attrsets.attrByPath
+                    [
+                      version
+                      kind
+                    ]
+                    null
+                    manifests;
+
+                newEntry =
+                  attrsets.setAttrByPath
+                    [
+                      version
+                      kind
+                    ]
+                    (
+                      trivial.throwIf (nullableExistingEntry != null)
+                        "Unexpected error while processing manifest files: duplicate version ${version}"
+                        (trivial.importJSON path)
+                    );
+              in
+              attrsets.recursiveUpdate manifests newEntry
+            )
+            { };
+      };
+    };
+    types = options.mkOption {
+      description = "A set of generic types.";
+      type = types.attrsOf types.optionType;
+      default = {
+        manifestMeta = types.submodule {
+          options = {
+            path = options.mkOption {
+              description = "Path to the manifest file";
+              type = types.path;
+            };
+            kind = options.mkOption {
+              description = "The kind of manifest file";
+              type = types.enum [
+                "feature"
+                "redistrib"
+              ];
+            };
+            version = options.mkOption {
+              description = "The manifest version (major.minor)";
+              type = config.generic.types.majorMinorVersion;
+            };
+          };
+        };
+        manifestPathParser = types.functionTo config.generic.manifests.types.manifestMeta;
+        manifestPaths = types.listOf types.path;
+        manifestMetas = types.listOf config.generic.manifests.types.manifestMeta;
+        manifestMetasToManifests = types.functionTo config.generic.manifests.types.manifests;
+        manifests = types.attrsOf (
+          types.submodule {
+            options = {
+              feature = import ./feature/manifest.nix { inherit lib config; };
+              redistrib = import ./redistrib/manifest.nix { inherit lib; };
+            };
+          }
+        );
+      };
+    };
   };
 }
diff --git a/pkgs/development/cuda-modules/modules/generic/types/default.nix b/pkgs/development/cuda-modules/modules/generic/types/default.nix
index 61d13b3cc8d2..4454c8119ae9 100644
--- a/pkgs/development/cuda-modules/modules/generic/types/default.nix
+++ b/pkgs/development/cuda-modules/modules/generic/types/default.nix
@@ -1,24 +1,37 @@
-{lib, ...}:
+{ lib, ... }:
 let
-  inherit (lib) options types;
+  inherit (lib)
+    options
+    types
+    ;
 in
 {
   options.generic.types = options.mkOption {
-    type = types.attrsOf types.optionType;
-    default = {};
     description = "A set of generic types.";
+    type = types.attrsOf types.optionType;
   };
   config.generic.types = {
     cudaArch = types.strMatching "^sm_[[:digit:]]+[a-z]?$" // {
       name = "cudaArch";
       description = "A CUDA architecture name.";
     };
+
+    cudaCapability = types.strMatching "^[[:digit:]]+\\.[[:digit:]]+[a-z]?$" // {
+      name = "cudaCapability";
+      description = "A CUDA capability version.";
+    };
+
     # https://github.com/ConnorBaker/cuda-redist-find-features/blob/c841980e146f8664bbcd0ba1399e486b7910617b/cuda_redist_find_features/types/_lib_so_name.py
     libSoName = types.strMatching ".*\\.so(\\.[[:digit:]]+)*$" // {
       name = "libSoName";
       description = "The name of a shared object file.";
     };
 
+    majorVersion = types.strMatching "^([[:digit:]]+)$" // {
+      name = "majorVersion";
+      description = "A version number with a major component.";
+    };
+
     majorMinorVersion = types.strMatching "^([[:digit:]]+)\\.([[:digit:]]+)$" // {
       name = "majorMinorVersion";
       description = "A version number with a major and minor component.";
@@ -35,5 +48,18 @@ in
         name = "majorMinorPatchBuildVersion";
         description = "A version number with a major, minor, patch, and build component.";
       };
+
+    fixupFn =
+      types.functionTo (
+        types.oneOf [
+          types.attrs
+          (types.functionTo types.attrs)
+          (types.functionTo (types.functionTo types.attrs))
+        ]
+      )
+      // {
+        name = "fixupFn";
+        description = "A function that takes an attribute set provided by callPackage and returns a value suitable for overrideAttrs.";
+      };
   };
 }
diff --git a/pkgs/development/cuda-modules/modules/gpus.nix b/pkgs/development/cuda-modules/modules/gpus.nix
new file mode 100644
index 000000000000..4dea5b8be477
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/gpus.nix
@@ -0,0 +1,236 @@
+# Many thanks to Arnon Shimoni for maintaining a list of these architectures and capabilities.
+# Without your work, this would have been much more difficult.
+# https://arnon.dk/matching-sm-architectures-arch-and-gencode-for-various-nvidia-cards/
+
+{ config, lib, ... }:
+let
+  inherit (lib) modules options types;
+in
+{
+  options.gpus = options.mkOption {
+    description = "Known GPUs";
+    type = types.listOf (
+      types.submodule {
+        options = {
+          archName = options.mkOption {
+            description = "Name of the microarchitecture";
+            example = "Kepler";
+            type = types.nonEmptyStr;
+          };
+          computeCapability = options.mkOption {
+            description = "Compute capability of the GPU";
+            example = "3.0";
+            type = config.generic.types.cudaCapability;
+          };
+          isJetson = options.mkOption {
+            description = ''
+              Whether a GPU is part of NVIDIA's line of Jetson embedded computers.
+
+              This field is notable because it tells us what architecture to build for (as Jetson devices are
+              aarch64). More on Jetson devices here:
+              https://www.nvidia.com/en-us/autonomous-machines/embedded-systems/
+
+              NOTE: These architectures are only built upon request.
+            '';
+            type = types.bool;
+          };
+          minCudaVersion = options.mkOption {
+            description = "The minimum (inclusive) CUDA version that supports this GPU.";
+            example = "10.0";
+            type = config.generic.types.majorMinorVersion;
+          };
+          maxCudaVersion = options.mkOption {
+            description = "The maximum (exclusive) CUDA version that supports this GPU. null means there is no maximum.";
+            example = "10.2";
+            type = types.nullOr config.generic.types.majorMinorVersion;
+          };
+          dontDefaultAfter = options.mkOption {
+            description = ''
+              The CUDA version after which to exclude this GPU from the list of default capabilities
+              we build. null means we always include this GPU in the default capabilities if it is
+              supported.
+            '';
+            example = "10.2";
+            type = types.nullOr config.generic.types.majorMinorVersion;
+          };
+        };
+      }
+    );
+  };
+  config.gpus = modules.mkDefault [
+    {
+      # GeForce 700, GT-730
+      archName = "Kepler";
+      computeCapability = "3.0";
+      isJetson = false;
+      minCudaVersion = "10.0";
+      dontDefaultAfter = "10.2";
+      maxCudaVersion = "10.2";
+    }
+    {
+      archName = "Kepler";
+      computeCapability = "3.2";
+      isJetson = false;
+      minCudaVersion = "10.0";
+      dontDefaultAfter = "10.2";
+      maxCudaVersion = "10.2";
+    }
+    {
+      # Tesla K40
+      archName = "Kepler";
+      computeCapability = "3.5";
+      isJetson = false;
+      minCudaVersion = "10.0";
+      dontDefaultAfter = "11.0";
+      maxCudaVersion = "11.8";
+    }
+    {
+      # Tesla K80
+      archName = "Kepler";
+      computeCapability = "3.7";
+      isJetson = false;
+      minCudaVersion = "10.0";
+      dontDefaultAfter = "11.0";
+      maxCudaVersion = "11.8";
+    }
+    {
+      # Tesla/Quadro M series
+      archName = "Maxwell";
+      computeCapability = "5.0";
+      isJetson = false;
+      minCudaVersion = "10.0";
+      dontDefaultAfter = "11.0";
+      maxCudaVersion = null;
+    }
+    {
+      # Quadro M6000 , GeForce 900, GTX-970, GTX-980, GTX Titan X
+      archName = "Maxwell";
+      computeCapability = "5.2";
+      isJetson = false;
+      minCudaVersion = "10.0";
+      dontDefaultAfter = "11.0";
+      maxCudaVersion = null;
+    }
+    {
+      # Tegra (Jetson) TX1 / Tegra X1, Drive CX, Drive PX, Jetson Nano
+      archName = "Maxwell";
+      computeCapability = "5.3";
+      isJetson = true;
+      minCudaVersion = "10.0";
+      dontDefaultAfter = null;
+      maxCudaVersion = null;
+    }
+    {
+      # Quadro GP100, Tesla P100, DGX-1 (Generic Pascal)
+      archName = "Pascal";
+      computeCapability = "6.0";
+      isJetson = false;
+      minCudaVersion = "10.0";
+      dontDefaultAfter = null;
+      maxCudaVersion = null;
+    }
+    {
+      # GTX 1080, GTX 1070, GTX 1060, GTX 1050, GTX 1030 (GP108), GT 1010 (GP108) Titan Xp, Tesla
+      # P40, Tesla P4, Discrete GPU on the NVIDIA Drive PX2
+      archName = "Pascal";
+      computeCapability = "6.1";
+      isJetson = false;
+      minCudaVersion = "10.0";
+      dontDefaultAfter = null;
+      maxCudaVersion = null;
+    }
+    {
+      # Integrated GPU on the NVIDIA Drive PX2, Tegra (Jetson) TX2
+      archName = "Pascal";
+      computeCapability = "6.2";
+      isJetson = true;
+      minCudaVersion = "10.0";
+      dontDefaultAfter = null;
+      maxCudaVersion = null;
+    }
+    {
+      # DGX-1 with Volta, Tesla V100, GTX 1180 (GV104), Titan V, Quadro GV100
+      archName = "Volta";
+      computeCapability = "7.0";
+      isJetson = false;
+      minCudaVersion = "10.0";
+      dontDefaultAfter = null;
+      maxCudaVersion = null;
+    }
+    {
+      # Jetson AGX Xavier, Drive AGX Pegasus, Xavier NX
+      archName = "Volta";
+      computeCapability = "7.2";
+      isJetson = true;
+      minCudaVersion = "10.0";
+      dontDefaultAfter = null;
+      maxCudaVersion = null;
+    }
+    {
+      # GTX/RTX Turing – GTX 1660 Ti, RTX 2060, RTX 2070, RTX 2080, Titan RTX, Quadro RTX 4000,
+      # Quadro RTX 5000, Quadro RTX 6000, Quadro RTX 8000, Quadro T1000/T2000, Tesla T4
+      archName = "Turing";
+      computeCapability = "7.5";
+      isJetson = false;
+      minCudaVersion = "10.0";
+      dontDefaultAfter = null;
+      maxCudaVersion = null;
+    }
+    {
+      # NVIDIA A100 (the name “Tesla” has been dropped – GA100), NVIDIA DGX-A100
+      archName = "Ampere";
+      computeCapability = "8.0";
+      isJetson = false;
+      minCudaVersion = "11.2";
+      dontDefaultAfter = null;
+      maxCudaVersion = null;
+    }
+    {
+      # Tesla GA10x cards, RTX Ampere – RTX 3080, GA102 – RTX 3090, RTX A2000, A3000, RTX A4000,
+      # A5000, A6000, NVIDIA A40, GA106 – RTX 3060, GA104 – RTX 3070, GA107 – RTX 3050, RTX A10, RTX
+      # A16, RTX A40, A2 Tensor Core GPU
+      archName = "Ampere";
+      computeCapability = "8.6";
+      isJetson = false;
+      minCudaVersion = "11.2";
+      dontDefaultAfter = null;
+      maxCudaVersion = null;
+    }
+    {
+      # Jetson AGX Orin and Drive AGX Orin only
+      archName = "Ampere";
+      computeCapability = "8.7";
+      isJetson = true;
+      minCudaVersion = "11.5";
+      dontDefaultAfter = null;
+      maxCudaVersion = null;
+    }
+    {
+      # NVIDIA GeForce RTX 4090, RTX 4080, RTX 6000, Tesla L40
+      archName = "Ada";
+      computeCapability = "8.9";
+      isJetson = false;
+      minCudaVersion = "11.8";
+      dontDefaultAfter = null;
+      maxCudaVersion = null;
+    }
+    {
+      # NVIDIA H100 (GH100)
+      archName = "Hopper";
+      computeCapability = "9.0";
+      isJetson = false;
+      minCudaVersion = "11.8";
+      dontDefaultAfter = null;
+      maxCudaVersion = null;
+    }
+    {
+      # NVIDIA H100 (GH100) (Thor)
+      archName = "Hopper";
+      computeCapability = "9.0a";
+      isJetson = false;
+      minCudaVersion = "12.0";
+      dontDefaultAfter = null;
+      maxCudaVersion = null;
+    }
+  ];
+}
diff --git a/pkgs/development/cuda-modules/modules/nvcc-compatibilities.nix b/pkgs/development/cuda-modules/modules/nvcc-compatibilities.nix
new file mode 100644
index 000000000000..2b08f56e29b0
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/nvcc-compatibilities.nix
@@ -0,0 +1,149 @@
+# Taken from
+# https://docs.nvidia.com/cuda/cuda-installation-guide-linux/index.html#host-compiler-support-policy
+#
+#   NVCC performs a version check on the host compiler’s major version and so newer minor versions
+#   of the compilers listed below will be supported, but major versions falling outside the range
+#   will not be supported.
+#
+# NOTE: These constraints don't apply to Jetson, which uses something else.
+# NOTE: NVIDIA can and will add support for newer compilers even during patch releases.
+# E.g.: CUDA 12.2.1 maxxed out with support for Clang 15.0; 12.2.2 added support for Clang 16.0.
+# NOTE: Because all platforms NVIDIA supports use GCC and Clang, we omit the architectures here.
+
+{ config, lib, ... }:
+let
+  inherit (lib) modules options types;
+in
+{
+  options.nvccCompatibilities = options.mkOption {
+    description = "Mapping of CUDA version to known NVCC compatibilities with GCC and Clang";
+    type = types.attrsOf (types.submodule {
+      options = {
+        clangMinMajorVersion = options.mkOption {
+          description = "Minimum Clang major version to support this CUDA version";
+          example = "6";
+          type = config.generic.types.majorVersion;
+        };
+        clangMaxMajorVersion = options.mkOption {
+          description = "Maximum Clang major version to support this CUDA version";
+          example = "6";
+          type = config.generic.types.majorVersion;
+        };
+        gccMinMajorVersion = options.mkOption {
+          description = "Minimum GCC major version to support this CUDA version";
+          example = "5";
+          type = config.generic.types.majorVersion;
+        };
+        gccMaxMajorVersion = options.mkOption {
+          description = "Maximum GCC major version to support this CUDA version";
+          example = "7";
+          type = config.generic.types.majorVersion;
+        };
+      };
+    });
+  };
+  config.nvccCompatibilities =
+    let
+      attrs = {
+        # Our baseline
+        # https://docs.nvidia.com/cuda/archive/10.0/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
+        "10.0" = {
+          clangMaxMajorVersion = "6";
+          clangMinMajorVersion = "6";
+          gccMaxMajorVersion = "7";
+          gccMinMajorVersion = "5";
+        };
+
+        # Added support for Clang 7 and GCC 8
+        # https://docs.nvidia.com/cuda/archive/10.1/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
+        "10.1" = attrs."10.0" // {
+          clangMaxMajorVersion = "7";
+          gccMaxMajorVersion = "8";
+        };
+
+        # Added clang 8
+        # https://docs.nvidia.com/cuda/archive/10.2/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
+        "10.2" = attrs."10.1" // {
+          clangMaxMajorVersion = "8";
+        };
+
+        # Added support for Clang 9 and GCC 9
+        # https://docs.nvidia.com/cuda/archive/11.0/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
+        "11.0" = {
+          clangMaxMajorVersion = "9";
+          clangMinMajorVersion = "7";
+          gccMaxMajorVersion = "9";
+          gccMinMajorVersion = "6";
+        };
+
+        # Added support for Clang 10 and GCC 10
+        # https://docs.nvidia.com/cuda/archive/11.1.1/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
+        "11.1" = attrs."11.0" // {
+          clangMaxMajorVersion = "10";
+          gccMaxMajorVersion = "10";
+        };
+
+        # Added support for Clang 11
+        # https://docs.nvidia.com/cuda/archive/11.2.2/cuda-installation-guide-linux/index.html#system-requirements
+        "11.2" = attrs."11.1" // {
+          clangMaxMajorVersion = "11";
+        };
+
+        # No changes from 11.2 to 11.3
+        "11.3" = attrs."11.2";
+
+        # Added support for Clang 12 and GCC 11
+        # https://docs.nvidia.com/cuda/archive/11.4.4/cuda-toolkit-release-notes/index.html#cuda-general-new-features
+        "11.4" = attrs."11.3" // {
+          clangMaxMajorVersion = "12";
+          # NOTE: There is a bug in the version of GLIBC that GCC 11 uses which causes it to fail to compile some CUDA
+          # code. As such, we skip it for this release, and do the bump in 11.6 (skipping 11.5).
+          # https://forums.developer.nvidia.com/t/cuda-11-5-samples-throw-multiple-error-attribute-malloc-does-not-take-arguments/192750/15
+          # gccMaxMajorVersion = "11";
+        };
+
+        # No changes from 11.4 to 11.5
+        "11.5" = attrs."11.4";
+
+        # No changes from 11.5 to 11.6
+        # However, as mentioned above, we add GCC 11 this release.
+        "11.6" = attrs."11.5" // {
+          gccMaxMajorVersion = "11";
+        };
+
+        # Added support for Clang 13
+        # https://docs.nvidia.com/cuda/archive/11.7.1/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
+        "11.7" = attrs."11.6" // {
+          clangMaxMajorVersion = "13";
+        };
+
+        # Added support for Clang 14
+        # https://docs.nvidia.com/cuda/archive/11.8.0/cuda-installation-guide-linux/index.html#system-requirements
+        "11.8" = attrs."11.7" // {
+          clangMaxMajorVersion = "14";
+        };
+
+        # Added support for GCC 12
+        # https://docs.nvidia.com/cuda/archive/12.0.1/cuda-installation-guide-linux/index.html#system-requirements
+        "12.0" = attrs."11.8" // {
+          gccMaxMajorVersion = "12";
+        };
+
+        # Added support for Clang 15
+        # https://docs.nvidia.com/cuda/archive/12.1.1/cuda-toolkit-release-notes/index.html#cuda-compilers-new-features
+        "12.1" = attrs."12.0" // {
+          clangMaxMajorVersion = "15";
+        };
+
+        # Added support for Clang 16
+        # https://docs.nvidia.com/cuda/archive/12.2.2/cuda-installation-guide-linux/index.html#host-compiler-support-policy
+        "12.2" = attrs."12.1" // {
+          clangMaxMajorVersion = "16";
+        };
+
+        # No changes from 12.2 to 12.3
+        "12.3" = attrs."12.2";
+      };
+    in
+    modules.mkDefault attrs;
+}
diff --git a/pkgs/development/cuda-modules/modules/tensorrt/default.nix b/pkgs/development/cuda-modules/modules/tensorrt/default.nix
index e62942c679aa..36d04d16ce50 100644
--- a/pkgs/development/cuda-modules/modules/tensorrt/default.nix
+++ b/pkgs/development/cuda-modules/modules/tensorrt/default.nix
@@ -1,6 +1,24 @@
-{options, ...}:
+{ lib, options, ... }:
+let
+  inherit (lib) types;
+  inherit (lib.options) mkOption;
+in
 {
-  options.tensorrt.releases = options.generic.releases;
+  options.tensorrt = {
+    inherit (options.generic) releases;
+    shimsFnPath = mkOption {
+      description = "The path to a function to transform releases into manifest files";
+      default = ./shims.nix;
+      type = types.path;
+    };
+    fixupFnPath = mkOption {
+      description = "The path to a function to transform releases into manifest files";
+      default = ./fixup.nix;
+      type = types.path;
+    };
+  };
+  config.tensorrt.releases = builtins.import ./releases.nix;
+
   # TODO(@connorbaker): Figure out how to add additional options to the
   # to the generic release.
   # {
diff --git a/pkgs/development/cuda-modules/modules/tensorrt/fixup.nix b/pkgs/development/cuda-modules/modules/tensorrt/fixup.nix
new file mode 100644
index 000000000000..16079d440ab6
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/tensorrt/fixup.nix
@@ -0,0 +1,117 @@
+{
+  cudaVersion,
+  hostPlatform,
+  cudaPackages,
+  lib,
+  mkVersionedPackageName,
+  package,
+  patchelf,
+  requireFile,
+  ...
+}:
+let
+  inherit (lib)
+    attrsets
+    lists
+    maintainers
+    meta
+    strings
+    versions
+    ;
+  # targetArch :: Optional String
+  targetArch = attrsets.attrByPath [ hostPlatform.system ] null {
+    x86_64-linux = "x86_64-linux-gnu";
+    aarch64-linux = "aarch64-linux-gnu";
+  };
+in
+finalAttrs: prevAttrs: {
+  # Useful for inspecting why something went wrong.
+  brokenConditions =
+    let
+      cudaTooOld = strings.versionOlder cudaVersion package.minCudaVersion;
+      cudaTooNew =
+        (package.maxCudaVersion != null) && strings.versionOlder package.maxCudaVersion cudaVersion;
+      cudnnVersionIsSpecified = package.cudnnVersion != null;
+      cudnnVersionSpecified = versions.majorMinor package.cudnnVersion;
+      cudnnVersionProvided = versions.majorMinor finalAttrs.passthru.cudnn.version;
+      cudnnTooOld =
+        cudnnVersionIsSpecified && (strings.versionOlder cudnnVersionProvided cudnnVersionSpecified);
+      cudnnTooNew =
+        cudnnVersionIsSpecified && (strings.versionOlder cudnnVersionSpecified cudnnVersionProvided);
+    in
+    prevAttrs.brokenConditions
+    // {
+      "CUDA version is too old" = cudaTooOld;
+      "CUDA version is too new" = cudaTooNew;
+      "CUDNN version is too old" = cudnnTooOld;
+      "CUDNN version is too new" = cudnnTooNew;
+    };
+
+  src = requireFile {
+    name = package.filename;
+    inherit (package) hash;
+    message = ''
+      To use the TensorRT derivation, you must join the NVIDIA Developer Program and
+      download the ${package.version} TAR package for CUDA ${cudaVersion} from
+      ${finalAttrs.meta.homepage}.
+
+      Once you have downloaded the file, add it to the store with the following
+      command, and try building this derivation again.
+
+      $ nix-store --add-fixed sha256 ${package.filename}
+    '';
+  };
+
+  # We need to look inside the extracted output to get the files we need.
+  sourceRoot = "TensorRT-${finalAttrs.version}";
+
+  buildInputs = prevAttrs.buildInputs ++ [ finalAttrs.passthru.cudnn.lib ];
+
+  preInstall =
+    (prevAttrs.preInstall or "")
+    + strings.optionalString (targetArch != null) ''
+      # Replace symlinks to bin and lib with the actual directories from targets.
+      for dir in bin lib; do
+        rm "$dir"
+        mv "targets/${targetArch}/$dir" "$dir"
+      done
+    '';
+
+  # Tell autoPatchelf about runtime dependencies.
+  postFixup =
+    let
+      versionTriple = "${versions.majorMinor finalAttrs.version}.${versions.patch finalAttrs.version}";
+    in
+    (prevAttrs.postFixup or "")
+    + ''
+      ${meta.getExe' patchelf "patchelf"} --add-needed libnvinfer.so \
+        "$lib/lib/libnvinfer.so.${versionTriple}" \
+        "$lib/lib/libnvinfer_plugin.so.${versionTriple}" \
+        "$lib/lib/libnvinfer_builder_resource.so.${versionTriple}"
+    '';
+
+  passthru = {
+    useCudatoolkitRunfile = strings.versionOlder cudaVersion "11.3.999";
+    # The CUDNN used with TensorRT.
+    # If null, the default cudnn derivation will be used.
+    # If a version is specified, the cudnn derivation with that version will be used,
+    # unless it is not available, in which case the default cudnn derivation will be used.
+    cudnn =
+      let
+        desiredName = mkVersionedPackageName "cudnn" package.cudnnVersion;
+        desiredIsAvailable = cudaPackages ? desiredName;
+      in
+      if package.cudnnVersion == null || !desiredIsAvailable then
+        cudaPackages.cudnn
+      else
+        cudaPackages.${desiredName};
+  };
+
+  meta = prevAttrs.meta // {
+    homepage = "https://developer.nvidia.com/tensorrt";
+    maintainers = prevAttrs.meta.maintainers ++ [ maintainers.aidalgol ];
+    badPlatforms =
+      (prevAttrs.meta.badPlatforms or [ ])
+      ++ lists.optionals (targetArch == null) [ hostPlatform.system ];
+  };
+}
diff --git a/pkgs/development/cuda-modules/modules/tensorrt/releases.nix b/pkgs/development/cuda-modules/modules/tensorrt/releases.nix
new file mode 100644
index 000000000000..ffb16aa7048c
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/tensorrt/releases.nix
@@ -0,0 +1,128 @@
+# NOTE: Check https://developer.nvidia.com/nvidia-tensorrt-8x-download.
+# Version policy is to keep the latest minor release for each major release.
+{
+  # jetson
+  linux-aarch64 = [ ];
+  # powerpc
+  linux-ppc64le = [ ];
+  # server-grade arm
+  linux-sbsa = [
+    {
+      version = "8.2.5.1";
+      minCudaVersion = "11.4";
+      maxCudaVersion = "11.4";
+      cudnnVersion = "8.2";
+      filename = "TensorRT-8.2.5.1.Ubuntu-20.04.aarch64-gnu.cuda-11.4.cudnn8.2.tar.gz";
+      hash = "sha256-oWfQ3lq2aoMPv65THeotnMilTzP+QWqKeToLU8eO+qo=";
+    }
+    {
+      version = "8.4.3.1";
+      minCudaVersion = "11.6";
+      maxCudaVersion = "11.6";
+      cudnnVersion = "8.4";
+      filename = "TensorRT-8.4.3.1.Ubuntu-20.04.aarch64-gnu.cuda-11.6.cudnn8.4.tar.gz";
+      hash = "sha256-9tLlrB8cKYFvN2xF0Pol5CZs06iuuI5mq+6jpzD8wWI=";
+    }
+    {
+      version = "8.5.3.1";
+      minCudaVersion = "11.8";
+      maxCudaVersion = "11.8";
+      cudnnVersion = "8.6";
+      filename = "TensorRT-8.5.3.1.Ubuntu-20.04.aarch64-gnu.cuda-11.8.cudnn8.6.tar.gz";
+      hash = "sha256-GW//mX0brvN/waHo9Wd07xerOEz3X/H/HAW2ZehYtTA=";
+    }
+    {
+      version = "8.6.1.6";
+      minCudaVersion = "12.0";
+      maxCudaVersion = "12.0";
+      cudnnVersion = null;
+      filename = "TensorRT-8.6.1.6.Ubuntu-20.04.aarch64-gnu.cuda-12.0.tar.gz";
+      hash = "sha256-Lc4+v/yBr17VlecCSFMLUDlXMTYV68MGExwnUjGme5E=";
+    }
+  ];
+  # x86_64
+  linux-x86_64 = [
+    {
+      version = "8.0.3.4";
+      minCudaVersion = "10.2";
+      maxCudaVersion = "10.2";
+      cudnnVersion = "8.2";
+      filename = "TensorRT-8.0.3.4.Linux.x86_64-gnu.cuda-10.2.cudnn8.2.tar.gz";
+      hash = "sha256-LxcXgwe1OCRfwDsEsNLIkeNsOcx3KuF5Sj+g2dY6WD0=";
+    }
+    {
+      version = "8.0.3.4";
+      minCudaVersion = "11.0";
+      maxCudaVersion = "11.3";
+      cudnnVersion = "8.2";
+      filename = "TensorRT-8.0.3.4.Linux.x86_64-gnu.cuda-11.3.cudnn8.2.tar.gz";
+      hash = "sha256-MXdDUCT/SqWm26jB7QarEcwOG/O7cS36Y6Q0IvQTE/M=";
+    }
+    {
+      version = "8.2.5.1";
+      minCudaVersion = "10.2";
+      maxCudaVersion = "10.2";
+      cudnnVersion = "8.2";
+      filename = "TensorRT-8.2.5.1.Linux.x86_64-gnu.cuda-10.2.cudnn8.2.tar.gz";
+      hash = "sha256-XV2Bf2LH8OM2GEMjV80MDweb1hSVF/wFUcaW3KP2m8Q=";
+    }
+    {
+      # The docs claim this supports through 11.5 despite the file name indicating 11.4.
+      version = "8.2.5.1";
+      minCudaVersion = "11.0";
+      maxCudaVersion = "11.5";
+      cudnnVersion = "8.2";
+      filename = "TensorRT-8.2.5.1.Linux.x86_64-gnu.cuda-11.4.cudnn8.2.tar.gz";
+      hash = "sha256-LcNpYvDiT7AavqzK1MRlijo2qDN7jznigeS77US713E=";
+    }
+    {
+      version = "8.4.3.1";
+      minCudaVersion = "10.2";
+      maxCudaVersion = "10.2";
+      cudnnVersion = "8.4";
+      filename = "TensorRT-8.4.3.1.Linux.x86_64-gnu.cuda-10.2.cudnn8.4.tar.gz";
+      hash = "sha256-2c3Zzt93FBWWQtrSIvpbzzS6BT9s0NzALzdwXGLOZEU=";
+    }
+    {
+      # The docs claim this supports through 11.7 despite the file name indicating 11.6.
+      version = "8.4.3.1";
+      minCudaVersion = "11.0";
+      maxCudaVersion = "11.7";
+      cudnnVersion = "8.4";
+      filename = "TensorRT-8.4.3.1.Linux.x86_64-gnu.cuda-11.6.cudnn8.4.tar.gz";
+      hash = "sha256-jXwghcFjncxzh1BIwjWYqFJs4wiRNoduMdkCWOSeT2E=";
+    }
+    {
+      version = "8.5.3.1";
+      minCudaVersion = "10.2";
+      maxCudaVersion = "10.2";
+      cudnnVersion = "8.6";
+      filename = "TensorRT-8.5.3.1.Linux.x86_64-gnu.cuda-10.2.cudnn8.6.tar.gz";
+      hash = "sha256-WCt6yfOmFbrjqdYCj6AE2+s2uFpISwk6urP+2I0BnGQ=";
+    }
+    {
+      version = "8.5.3.1";
+      minCudaVersion = "11.0";
+      maxCudaVersion = "11.8";
+      cudnnVersion = "8.6";
+      filename = "TensorRT-8.5.3.1.Linux.x86_64-gnu.cuda-11.8.cudnn8.6.tar.gz";
+      hash = "sha256-BNeuOYvPTUAfGxI0DVsNrX6Z/FAB28+SE0ptuGu7YDY=";
+    }
+    {
+      version = "8.6.1.6";
+      minCudaVersion = "11.0";
+      maxCudaVersion = "11.8";
+      cudnnVersion = "8.9";
+      filename = "TensorRT-8.6.1.6.Linux.x86_64-gnu.cuda-11.8.tar.gz";
+      hash = "sha256-Fb/mBT1F/uxF7McSOpEGB2sLQ/oENfJC2J3KB3gzd1k=";
+    }
+    {
+      version = "8.6.1.6";
+      minCudaVersion = "12.0";
+      maxCudaVersion = "12.1";
+      cudnnVersion = "8.9";
+      filename = "TensorRT-8.6.1.6.Linux.x86_64-gnu.cuda-12.0.tar.gz";
+      hash = "sha256-D4FXpfxTKZQ7M4uJNZE3M1CvqQyoEjnNrddYDNHrolQ=";
+    }
+  ];
+}
diff --git a/pkgs/development/cuda-modules/modules/tensorrt/shims.nix b/pkgs/development/cuda-modules/modules/tensorrt/shims.nix
new file mode 100644
index 000000000000..11420ed5c2e0
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/tensorrt/shims.nix
@@ -0,0 +1,24 @@
+# Shims to mimic the shape of ../modules/generic/manifests/{feature,redistrib}/manifest.nix
+{
+  lib,
+  package,
+  # redistArch :: Optional String
+  # String is null if the given architecture is unsupported.
+  redistArch,
+}:
+{
+  feature.tensorrt = lib.optionalAttrs (redistArch != null) {
+    ${redistArch}.outputs = {
+      bin = true;
+      lib = true;
+      static = true;
+      dev = true;
+      sample = true;
+      python = true;
+    };
+  };
+  redistrib.tensorrt = {
+    name = "TensorRT: a high-performance deep learning interface";
+    inherit (package) version;
+  };
+}
diff --git a/pkgs/development/cuda-modules/modules/versions.nix b/pkgs/development/cuda-modules/modules/versions.nix
new file mode 100644
index 000000000000..7681eccb158d
--- /dev/null
+++ b/pkgs/development/cuda-modules/modules/versions.nix
@@ -0,0 +1,31 @@
+{config, lib, ...}:
+let
+  inherit (lib) options types;
+in
+{
+  options.versions = options.mkOption {
+    description = "A list of CUDA versions to create package sets for";
+    type = types.listOf (config.generic.types.majorMinorVersion);
+    default = [
+      # CUDA 10
+      "10.0"
+      "10.1"
+      "10.2"
+      # CUDA 11
+      "11.0"
+      "11.1"
+      "11.2"
+      "11.3"
+      "11.4"
+      "11.5"
+      "11.6"
+      "11.7"
+      "11.8"
+      # CUDA 12
+      "12.0"
+      "12.1"
+      "12.2"
+      "12.3"
+    ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/cuda-modules/nvcc-compatibilities.nix b/pkgs/development/cuda-modules/nvcc-compatibilities.nix
deleted file mode 100644
index 4af1b511a1d9..000000000000
--- a/pkgs/development/cuda-modules/nvcc-compatibilities.nix
+++ /dev/null
@@ -1,124 +0,0 @@
-# Taken from
-# https://docs.nvidia.com/cuda/cuda-installation-guide-linux/index.html#host-compiler-support-policy
-#
-#   NVCC performs a version check on the host compiler’s major version and so newer minor versions
-#   of the compilers listed below will be supported, but major versions falling outside the range
-#   will not be supported.
-#
-# NOTE: These constraints don't apply to Jetson, which uses something else.
-# NOTE: NVIDIA can and will add support for newer compilers even during patch releases.
-# E.g.: CUDA 12.2.1 maxxed out with support for Clang 15.0; 12.2.2 added support for Clang 16.0.
-# NOTE: Because all platforms NVIDIA supports use GCC and Clang, we omit the architectures here.
-# Type Aliases
-# CudaVersion = String (two-part version number, e.g. "11.2")
-# Platform = String (e.g. "x86_64-linux")
-# CompilerCompatibilities = {
-#  clangMaxMajorVersion = String (e.g. "15")
-#  clangMinMajorVersion = String (e.g. "7")
-#  gccMaxMajorVersion = String (e.g. "11")
-#  gccMinMajorVersion = String (e.g. "6")
-# }
-let
-  # attrs :: AttrSet CudaVersion CompilerCompatibilities
-  attrs = {
-    # Our baseline
-    # https://docs.nvidia.com/cuda/archive/10.0/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
-    "10.0" = {
-      clangMaxMajorVersion = "6";
-      clangMinMajorVersion = "6";
-      gccMaxMajorVersion = "7";
-      gccMinMajorVersion = "5";
-    };
-
-    # Added support for Clang 7 and GCC 8
-    # https://docs.nvidia.com/cuda/archive/10.1/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
-    "10.1" = attrs."10.0" // {
-      clangMaxMajorVersion = "7";
-      gccMaxMajorVersion = "8";
-    };
-
-    # Added clang 8
-    # https://docs.nvidia.com/cuda/archive/10.2/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
-    "10.2" = attrs."10.1" // {
-      clangMaxMajorVersion = "8";
-    };
-
-    # Added support for Clang 9 and GCC 9
-    # https://docs.nvidia.com/cuda/archive/11.0/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
-    "11.0" = {
-      clangMaxMajorVersion = "9";
-      clangMinMajorVersion = "7";
-      gccMaxMajorVersion = "9";
-      gccMinMajorVersion = "6";
-    };
-
-    # Added support for Clang 10 and GCC 10
-    # https://docs.nvidia.com/cuda/archive/11.1.1/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
-    "11.1" = attrs."11.0" // {
-      clangMaxMajorVersion = "10";
-      gccMaxMajorVersion = "10";
-    };
-
-    # Added support for Clang 11
-    # https://docs.nvidia.com/cuda/archive/11.2.2/cuda-installation-guide-linux/index.html#system-requirements
-    "11.2" = attrs."11.1" // {
-      clangMaxMajorVersion = "11";
-    };
-
-    # No changes from 11.2 to 11.3
-    "11.3" = attrs."11.2";
-
-    # Added support for Clang 12 and GCC 11
-    # https://docs.nvidia.com/cuda/archive/11.4.4/cuda-toolkit-release-notes/index.html#cuda-general-new-features
-    "11.4" = attrs."11.3" // {
-      clangMaxMajorVersion = "12";
-      # NOTE: There is a bug in the version of GLIBC that GCC 11 uses which causes it to fail to compile some CUDA
-      # code. As such, we skip it for this release, and do the bump in 11.6 (skipping 11.5).
-      # https://forums.developer.nvidia.com/t/cuda-11-5-samples-throw-multiple-error-attribute-malloc-does-not-take-arguments/192750/15
-      # gccMaxMajorVersion = "11";
-    };
-
-    # No changes from 11.4 to 11.5
-    "11.5" = attrs."11.4";
-
-    # No changes from 11.5 to 11.6
-    # However, as mentioned above, we add GCC 11 this release.
-    "11.6" = attrs."11.5" // {
-      gccMaxMajorVersion = "11";
-    };
-
-    # Added support for Clang 13
-    # https://docs.nvidia.com/cuda/archive/11.7.1/cuda-toolkit-release-notes/index.html#cuda-compiler-new-features
-    "11.7" = attrs."11.6" // {
-      clangMaxMajorVersion = "13";
-    };
-
-    # Added support for Clang 14
-    # https://docs.nvidia.com/cuda/archive/11.8.0/cuda-installation-guide-linux/index.html#system-requirements
-    "11.8" = attrs."11.7" // {
-      clangMaxMajorVersion = "14";
-    };
-
-    # Added support for GCC 12
-    # https://docs.nvidia.com/cuda/archive/12.0.1/cuda-installation-guide-linux/index.html#system-requirements
-    "12.0" = attrs."11.8" // {
-      gccMaxMajorVersion = "12";
-    };
-
-    # Added support for Clang 15
-    # https://docs.nvidia.com/cuda/archive/12.1.1/cuda-toolkit-release-notes/index.html#cuda-compilers-new-features
-    "12.1" = attrs."12.0" // {
-      clangMaxMajorVersion = "15";
-    };
-
-    # Added support for Clang 16
-    # https://docs.nvidia.com/cuda/archive/12.2.2/cuda-installation-guide-linux/index.html#host-compiler-support-policy
-    "12.2" = attrs."12.1" // {
-      clangMaxMajorVersion = "16";
-    };
-
-    # No changes from 12.2 to 12.3
-    "12.3" = attrs."12.2";
-  };
-in
-attrs
diff --git a/pkgs/development/cuda-modules/setup-hooks/default.nix b/pkgs/development/cuda-modules/setup-hooks/default.nix
index b6db0729ce45..b40acad58bc8 100644
--- a/pkgs/development/cuda-modules/setup-hooks/default.nix
+++ b/pkgs/development/cuda-modules/setup-hooks/default.nix
@@ -1,50 +1,36 @@
-{callPackage}:
 {
   # Internal hook, used by cudatoolkit and cuda redist packages
   # to accommodate automatic CUDAToolkit_ROOT construction
   markForCudatoolkitRootHook =
-    callPackage
-      (
-        {makeSetupHook}:
-        makeSetupHook {name = "mark-for-cudatoolkit-root-hook";} ./mark-for-cudatoolkit-root-hook.sh
-      )
-      {};
+    { makeSetupHook }:
+    makeSetupHook { name = "mark-for-cudatoolkit-root-hook"; } ./mark-for-cudatoolkit-root-hook.sh;
 
   # Currently propagated by cuda_nvcc or cudatoolkit, rather than used directly
   setupCudaHook =
-    (callPackage
-      (
-        {makeSetupHook, backendStdenv}:
-        makeSetupHook
-          {
-            name = "setup-cuda-hook";
+    { makeSetupHook, backendStdenv }:
+    makeSetupHook
+      {
+        name = "setup-cuda-hook";
 
-            substitutions.setupCudaHook = placeholder "out";
+        substitutions.setupCudaHook = placeholder "out";
 
-            # Point NVCC at a compatible compiler
-            substitutions.ccRoot = "${backendStdenv.cc}";
+        # Point NVCC at a compatible compiler
+        substitutions.ccRoot = "${backendStdenv.cc}";
 
-            # Required in addition to ccRoot as otherwise bin/gcc is looked up
-            # when building CMakeCUDACompilerId.cu
-            substitutions.ccFullPath = "${backendStdenv.cc}/bin/${backendStdenv.cc.targetPrefix}c++";
-          }
-          ./setup-cuda-hook.sh
-      )
-      {}
-    );
+        # Required in addition to ccRoot as otherwise bin/gcc is looked up
+        # when building CMakeCUDACompilerId.cu
+        substitutions.ccFullPath = "${backendStdenv.cc}/bin/${backendStdenv.cc.targetPrefix}c++";
+      }
+      ./setup-cuda-hook.sh;
 
   autoAddOpenGLRunpathHook =
-    callPackage
-      (
-        {addOpenGLRunpath, makeSetupHook}:
-        makeSetupHook
-          {
-            name = "auto-add-opengl-runpath-hook";
-            propagatedBuildInputs = [addOpenGLRunpath];
-          }
-          ./auto-add-opengl-runpath-hook.sh
-      )
-      {};
+    { addOpenGLRunpath, makeSetupHook }:
+    makeSetupHook
+      {
+        name = "auto-add-opengl-runpath-hook";
+        propagatedBuildInputs = [ addOpenGLRunpath ];
+      }
+      ./auto-add-opengl-runpath-hook.sh;
 
   # autoAddCudaCompatRunpathHook hook must be added AFTER `setupCudaHook`. Both
   # hooks prepend a path with `libcuda.so` to the `DT_RUNPATH` section of
@@ -52,19 +38,21 @@
   # it doesn't have any effect) and thus appear first. Meaning this hook must be
   # executed last.
   autoAddCudaCompatRunpathHook =
-    callPackage
-      (
-        {makeSetupHook, cuda_compat, flags}:
-        makeSetupHook
-          {
-            name = "auto-add-cuda-compat-runpath-hook";
-            substitutions = {
-              # Hotfix Ofborg evaluation
-              libcudaPath = if flags.isJetsonBuild then "${cuda_compat}/compat" else null;
-            };
-            meta.broken = !flags.isJetsonBuild;
-          }
-          ./auto-add-cuda-compat-runpath.sh
-      )
-      {};
+    {
+      makeSetupHook,
+      cudaPackages,
+      flags,
+      hostPlatform,
+      lib,
+    }:
+    let
+      isOkay = flags.isJetsonBuild && cudaPackages ? cuda_compat;
+    in
+    makeSetupHook
+      {
+        name = "auto-add-cuda-compat-runpath-hook";
+        substitutions.libcudaPath = if isOkay then "${cudaPackages.cuda_compat}/compat" else null;
+        meta.badPlatforms = if isOkay then [] else [ hostPlatform.system ];
+      }
+      ./auto-add-cuda-compat-runpath.sh;
 }
diff --git a/pkgs/development/cuda-modules/tensorrt/fixup.nix b/pkgs/development/cuda-modules/tensorrt/fixup.nix
deleted file mode 100644
index d713189328ed..000000000000
--- a/pkgs/development/cuda-modules/tensorrt/fixup.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{
-  cudaVersion,
-  final,
-  hostPlatform,
-  lib,
-  mkVersionedPackageName,
-  package,
-  patchelf,
-  requireFile,
-  ...
-}:
-let
-  inherit (lib)
-    maintainers
-    meta
-    strings
-    versions
-    ;
-in
-finalAttrs: prevAttrs: {
-  # Useful for inspecting why something went wrong.
-  brokenConditions =
-    let
-      cudaTooOld = strings.versionOlder cudaVersion package.minCudaVersion;
-      cudaTooNew =
-        (package.maxCudaVersion != null) && strings.versionOlder package.maxCudaVersion cudaVersion;
-      cudnnVersionIsSpecified = package.cudnnVersion != null;
-      cudnnVersionSpecified = versions.majorMinor package.cudnnVersion;
-      cudnnVersionProvided = versions.majorMinor finalAttrs.passthru.cudnn.version;
-      cudnnTooOld =
-        cudnnVersionIsSpecified && (strings.versionOlder cudnnVersionProvided cudnnVersionSpecified);
-      cudnnTooNew =
-        cudnnVersionIsSpecified && (strings.versionOlder cudnnVersionSpecified cudnnVersionProvided);
-    in
-    prevAttrs.brokenConditions
-    // {
-      "CUDA version is too old" = cudaTooOld;
-      "CUDA version is too new" = cudaTooNew;
-      "CUDNN version is too old" = cudnnTooOld;
-      "CUDNN version is too new" = cudnnTooNew;
-    };
-
-  src = requireFile {
-    name = package.filename;
-    inherit (package) hash;
-    message = ''
-      To use the TensorRT derivation, you must join the NVIDIA Developer Program and
-      download the ${package.version} TAR package for CUDA ${cudaVersion} from
-      ${finalAttrs.meta.homepage}.
-
-      Once you have downloaded the file, add it to the store with the following
-      command, and try building this derivation again.
-
-      $ nix-store --add-fixed sha256 ${package.filename}
-    '';
-  };
-
-  # We need to look inside the extracted output to get the files we need.
-  sourceRoot = "TensorRT-${finalAttrs.version}";
-
-  buildInputs = prevAttrs.buildInputs ++ [finalAttrs.passthru.cudnn.lib];
-
-  preInstall =
-    let
-      targetArch =
-        if hostPlatform.isx86_64 then
-          "x86_64-linux-gnu"
-        else if hostPlatform.isAarch64 then
-          "aarch64-linux-gnu"
-        else
-          throw "Unsupported architecture";
-    in
-    (prevAttrs.preInstall or "")
-    + ''
-      # Replace symlinks to bin and lib with the actual directories from targets.
-      for dir in bin lib; do
-        rm "$dir"
-        mv "targets/${targetArch}/$dir" "$dir"
-      done
-    '';
-
-  # Tell autoPatchelf about runtime dependencies.
-  postFixup =
-    let
-      versionTriple = "${versions.majorMinor finalAttrs.version}.${versions.patch finalAttrs.version}";
-    in
-    (prevAttrs.postFixup or "")
-    + ''
-      ${meta.getExe' patchelf "patchelf"} --add-needed libnvinfer.so \
-        "$lib/lib/libnvinfer.so.${versionTriple}" \
-        "$lib/lib/libnvinfer_plugin.so.${versionTriple}" \
-        "$lib/lib/libnvinfer_builder_resource.so.${versionTriple}"
-    '';
-
-  passthru = {
-    useCudatoolkitRunfile = strings.versionOlder cudaVersion "11.3.999";
-    # The CUDNN used with TensorRT.
-    # If null, the default cudnn derivation will be used.
-    # If a version is specified, the cudnn derivation with that version will be used,
-    # unless it is not available, in which case the default cudnn derivation will be used.
-    cudnn =
-      let
-        desiredName = mkVersionedPackageName "cudnn" package.cudnnVersion;
-        desiredIsAvailable = final ? desiredName;
-      in
-      if package.cudnnVersion == null || !desiredIsAvailable then final.cudnn else final.${desiredName};
-  };
-
-  meta = prevAttrs.meta // {
-    homepage = "https://developer.nvidia.com/tensorrt";
-    maintainers = prevAttrs.meta.maintainers ++ [maintainers.aidalgol];
-  };
-}
diff --git a/pkgs/development/cuda-modules/tensorrt/releases.nix b/pkgs/development/cuda-modules/tensorrt/releases.nix
deleted file mode 100644
index d6a1f0487dd4..000000000000
--- a/pkgs/development/cuda-modules/tensorrt/releases.nix
+++ /dev/null
@@ -1,130 +0,0 @@
-# NOTE: Check https://developer.nvidia.com/nvidia-tensorrt-8x-download.
-# Version policy is to keep the latest minor release for each major release.
-{
-  tensorrt.releases = {
-    # jetson
-    linux-aarch64 = [];
-    # powerpc
-    linux-ppc64le = [];
-    # server-grade arm
-    linux-sbsa = [
-      {
-        version = "8.2.5.1";
-        minCudaVersion = "11.4";
-        maxCudaVersion = "11.4";
-        cudnnVersion = "8.2";
-        filename = "TensorRT-8.2.5.1.Ubuntu-20.04.aarch64-gnu.cuda-11.4.cudnn8.2.tar.gz";
-        hash = "sha256-oWfQ3lq2aoMPv65THeotnMilTzP+QWqKeToLU8eO+qo=";
-      }
-      {
-        version = "8.4.3.1";
-        minCudaVersion = "11.6";
-        maxCudaVersion = "11.6";
-        cudnnVersion = "8.4";
-        filename = "TensorRT-8.4.3.1.Ubuntu-20.04.aarch64-gnu.cuda-11.6.cudnn8.4.tar.gz";
-        hash = "sha256-9tLlrB8cKYFvN2xF0Pol5CZs06iuuI5mq+6jpzD8wWI=";
-      }
-      {
-        version = "8.5.3.1";
-        minCudaVersion = "11.8";
-        maxCudaVersion = "11.8";
-        cudnnVersion = "8.6";
-        filename = "TensorRT-8.5.3.1.Ubuntu-20.04.aarch64-gnu.cuda-11.8.cudnn8.6.tar.gz";
-        hash = "sha256-GW//mX0brvN/waHo9Wd07xerOEz3X/H/HAW2ZehYtTA=";
-      }
-      {
-        version = "8.6.1.6";
-        minCudaVersion = "12.0";
-        maxCudaVersion = "12.0";
-        cudnnVersion = null;
-        filename = "TensorRT-8.6.1.6.Ubuntu-20.04.aarch64-gnu.cuda-12.0.tar.gz";
-        hash = "sha256-Lc4+v/yBr17VlecCSFMLUDlXMTYV68MGExwnUjGme5E=";
-      }
-    ];
-    # x86_64
-    linux-x86_64 = [
-      {
-        version = "8.0.3.4";
-        minCudaVersion = "10.2";
-        maxCudaVersion = "10.2";
-        cudnnVersion = "8.2";
-        filename = "TensorRT-8.0.3.4.Linux.x86_64-gnu.cuda-10.2.cudnn8.2.tar.gz";
-        hash = "sha256-LxcXgwe1OCRfwDsEsNLIkeNsOcx3KuF5Sj+g2dY6WD0=";
-      }
-      {
-        version = "8.0.3.4";
-        minCudaVersion = "11.0";
-        maxCudaVersion = "11.3";
-        cudnnVersion = "8.2";
-        filename = "TensorRT-8.0.3.4.Linux.x86_64-gnu.cuda-11.3.cudnn8.2.tar.gz";
-        hash = "sha256-MXdDUCT/SqWm26jB7QarEcwOG/O7cS36Y6Q0IvQTE/M=";
-      }
-      {
-        version = "8.2.5.1";
-        minCudaVersion = "10.2";
-        maxCudaVersion = "10.2";
-        cudnnVersion = "8.2";
-        filename = "TensorRT-8.2.5.1.Linux.x86_64-gnu.cuda-10.2.cudnn8.2.tar.gz";
-        hash = "sha256-XV2Bf2LH8OM2GEMjV80MDweb1hSVF/wFUcaW3KP2m8Q=";
-      }
-      {
-        # The docs claim this supports through 11.5 despite the file name indicating 11.4.
-        version = "8.2.5.1";
-        minCudaVersion = "11.0";
-        maxCudaVersion = "11.5";
-        cudnnVersion = "8.2";
-        filename = "TensorRT-8.2.5.1.Linux.x86_64-gnu.cuda-11.4.cudnn8.2.tar.gz";
-        hash = "sha256-LcNpYvDiT7AavqzK1MRlijo2qDN7jznigeS77US713E=";
-      }
-      {
-        version = "8.4.3.1";
-        minCudaVersion = "10.2";
-        maxCudaVersion = "10.2";
-        cudnnVersion = "8.4";
-        filename = "TensorRT-8.4.3.1.Linux.x86_64-gnu.cuda-10.2.cudnn8.4.tar.gz";
-        hash = "sha256-2c3Zzt93FBWWQtrSIvpbzzS6BT9s0NzALzdwXGLOZEU=";
-      }
-      {
-        # The docs claim this supports through 11.7 despite the file name indicating 11.6.
-        version = "8.4.3.1";
-        minCudaVersion = "11.0";
-        maxCudaVersion = "11.7";
-        cudnnVersion = "8.4";
-        filename = "TensorRT-8.4.3.1.Linux.x86_64-gnu.cuda-11.6.cudnn8.4.tar.gz";
-        hash = "sha256-jXwghcFjncxzh1BIwjWYqFJs4wiRNoduMdkCWOSeT2E=";
-      }
-      {
-        version = "8.5.3.1";
-        minCudaVersion = "10.2";
-        maxCudaVersion = "10.2";
-        cudnnVersion = "8.6";
-        filename = "TensorRT-8.5.3.1.Linux.x86_64-gnu.cuda-10.2.cudnn8.6.tar.gz";
-        hash = "sha256-WCt6yfOmFbrjqdYCj6AE2+s2uFpISwk6urP+2I0BnGQ=";
-      }
-      {
-        version = "8.5.3.1";
-        minCudaVersion = "11.0";
-        maxCudaVersion = "11.8";
-        cudnnVersion = "8.6";
-        filename = "TensorRT-8.5.3.1.Linux.x86_64-gnu.cuda-11.8.cudnn8.6.tar.gz";
-        hash = "sha256-BNeuOYvPTUAfGxI0DVsNrX6Z/FAB28+SE0ptuGu7YDY=";
-      }
-      {
-        version = "8.6.1.6";
-        minCudaVersion = "11.0";
-        maxCudaVersion = "11.8";
-        cudnnVersion = "8.9";
-        filename = "TensorRT-8.6.1.6.Linux.x86_64-gnu.cuda-11.8.tar.gz";
-        hash = "sha256-Fb/mBT1F/uxF7McSOpEGB2sLQ/oENfJC2J3KB3gzd1k=";
-      }
-      {
-        version = "8.6.1.6";
-        minCudaVersion = "12.0";
-        maxCudaVersion = "12.1";
-        cudnnVersion = "8.9";
-        filename = "TensorRT-8.6.1.6.Linux.x86_64-gnu.cuda-12.0.tar.gz";
-        hash = "sha256-D4FXpfxTKZQ7M4uJNZE3M1CvqQyoEjnNrddYDNHrolQ=";
-      }
-    ];
-  };
-}
diff --git a/pkgs/development/cuda-modules/tensorrt/shims.nix b/pkgs/development/cuda-modules/tensorrt/shims.nix
deleted file mode 100644
index 8be3e7988bb3..000000000000
--- a/pkgs/development/cuda-modules/tensorrt/shims.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-# Shims to mimic the shape of ../modules/generic/manifests/{feature,redistrib}/release.nix
-{package, redistArch}:
-{
-  featureRelease.${redistArch}.outputs = {
-    bin = true;
-    lib = true;
-    static = true;
-    dev = true;
-    sample = true;
-    python = true;
-  };
-  redistribRelease = {
-    name = "TensorRT: a high-performance deep learning interface";
-    inherit (package) version;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60b5802a02a5..7bb6251b371a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7332,26 +7332,32 @@ with pkgs;
 
   snooze = callPackage ../tools/system/snooze { };
 
-  cudaPackages_10_0 = callPackage ./cuda-packages.nix { cudaVersion = "10.0"; };
-  cudaPackages_10_1 = callPackage ./cuda-packages.nix { cudaVersion = "10.1"; };
-  cudaPackages_10_2 = callPackage ./cuda-packages.nix { cudaVersion = "10.2"; };
-  cudaPackages_10 = recurseIntoAttrs cudaPackages_10_2;
+  inherit (callPackage ./cuda-packages.nix {})
+    # CUDA Packages 10.x
+    cudaPackages_10_0
+    cudaPackages_10_1
+    cudaPackages_10_2
+
+    # CUDA Packages 11.x
+    cudaPackages_11_0
+    cudaPackages_11_1
+    cudaPackages_11_2
+    cudaPackages_11_3
+    cudaPackages_11_4
+    cudaPackages_11_5
+    cudaPackages_11_6
+    cudaPackages_11_7
+    cudaPackages_11_8
+
+    # CUDA Packages 12.x
+    cudaPackages_12_0
+    cudaPackages_12_1
+    cudaPackages_12_2
+    cudaPackages_12_3
+  ;
 
-  cudaPackages_11_0 = callPackage ./cuda-packages.nix { cudaVersion = "11.0"; };
-  cudaPackages_11_1 = callPackage ./cuda-packages.nix { cudaVersion = "11.1"; };
-  cudaPackages_11_2 = callPackage ./cuda-packages.nix { cudaVersion = "11.2"; };
-  cudaPackages_11_3 = callPackage ./cuda-packages.nix { cudaVersion = "11.3"; };
-  cudaPackages_11_4 = callPackage ./cuda-packages.nix { cudaVersion = "11.4"; };
-  cudaPackages_11_5 = callPackage ./cuda-packages.nix { cudaVersion = "11.5"; };
-  cudaPackages_11_6 = callPackage ./cuda-packages.nix { cudaVersion = "11.6"; };
-  cudaPackages_11_7 = callPackage ./cuda-packages.nix { cudaVersion = "11.7"; };
-  cudaPackages_11_8 = callPackage ./cuda-packages.nix { cudaVersion = "11.8"; };
+  cudaPackages_10 = recurseIntoAttrs cudaPackages_10_2;
   cudaPackages_11 = recurseIntoAttrs cudaPackages_11_8;
-
-  cudaPackages_12_0 = callPackage ./cuda-packages.nix { cudaVersion = "12.0"; };
-  cudaPackages_12_1 = callPackage ./cuda-packages.nix { cudaVersion = "12.1"; };
-  cudaPackages_12_2 = callPackage ./cuda-packages.nix { cudaVersion = "12.2"; };
-  cudaPackages_12_3 = callPackage ./cuda-packages.nix { cudaVersion = "12.3"; };
   cudaPackages_12 = recurseIntoAttrs cudaPackages_12_0;
 
   # Use the older cudaPackages for tensorflow and jax, as determined by cudnn
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 25b80051028c..7f85829e84cb 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -21,214 +21,292 @@
 #
 # I've (@connorbaker) attempted to do that, though I'm unsure of how this will interact with overrides.
 {
-  callPackage,
-  cudaVersion,
   lib,
   hostPlatform,
-  newScope,
   pkgs,
+  makeScopeWithSplicing',
+  generateSplicesForMkScope,
   __attrsFailEvaluation ? true,
 }:
 let
   inherit (lib)
     attrsets
-    fixedPoints
+    lists
     modules
-    options
     strings
     trivial
-    types
     versions
     ;
-  # Utility function
-  # nullableOr : Optional a -> a -> a
-  nullableOr = nullable: default: if nullable != null then nullable else default;
 
-  evaluatedModules = modules.evalModules {
-    modules = [
-      {
-        options.cudaVersion = options.mkOption {
-          description = "The version of CUDA to use.";
-          type = types.str;
-        };
-        config = {
-          inherit cudaVersion;
-        };
-      }
-      ../development/cuda-modules/modules
+  inherit
+    (modules.evalModules {
+      modules = [
+        {
+          inherit (pkgs.config) cudaSupport;
+          cudaCapabilities = pkgs.config.cudaCapabilities or [ ];
+          cudaForwardCompat = pkgs.config.cudaForwardCompat or true;
+        }
+        ../development/cuda-modules/modules
+      ];
+    })
+    config
+    ;
+
+  mkVersionedPackageName =
+    name: version:
+    strings.concatStringsSep "_" [
+      name
+      (strings.replaceStrings [ "." ] [ "_" ] (versions.majorMinor version))
     ];
-  };
 
-  genericManifestBuilderFn =
-    {
-      callPackage,
-      pname,
-      redistName,
-      manifests,
-      libPath ? null,
-      overrideAttrsFns ? [ ],
-    }:
+  makeCudaPackages =
+    cudaVersion: final:
     let
-      drv = callPackage ../development/cuda-modules/generic-builders/manifest.nix {
-        inherit
-          pname
-          redistName
-          manifests
-          libPath
-          ;
-      };
-    in
-    builtins.foldl' (drv: overrideAttrsFn: drv.overrideAttrs overrideAttrsFn) drv overrideAttrsFns;
+      # NOTE: Use of `final.callPackage` for `callPackageOnAttrs` doesn't run the risk of infinite recursion,
+      # as the `final` argument is not used to compute the attribute names.
+      callPackageOnAttrs = attrsets.mapAttrs (_: value: final.callPackage value { });
 
-  # Backbone
-  gpus = builtins.import ../development/cuda-modules/gpus.nix;
-  nvccCompatibilities = builtins.import ../development/cuda-modules/nvcc-compatibilities.nix;
-  flags = callPackage ../development/cuda-modules/flags.nix { inherit cudaVersion gpus; };
-  passthruFunction =
-    (
-      final:
-      {
-        inherit cudaVersion lib pkgs;
+      # Flags used to enable different features of cudaPackages -- we cannot use final.callPackage
+      # because we use `flags` to determine the presence of certain packages, which would cause
+      # infinite recursion.
+      flags = builtins.import ../development/cuda-modules/flags.nix {
         inherit
-          gpus
-          nvccCompatibilities
-          flags
-          evaluatedModules
+          pkgs
+          lib
+          config
+          cudaVersion
+          hostPlatform
           ;
-        cudaMajorVersion = versions.major cudaVersion;
-        cudaMajorMinorVersion = versions.majorMinor cudaVersion;
-        # cudaVersionOlder : Version -> Boolean
-        cudaVersionOlder = strings.versionOlder cudaVersion;
-        # cudaVersionAtLeast : Version -> Boolean
-        cudaVersionAtLeast = strings.versionAtLeast cudaVersion;
+      };
 
-        # Maintain a reference to the final cudaPackages.
-        # Without this, if we use `final.callPackage` and a package accepts `cudaPackages` as an argument,
-        # it's provided with `cudaPackages` from the top-level scope, which is not what we want. We want to
-        # provide the `cudaPackages` from the final scope -- that is, the *current* scope.
-        cudaPackages = final;
+      # Fixed-length cudaVersion strings
+      cudaMajorVersion = versions.major cudaVersion;
+      cudaMajorMinorVersion = versions.majorMinor cudaVersion;
 
-        # TODO(@connorbaker): `cudaFlags` is an alias for `flags` which should be removed in the future.
-        cudaFlags = flags;
+      # cudaVersionOlder : Version -> Boolean
+      cudaVersionOlder = strings.versionOlder cudaVersion;
+      # cudaVersionAtLeast : Version -> Boolean
+      cudaVersionAtLeast = strings.versionAtLeast cudaVersion;
 
-        # Exposed as cudaPackages.backendStdenv.
-        # This is what nvcc uses as a backend,
-        # and it has to be an officially supported one (e.g. gcc11 for cuda11).
-        #
-        # It, however, propagates current stdenv's libstdc++ to avoid "GLIBCXX_* not found errors"
-        # when linked with other C++ libraries.
-        # E.g. for cudaPackages_11_8 we use gcc11 with gcc12's libstdc++
-        # Cf. https://github.com/NixOS/nixpkgs/pull/218265 for context
-        backendStdenv = final.callPackage ../development/cuda-modules/backend-stdenv.nix { };
+      genericManifestBuilderFn =
+        {
+          pname,
+          redistName,
+          manifests,
+          generalFixupFn ? { },
+          indexedFixupFn ? { },
+          libPath ? null,
+        }:
+        trivial.pipe ../development/cuda-modules/generic-builders/manifest.nix [
+          (
+            path:
+            final.callPackage path {
+              inherit
+                pname
+                redistName
+                manifests
+                libPath
+                ;
+            }
+          )
+          (drv: drv.overrideAttrs generalFixupFn)
+          (drv: drv.overrideAttrs (indexedFixupFn.${pname} or { }))
+        ];
 
-        # Loose packages
-        cudatoolkit = final.callPackage ../development/cuda-modules/cudatoolkit { };
-        saxpy = final.callPackage ../development/cuda-modules/saxpy { };
-        nccl = final.callPackage ../development/cuda-modules/nccl { };
-        nccl-tests = final.callPackage ../development/cuda-modules/nccl-tests { };
-      }
-      # Setup hooks
-      // builtins.import ../development/cuda-modules/setup-hooks { inherit (final) callPackage; }
-      # Redistributable packages
-      // (
-        let
-          redistName = "cuda";
-          inherit (evaluatedModules.config.${redistName}) manifests;
+      genericMultiplexBuilderFn =
+        pname:
+        (builtins.import ../development/cuda-modules/generic-builders/multiplex.nix {
+          inherit (final) callPackage;
+          inherit
+            cudaVersion
+            mkVersionedPackageName
+            hostPlatform
+            lib
+            config
+            flags
+            pname
+            ;
+        });
+    in
+    # Basic things callPackage should have available
+    {
+      inherit lib pkgs;
+      inherit config cudaVersion flags;
+      inherit cudaVersionAtLeast cudaVersionOlder;
+      inherit cudaMajorVersion cudaMajorMinorVersion;
 
-          # NOTE: The attribute values need to be callPackage'd before being used.
-          fixupFns = builtins.import ../development/cuda-modules/cuda/fixups.nix;
-          # NOTE: fixupFn is good to go as-is.
-          metaFixupFn = builtins.import ../development/cuda-modules/cuda/meta-fixup.nix {
-            inherit lib manifests nullableOr;
-          };
+      # TODO(@connorbaker): `cudaFlags` is an alias for `flags` which should be removed in the future.
+      cudaFlags = flags;
 
-          # Builder function which builds a single redist package for a given platform.
-          # buildRedistPackage : PackageName -> Derivation
-          buildRedistPackage =
-            pname:
-            genericManifestBuilderFn {
-              inherit (final) callPackage;
-              inherit manifests pname redistName;
-              overrideAttrsFns = [
-                metaFixupFn
-              ] ++ lib.optionals (builtins.hasAttr pname fixupFns) [ (final.callPackage fixupFns.${pname} { }) ];
+      # Maintain a reference to the final cudaPackages.
+      # Without this, if we use `final.callPackage` and a package accepts `cudaPackages` as an argument,
+      # it's provided with `cudaPackages` from the top-level scope, which is not what we want. We want to
+      # provide the `cudaPackages` from the final scope -- that is, the *current* scope.
+      cudaPackages = final;
+    }
+    # Loose packages
+    // {
+      cudatoolkit = final.callPackage ../development/cuda-modules/cudatoolkit { };
+      saxpy = final.callPackage ../development/cuda-modules/saxpy { };
+      nccl = final.callPackage ../development/cuda-modules/nccl { };
+      nccl-tests = final.callPackage ../development/cuda-modules/nccl-tests { };
+      # Exposed as cudaPackages.backendStdenv.
+      # This is what nvcc uses as a backend,
+      # and it has to be an officially supported one (e.g. gcc11 for cuda11).
+      #
+      # It, however, propagates current stdenv's libstdc++ to avoid "GLIBCXX_* not found errors"
+      # when linked with other C++ libraries.
+      # E.g. for cudaPackages_11_8 we use gcc11 with gcc12's libstdc++
+      # Cf. https://github.com/NixOS/nixpkgs/pull/218265 for context
+      backendStdenv = final.callPackage ../development/cuda-modules/backend-stdenv.nix { };
+    }
+    # Setup hooks
+    // callPackageOnAttrs (builtins.import ../development/cuda-modules/setup-hooks)
+    # Redistributable packages
+    // (
+      let
+        redistName = "cuda";
+        inherit (config.${redistName}) fixupFns;
+        manifests =
+          let
+            default = {
+              redistrib = { };
+              feature = { };
             };
+          in
+          config.${redistName}.manifests.${cudaVersion} or default;
+        generalFixupFn = final.callPackage fixupFns.generalFixupFn { inherit manifests; };
+        indexedFixupFn = callPackageOnAttrs (builtins.import fixupFns.indexedFixupFn);
+        buildRedistPackage =
+          pname:
+          genericManifestBuilderFn {
+            inherit
+              manifests
+              pname
+              redistName
+              generalFixupFn
+              indexedFixupFn
+              ;
+          };
+        redistPackages = trivial.pipe manifests.feature [
+          # Get all the package names
+          builtins.attrNames
+          # Build the redist packages
+          (trivial.flip attrsets.genAttrs buildRedistPackage)
+        ];
+      in
+      redistPackages
+    )
+    # CuTensor
+    // (
+      let
+        # A release is supported if it has a libPath that matches our CUDA version for our platform.
+        # LibPath are not constant across the same release -- one platform may support fewer
+        # CUDA versions than another.
+        # redistArch :: Optional String
+        redistArch = flags.getRedistArch hostPlatform.system;
+        redistName = "cutensor";
+        pname = "libcutensor";
+        inherit (config.${redistName}) fixupFns;
+        # Our cudaVersion tells us which version of CUDA we're building against.
+        # The subdirectories in lib/ tell us which versions of CUDA are supported.
+        # Typically the names will look like this:
+        #
+        # - 10.2
+        # - 11
+        # - 11.0
+        # - 12
+        # libPath :: String
+        libPath = if cudaVersion == "10.2" then cudaVersion else cudaMajorVersion;
+        # Our build for cutensor is actually multiplexed -- we build a cutensor package for each
+        # version of CUDA that cutensor supports.
+        # We do this by filtering out the leaves of the manifest tree which don't contain the libPath we want.
+        # manifests :: { ${version} = { redistrib, feature }; }
+        manifests =
+          attrsets.filterAttrs
+            (
+              _version: manifests:
+              lists.all trivial.id [
+                # Platform must be supported
+                (redistArch != null)
+                (
+                  attrsets.attrByPath
+                    [
+                      pname
+                      redistArch
+                    ]
+                    null
+                    manifests.feature != null
+                )
+              ]
+            )
+            config.${redistName}.manifests;
 
-          redistPackages = trivial.pipe manifests.feature [
-            # Get all the package names
-            builtins.attrNames
-            # Build the redist packages
-            (trivial.flip attrsets.genAttrs buildRedistPackage)
-          ];
-        in
-        redistPackages
-      )
-      # CUDNN
-      // (builtins.import ../development/cuda-modules/generic-builders/multiplex.nix {
-        inherit (final) callPackage;
-        inherit
-          cudaVersion
-          flags
-          mkVersionedPackageName
-          hostPlatform
-          lib
-          evaluatedModules
-          ;
-        pname = "cudnn";
-        shimsFn = ../development/cuda-modules/cudnn/shims.nix;
-        fixupFn = ../development/cuda-modules/cudnn/fixup.nix;
-      })
-    );
-
-  mkVersionedPackageName =
-    name: version:
-    strings.concatStringsSep "_" [
-      name
-      (strings.replaceStrings [ "." ] [ "_" ] (versions.majorMinor version))
-    ];
-
-  composedExtension =
-    fixedPoints.composeManyExtensions
-      [
-        # (callPackage ../development/cuda-modules/cutensor/extension.nix {
-        #   inherit cudaVersion flags mkVersionedPackageName;
-        # })
-        # (callPackage ../development/cuda-modules/generic-builders/multiplex.nix {
-        #   inherit cudaVersion flags mkVersionedPackageName;
-        #   pname = "tensorrt";
-        #   releasesModule = ../development/cuda-modules/tensorrt/releases.nix;
-        #   shimsFn = ../development/cuda-modules/tensorrt/shims.nix;
-        #   fixupFn = ../development/cuda-modules/tensorrt/fixup.nix;
-        # })
-        # (callPackage ../test/cuda/cuda-samples/extension.nix { inherit cudaVersion; })
-        # (callPackage ../test/cuda/cuda-library-samples/extension.nix { })
-      ];
-
-  # cudaPackages = customisation.makeScope newScope (
-  #   fixedPoints.extends composedExtension passthruFunction
-  # );
+        generalFixupFn = final.callPackage fixupFns.generalFixupFn { };
 
-  cudaPackages = pkgs.makeScopeWithSplicing' {
-    otherSplices = pkgs.generateSplicesForMkScope "cudaPackages";
-    f = fixedPoints.extends composedExtension passthruFunction;
-    # f = final: {
-    #   # Recursive reference to the initial cudaPackages' cudaVersion.
-    #   inherit (config.cudaPackages) cudaVersion;
-    #   gpus = builtins.import ../gpus.nix;
-    #   nvccCompatibilities = builtins.import ../nvcc-compatibilities.nix;
-    #   cudaMajorVersion = versions.major final.cudaVersion;
-    #   cudaMajorMinorVersion = versions.majorMinor final.cudaVersion;
-    #   # flags = final.callPackage ../flags.nix { };
-    #   # Exposed as cudaPackages.backendStdenv.
-    #   # This is what nvcc uses as a backend,
-    #   # and it has to be an officially supported one (e.g. gcc11 for cuda11).
-    #   #
-    #   # It, however, propagates current stdenv's libstdc++ to avoid "GLIBCXX_* not found errors"
-    #   # when linked with other C++ libraries.
-    #   # E.g. for cudaPackages_11_8 we use gcc11 with gcc12's libstdc++
-    #   # Cf. https://github.com/NixOS/nixpkgs/pull/218265 for context
-    #   backendStdenv = final.callPackage ../backend-stdenv.nix { };
-    # };
-  };
+        redistPackages =
+          attrsets.mapAttrs'
+            (version: manifests: {
+              name = mkVersionedPackageName pname version;
+              value = genericManifestBuilderFn {
+                inherit
+                  manifests
+                  pname
+                  redistName
+                  generalFixupFn
+                  libPath
+                  ;
+              };
+            })
+            manifests;
+      in
+      redistPackages
+      // attrsets.optionalAttrs (redistPackages != { }) {
+        ${pname} =
+          let
+            # Get the newest version in our pruned manifests.
+            nameOfNewest = trivial.pipe manifests [
+              # Get all the versions
+              builtins.attrNames
+              # Sort in descending order
+              (lists.sort (trivial.flip strings.versionOlder))
+              # Get the first element
+              builtins.head
+              # Get the name of the newest version
+              (mkVersionedPackageName pname)
+            ];
+          in
+          redistPackages.${nameOfNewest};
+      }
+    )
+    # CUDNN
+    // (genericMultiplexBuilderFn "cudnn")
+    # TensorRT
+    // (genericMultiplexBuilderFn "tensorrt");
 in
-cudaPackages // { inherit __attrsFailEvaluation; }
+trivial.pipe config.versions [
+  (builtins.map (
+    cudaVersion: {
+      name = mkVersionedPackageName "cudaPackages" cudaVersion;
+      value =
+        lib.recurseIntoAttrs (
+          makeScopeWithSplicing' {
+            otherSplices = generateSplicesForMkScope "cudaPackages";
+            f = makeCudaPackages cudaVersion;
+          }
+        )
+        // {
+          inherit __attrsFailEvaluation;
+        };
+    }
+  ))
+  builtins.listToAttrs
+]
+
+# TODO(@connorbaker): migrate tests away from extensions.
+#   composedExtension =
+#     fixedPoints.composeManyExtensions
+#       [
+#         # (callPackage ../test/cuda/cuda-samples/extension.nix { inherit cudaVersion; })
+#         # (callPackage ../test/cuda/cuda-library-samples/extension.nix { })
+#       ];
