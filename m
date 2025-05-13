From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] cudaPackages: reconstruct from _cuda.db
Date: Tue, 13 May 2025 12:01:45 +0000
Message-ID: <406740.patch.94d1959f333f@nixpkgs.nixlore.dev>
In-Reply-To: <406740@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740/commits/94d1959f333f6ac007a0d5aeb5d3c289c69a52ff
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping pre-manifest (< 11.4) cudaPackages as unsupported,
but will recover them falling back to the run-file for the backport

Move cudaPackages.backendStdenv's passthruExtra to _cuda/lib/flags.nix
to ensure flags do not depend on the current scope but only on parent.

Includes many review suggestions from:

Co-authored-by: Connor Baker <connor.baker@tweag.io>
---
 .../cuda-modules/_cuda/fixups/cudnn.nix       |  16 --
 .../cuda-modules/_cuda/fixups/tensorrt.nix    |  42 +--
 .../cuda-modules/cuda/extension.nix           |  80 ------
 .../cuda-modules/cusparselt/extension.nix     |  96 -------
 .../cuda-modules/cutensor/extension.nix       | 135 ---------
 .../generic-builders/manifest.nix             | 100 ++-----
 .../cuda-modules/packages/backendStdenv.nix   | 129 +--------
 pkgs/test/cuda/default.nix                    |   4 -
 pkgs/top-level/all-packages.nix               |   4 -
 pkgs/top-level/cuda-packages.nix              | 271 +++++++++---------
 10 files changed, 172 insertions(+), 705 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/cuda/extension.nix
 delete mode 100644 pkgs/development/cuda-modules/cusparselt/extension.nix
 delete mode 100644 pkgs/development/cuda-modules/cutensor/extension.nix

diff --git a/pkgs/development/cuda-modules/_cuda/fixups/cudnn.nix b/pkgs/development/cuda-modules/_cuda/fixups/cudnn.nix
index 489142ba2d47..8f5100c51a74 100644
--- a/pkgs/development/cuda-modules/_cuda/fixups/cudnn.nix
+++ b/pkgs/development/cuda-modules/_cuda/fixups/cudnn.nix
@@ -17,22 +17,6 @@ let
     ;
 in
 finalAttrs: prevAttrs: {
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
   buildInputs =
     prevAttrs.buildInputs or [ ]
     ++ [ zlib ]
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix b/pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix
index 2b73e8c2d4be..a69369880503 100644
--- a/pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix
+++ b/pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix
@@ -1,11 +1,11 @@
 {
   _cuda,
+  cudaAtLeast,
   cudaOlder,
   cudaPackages,
   cudaMajorMinorVersion,
   lib,
   patchelf,
-  requireFile,
   stdenv,
 }:
 let
@@ -23,16 +23,18 @@ let
     aarch64-linux = "aarch64-linux-gnu";
   };
 in
-finalAttrs: prevAttrs: {
+finalAttrs: prevAttrs:
+let
+  constraints = _cuda.db.archive.sha256.${finalAttrs.src.hash or ""}.extraConstraints or { };
+in
+{
   # Useful for inspecting why something went wrong.
   brokenConditions =
     let
-      cudaTooOld = cudaOlder finalAttrs.passthru.featureRelease.minCudaVersion;
-      cudaTooNew =
-        (finalAttrs.passthru.featureRelease.maxCudaVersion != null)
-        && strings.versionOlder finalAttrs.passthru.featureRelease.maxCudaVersion cudaMajorMinorVersion;
-      cudnnVersionIsSpecified = finalAttrs.passthru.featureRelease.cudnnVersion != null;
-      cudnnVersionSpecified = versions.majorMinor finalAttrs.passthru.featureRelease.cudnnVersion;
+      cudaTooOld = constraints ? cuda.">=" && !(cudaAtLeast constraints.cuda.">=");
+      cudaTooNew = constraints ? cuda."<" && !(cudaOlder constraints.cuda."<");
+      cudnnVersionIsSpecified = constraints.cudnn.">=" or null != null;
+      cudnnVersionSpecified = versions.majorMinor constraints.cudnn.">=" or null;
       cudnnVersionProvided = versions.majorMinor finalAttrs.passthru.cudnn.version;
       cudnnTooOld =
         cudnnVersionIsSpecified && (strings.versionOlder cudnnVersionProvided cudnnVersionSpecified);
@@ -47,21 +49,6 @@ finalAttrs: prevAttrs: {
       "CUDNN version is too new" = cudnnTooNew;
     };
 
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
   # We need to look inside the extracted output to get the files we need.
   sourceRoot = "TensorRT-${finalAttrs.version}";
 
@@ -103,20 +90,15 @@ finalAttrs: prevAttrs: {
     # unless it is not available, in which case the default cudnn derivation will be used.
     cudnn =
       let
-        desiredName = _cuda.lib.mkVersionedName "cudnn" (
-          lib.versions.majorMinor finalAttrs.passthru.featureRelease.cudnnVersion
-        );
+        desiredName = _cuda.lib.mkVersionedName "cudnn" constraints."cudnn".">=" or "";
       in
-      if finalAttrs.passthru.featureRelease.cudnnVersion == null || (cudaPackages ? desiredName) then
+      if constraints."cudnn".">=" or null == null || (cudaPackages ? desiredName) then
         cudaPackages.cudnn
       else
         cudaPackages.${desiredName};
   };
 
   meta = prevAttrs.meta or { } // {
-    badPlatforms =
-      prevAttrs.meta.badPlatforms or [ ]
-      ++ lib.optionals (targetArch == "unsupported") [ hostPlatform.system ];
     homepage = "https://developer.nvidia.com/tensorrt";
     maintainers = prevAttrs.meta.maintainers or [ ] ++ [ maintainers.aidalgol ];
     teams = prevAttrs.meta.teams or [ ];
diff --git a/pkgs/development/cuda-modules/cuda/extension.nix b/pkgs/development/cuda-modules/cuda/extension.nix
deleted file mode 100644
index c46c39dcea2d..000000000000
--- a/pkgs/development/cuda-modules/cuda/extension.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{ cudaMajorMinorVersion, lib }:
-let
-  inherit (lib) attrsets modules trivial;
-  redistName = "cuda";
-
-  # Manifest files for CUDA redistributables (aka redist). These can be found at
-  # https://developer.download.nvidia.com/compute/cuda/redist/
-  # Maps a cuda version to the specific version of the manifest.
-  cudaVersionMap = {
-    "11.4" = "11.4.4";
-    "11.5" = "11.5.2";
-    "11.6" = "11.6.2";
-    "11.7" = "11.7.1";
-    "11.8" = "11.8.0";
-    "12.0" = "12.0.1";
-    "12.1" = "12.1.1";
-    "12.2" = "12.2.2";
-    "12.3" = "12.3.2";
-    "12.4" = "12.4.1";
-    "12.5" = "12.5.1";
-    "12.6" = "12.6.3";
-    "12.8" = "12.8.1";
-  };
-
-  # Check if the current CUDA version is supported.
-  cudaVersionMappingExists = builtins.hasAttr cudaMajorMinorVersion cudaVersionMap;
-
-  # fullCudaVersion : String
-  fullCudaVersion = cudaVersionMap.${cudaMajorMinorVersion};
-
-  evaluatedModules = modules.evalModules {
-    modules = [
-      ../modules
-      # We need to nest the manifests in a config.cuda.manifests attribute so the
-      # module system can evaluate them.
-      {
-        cuda.manifests = {
-          redistrib = trivial.importJSON (./manifests + "/redistrib_${fullCudaVersion}.json");
-          feature = trivial.importJSON (./manifests + "/feature_${fullCudaVersion}.json");
-        };
-      }
-    ];
-  };
-
-  # Generally we prefer to do things involving getting attribute names with feature_manifest instead
-  # of redistrib_manifest because the feature manifest will have *only* the redist system
-  # names as the keys, whereas the redistrib manifest will also have things like version, name, license,
-  # and license_path.
-  featureManifest = evaluatedModules.config.cuda.manifests.feature;
-  redistribManifest = evaluatedModules.config.cuda.manifests.redistrib;
-
-  # Builder function which builds a single redist package for a given platform.
-  # buildRedistPackage : callPackage -> PackageName -> Derivation
-  buildRedistPackage =
-    callPackage: pname:
-    callPackage ../generic-builders/manifest.nix {
-      inherit pname redistName;
-      # We pass the whole release to the builder because it has logic to handle
-      # the case we're trying to build on an unsupported platform.
-      redistribRelease = redistribManifest.${pname};
-      featureRelease = featureManifest.${pname};
-    };
-
-  # Build all the redist packages given final and prev.
-  redistPackages =
-    final: _prev:
-    # Wrap the whole thing in an optionalAttrs so we can return an empty set if the CUDA version
-    # is not supported.
-    # NOTE: We cannot include the call to optionalAttrs *in* the pipe as we would strictly evaluate the
-    # attrNames before we check if the CUDA version is supported.
-    attrsets.optionalAttrs cudaVersionMappingExists (
-      trivial.pipe featureManifest [
-        # Get all the package names
-        builtins.attrNames
-        # Build the redist packages
-        (trivial.flip attrsets.genAttrs (buildRedistPackage final.callPackage))
-      ]
-    );
-in
-redistPackages
diff --git a/pkgs/development/cuda-modules/cusparselt/extension.nix b/pkgs/development/cuda-modules/cusparselt/extension.nix
deleted file mode 100644
index f53405e3d099..000000000000
--- a/pkgs/development/cuda-modules/cusparselt/extension.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-# Support matrix can be found at
-# https://docs.nvidia.com/deeplearning/cudnn/archives/cudnn-880/support-matrix/index.html
-{
-  cudaLib,
-  lib,
-  redistSystem,
-}:
-let
-  inherit (lib)
-    attrsets
-    lists
-    modules
-    trivial
-    ;
-
-  redistName = "cusparselt";
-  pname = "libcusparse_lt";
-
-  cusparseltVersions = [
-    "0.7.1"
-  ];
-
-  # Manifests :: { redistrib, feature }
-
-  # Each release of cusparselt gets mapped to an evaluated module for that release.
-  # From there, we can get the min/max CUDA versions supported by that release.
-  # listOfManifests :: List Manifests
-  listOfManifests =
-    let
-      configEvaluator =
-        fullCusparseltVersion:
-        modules.evalModules {
-          modules = [
-            ../modules
-            # We need to nest the manifests in a config.cusparselt.manifests attribute so the
-            # module system can evaluate them.
-            {
-              cusparselt.manifests = {
-                redistrib = trivial.importJSON (./manifests + "/redistrib_${fullCusparseltVersion}.json");
-                feature = trivial.importJSON (./manifests + "/feature_${fullCusparseltVersion}.json");
-              };
-            }
-          ];
-        };
-      # Un-nest the manifests attribute set.
-      releaseGrabber = evaluatedModules: evaluatedModules.config.cusparselt.manifests;
-    in
-    lists.map (trivial.flip trivial.pipe [
-      configEvaluator
-      releaseGrabber
-    ]) cusparseltVersions;
-
-  # platformIsSupported :: Manifests -> Boolean
-  platformIsSupported =
-    { feature, redistrib, ... }:
-    (attrsets.attrByPath [
-      pname
-      redistSystem
-    ] null feature) != null;
-
-  # TODO(@connorbaker): With an auxiliary file keeping track of the CUDA versions each release supports,
-  # we could filter out releases that don't support our CUDA version.
-  # However, we don't have that currently, so we make a best-effort to try to build TensorRT with whatever
-  # libPath corresponds to our CUDA version.
-  # supportedManifests :: List Manifests
-  supportedManifests = builtins.filter platformIsSupported listOfManifests;
-
-  # Compute versioned attribute name to be used in this package set
-  # Patch version changes should not break the build, so we only use major and minor
-  # computeName :: RedistribRelease -> String
-  computeName =
-    { version, ... }: cudaLib.mkVersionedName redistName (lib.versions.majorMinor version);
-in
-final: _:
-let
-  # buildCusparseltPackage :: Manifests -> AttrSet Derivation
-  buildCusparseltPackage =
-    { redistrib, feature }:
-    let
-      drv = final.callPackage ../generic-builders/manifest.nix {
-        inherit pname redistName;
-        redistribRelease = redistrib.${pname};
-        featureRelease = feature.${pname};
-      };
-    in
-    attrsets.nameValuePair (computeName redistrib.${pname}) drv;
-
-  extension =
-    let
-      nameOfNewest = computeName (lists.last supportedManifests).redistrib.${pname};
-      drvs = builtins.listToAttrs (lists.map buildCusparseltPackage supportedManifests);
-      containsDefault = attrsets.optionalAttrs (drvs != { }) { cusparselt = drvs.${nameOfNewest}; };
-    in
-    drvs // containsDefault;
-in
-extension
diff --git a/pkgs/development/cuda-modules/cutensor/extension.nix b/pkgs/development/cuda-modules/cutensor/extension.nix
deleted file mode 100644
index 57de518aa7ac..000000000000
--- a/pkgs/development/cuda-modules/cutensor/extension.nix
+++ /dev/null
@@ -1,135 +0,0 @@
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
-  cudaLib,
-  cudaMajorMinorVersion,
-  lib,
-  redistSystem,
-}:
-let
-  inherit (lib)
-    attrsets
-    lists
-    modules
-    versions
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
-    "2.0.2"
-    "2.1.0"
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
-    lists.map (trivial.flip trivial.pipe [
-      configEvaluator
-      releaseGrabber
-    ]) cutensorVersions;
-
-  # Our cudaMajorMinorVersion tells us which version of CUDA we're building against.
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
-      cudaMajorVersion = versions.major cudaMajorMinorVersion;
-    in
-    if cudaMajorMinorVersion == "10.2" then cudaMajorMinorVersion else cudaMajorVersion;
-
-  # A release is supported if it has a libPath that matches our CUDA version for our platform.
-  # LibPath are not constant across the same release -- one platform may support fewer
-  # CUDA versions than another.
-  # platformIsSupported :: Manifests -> Boolean
-  platformIsSupported =
-    { feature, redistrib, ... }:
-    (attrsets.attrByPath [
-      pname
-      redistSystem
-    ] null feature) != null;
-
-  # TODO(@connorbaker): With an auxiliary file keeping track of the CUDA versions each release supports,
-  # we could filter out releases that don't support our CUDA version.
-  # However, we don't have that currently, so we make a best-effort to try to build TensorRT with whatever
-  # libPath corresponds to our CUDA version.
-  # supportedManifests :: List Manifests
-  supportedManifests = builtins.filter platformIsSupported listOfManifests;
-
-  # Compute versioned attribute name to be used in this package set
-  # Patch version changes should not break the build, so we only use major and minor
-  # computeName :: RedistribRelease -> String
-  computeName =
-    { version, ... }: cudaLib.mkVersionedName redistName (lib.versions.majorMinor version);
-in
-final: _:
-let
-  # buildCutensorPackage :: Manifests -> AttrSet Derivation
-  buildCutensorPackage =
-    { redistrib, feature }:
-    let
-      drv = final.callPackage ../generic-builders/manifest.nix {
-        inherit pname redistName libPath;
-        redistribRelease = redistrib.${pname};
-        featureRelease = feature.${pname};
-      };
-    in
-    attrsets.nameValuePair (computeName redistrib.${pname}) drv;
-
-  extension =
-    let
-      nameOfNewest = computeName (lists.last supportedManifests).redistrib.${pname};
-      drvs = builtins.listToAttrs (lists.map buildCutensorPackage supportedManifests);
-      containsDefault = attrsets.optionalAttrs (drvs != { }) { cutensor = drvs.${nameOfNewest}; };
-    in
-    drvs // containsDefault;
-in
-extension
diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
index 3d74ef686368..e551e755f44a 100644
--- a/pkgs/development/cuda-modules/generic-builders/manifest.nix
+++ b/pkgs/development/cuda-modules/generic-builders/manifest.nix
@@ -15,17 +15,13 @@
   # Short package name (e.g., "cuda_cccl")
   # pname : String
   pname,
-  # Common name (e.g., "cutensor" or "cudnn") -- used in the URL.
-  # Also known as the Redistributable Name.
-  # redistName : String,
-  redistName,
+  # version : String
+  version,
+  # Maybe { URL, SHA256, ... }
+  src,
   # If libPath is non-null, it must be a subdirectory of `lib`.
   # The contents of `libPath` will be moved to the root of `lib`.
   libPath ? null,
-  # See ./modules/generic/manifests/redistrib/release.nix
-  redistribRelease,
-  # See ./modules/generic/manifests/feature/release.nix
-  featureRelease,
   cudaMajorMinorVersion,
 }:
 let
@@ -38,31 +34,27 @@ let
     sourceTypes
     ;
 
-  inherit (stdenv) hostPlatform;
+  systemsNv = _cuda.db.package.systemsNv.${pname};
 
   # Last step before returning control to `callPackage` (adds the `.override` method)
   # we'll apply (`overrideAttrs`) necessary package-specific "fixup" functions.
   # Order is significant.
   maybeFixup = _cuda.fixups.${pname} or null;
   fixup = if maybeFixup != null then callPackage maybeFixup { } else { };
-
-  # Get the redist systems for which package provides distributables.
-  # These are used by meta.platforms.
-  supportedRedistSystems = builtins.attrNames featureRelease;
-  # redistSystem :: String
-  # The redistSystem is the name of the system for which the redistributable is built.
-  # It is `"unsupported"` if the redistributable is not supported on the target system.
-  redistSystem = _cuda.lib.getRedistSystem backendStdenv.hasJetsonCudaCapability hostPlatform.system;
-
-  sourceMatchesHost = lib.elem hostPlatform.system (_cuda.lib.getNixSystems redistSystem);
 in
 (backendStdenv.mkDerivation (finalAttrs: {
   # NOTE: Even though there's no actual buildPhase going on here, the derivations of the
   # redistributables are sensitive to the compiler flags provided to stdenv. The patchelf package
   # is sensitive to the compiler flags provided to stdenv, and we depend on it. As such, we are
   # also sensitive to the compiler flags provided to stdenv.
-  inherit pname;
-  inherit (redistribRelease) version;
+
+  inherit pname version;
+  src = lib.mapNullable (
+    { url, sha256, ... }:
+    fetchurl {
+      inherit url sha256;
+    }
+  ) src;
 
   # Don't force serialization to string for structured attributes, like outputToPatterns
   # and brokenConditions.
@@ -72,45 +64,7 @@ in
   # Keep better track of dependencies.
   strictDeps = true;
 
-  # NOTE: Outputs are evaluated jointly with meta, so in the case that this is an unsupported platform,
-  # we still need to provide a list of outputs.
-  outputs =
-    let
-      # Checks whether the redistributable provides an output.
-      hasOutput =
-        output:
-        attrsets.attrByPath [
-          redistSystem
-          "outputs"
-          output
-        ] false featureRelease;
-      # Order is important here so we use a list.
-      possibleOutputs = [
-        "bin"
-        "lib"
-        "static"
-        "dev"
-        "doc"
-        "sample"
-        "python"
-      ];
-      # Filter out outputs that don't exist in the redistributable.
-      # NOTE: In the case the redistributable isn't supported on the target platform,
-      # we will have `outputs = [ "out" ] ++ possibleOutputs`. This is of note because platforms which
-      # aren't supported would otherwise have evaluation errors when trying to access outputs other than `out`.
-      # The alternative would be to have `outputs = [ "out" ]` when`redistSystem = "unsupported"`, but that would
-      # require adding guards throughout the entirety of the CUDA package set to ensure `cudaSupport` is true --
-      # recall that OfBorg will evaluate packages marked as broken and that `cudaPackages` will be evaluated with
-      # `cudaSupport = false`!
-      additionalOutputs =
-        if redistSystem == "unsupported" then
-          possibleOutputs
-        else
-          builtins.filter hasOutput possibleOutputs;
-      # The out output is special -- it's the default output and we always include it.
-      outputs = [ "out" ] ++ additionalOutputs;
-    in
-    outputs;
+  outputs = lib.attrNames _cuda.db.package.outputs.${pname};
 
   # Traversed in the order of the outputs specified in outputs;
   # entries are skipped if they don't exist in outputs.
@@ -153,19 +107,9 @@ in
   # Sets `meta.badPlatforms = meta.platforms` if any of the conditions are true.
   # Example: Broken on a specific architecture when some condition is met (like targeting Jetson).
   badPlatformsConditions = {
-    "No source" = !sourceMatchesHost;
+    "No source" = finalAttrs.src == null;
   };
 
-  # src :: Optional Derivation
-  # If redistSystem doesn't exist in redistribRelease, return null.
-  src = trivial.mapNullable (
-    { relative_path, sha256, ... }:
-    fetchurl {
-      url = "https://developer.download.nvidia.com/compute/${redistName}/redist/${relative_path}";
-      inherit sha256;
-    }
-  ) (redistribRelease.${redistSystem} or null);
-
   postPatch =
     # Pkg-config's setup hook expects configuration files in $out/share/pkgconfig
     ''
@@ -313,18 +257,20 @@ in
   '';
 
   passthru = {
-    # Provide access to the release information for fixup functions.
-    inherit redistribRelease featureRelease;
     # Make the CUDA-patched stdenv available
     stdenv = backendStdenv;
   };
 
   meta = {
-    description = "${redistribRelease.name}. By downloading and using the packages you accept the terms and conditions of the ${finalAttrs.meta.license.shortName}";
-    sourceProvenance = [ sourceTypes.binaryNativeCode ];
+    description = "${_cuda.db.package.name.${pname}}. By downloading and using the packages you accept the terms and conditions of the ${finalAttrs.meta.license.fullName}";
+    sourceProvenance =
+      if _cuda.db.system.isSource.${src.systemNv or ""} or false then
+        [ sourceTypes.fromSource ]
+      else
+        [ sourceTypes.binaryNativeCode ];
     broken = lists.any trivial.id (attrsets.attrValues finalAttrs.brokenConditions);
-    platforms = builtins.attrNames (
-      lib.concatMapAttrs (name: _: _cuda.db.system.fromNvidia.${name}) _cuda.db.package.systemsNv.${pname}
+    platforms = lib.attrNames (
+      lib.concatMapAttrs (systemNv: _: _cuda.db.system.fromNvidia.${systemNv}) systemsNv
     );
     badPlatforms =
       let
diff --git a/pkgs/development/cuda-modules/packages/backendStdenv.nix b/pkgs/development/cuda-modules/packages/backendStdenv.nix
index 7122ad2da319..f6f41c76b5ff 100644
--- a/pkgs/development/cuda-modules/packages/backendStdenv.nix
+++ b/pkgs/development/cuda-modules/packages/backendStdenv.nix
@@ -6,146 +6,23 @@
 # E.g. for cudaPackages_11_8 we use gcc11 with gcc12's libstdc++
 # Cf. https://github.com/NixOS/nixpkgs/pull/218265 for context
 {
-  config,
   _cuda,
   cudaMajorMinorVersion,
+  flags,
   lib,
   pkgs,
   stdenv,
   stdenvAdapters,
 }:
 let
-  inherit (builtins) toJSON;
-  inherit (_cuda.db) allSortedCudaCapabilities cudaCapabilityToInfo nvccCompatibilities;
-  inherit (_cuda.lib)
-    _cudaCapabilityIsDefault
-    _cudaCapabilityIsSupported
-    _evaluateAssertions
-    getRedistSystem
-    mkVersionedName
-    ;
-  inherit (lib) addErrorContext;
   inherit (lib.customisation) extendDerivation;
-  inherit (lib.lists) filter intersectLists subtractLists;
-
-  # NOTE: By virtue of processing a sorted list (allSortedCudaCapabilities), our groups will be sorted.
-
-  architectureSpecificCudaCapabilities = filter (
-    cudaCapability: cudaCapabilityToInfo.${cudaCapability}.isArchitectureSpecific
-  ) allSortedCudaCapabilities;
-
-  familySpecificCudaCapabilities = filter (
-    cudaCapability: cudaCapabilityToInfo.${cudaCapability}.isFamilySpecific
-  ) allSortedCudaCapabilities;
-
-  jetsonCudaCapabilities = filter (
-    cudaCapability: cudaCapabilityToInfo.${cudaCapability}.isJetson
-  ) allSortedCudaCapabilities;
+  inherit (_cuda.db) nvccCompatibilities;
 
   passthruExtra = {
     nvccHostCCMatchesStdenvCC = backendStdenv.cc == stdenv.cc;
-
-    # The Nix system of the host platform.
-    hostNixSystem = stdenv.hostPlatform.system;
-
-    # The Nix system of the host platform for the CUDA redistributable.
-    hostRedistSystem = getRedistSystem passthruExtra.hasJetsonCudaCapability stdenv.hostPlatform.system;
-
-    # Sets whether packages should be built with forward compatibility.
-    # TODO(@connorbaker): If the requested CUDA capabilities are not supported by the current CUDA version,
-    # should we throw an evaluation warning and build with forward compatibility?
-    cudaForwardCompat = config.cudaForwardCompat or true;
-
-    # CUDA capabilities which are supported by the current CUDA version.
-    supportedCudaCapabilities = filter (
-      cudaCapability:
-      _cudaCapabilityIsSupported cudaMajorMinorVersion cudaCapabilityToInfo.${cudaCapability}
-    ) allSortedCudaCapabilities;
-
-    # Find the default set of capabilities for this CUDA version using the list of supported capabilities.
-    # Includes only baseline capabilities.
-    defaultCudaCapabilities = filter (
-      cudaCapability:
-      _cudaCapabilityIsDefault cudaMajorMinorVersion cudaCapabilityToInfo.${cudaCapability}
-    ) passthruExtra.supportedCudaCapabilities;
-
-    # The resolved requested or default CUDA capabilities.
-    cudaCapabilities =
-      if config.cudaCapabilities or [ ] != [ ] then
-        config.cudaCapabilities
-      else
-        passthruExtra.defaultCudaCapabilities;
-
-    # Requested architecture-specific CUDA capabilities.
-    requestedArchitectureSpecificCudaCapabilities = intersectLists architectureSpecificCudaCapabilities passthruExtra.cudaCapabilities;
-
-    # Whether the requested CUDA capabilities include architecture-specific CUDA capabilities.
-    hasArchitectureSpecificCudaCapability =
-      passthruExtra.requestedArchitectureSpecificCudaCapabilities != [ ];
-
-    # Requested family-specific CUDA capabilities.
-    requestedFamilySpecificCudaCapabilities = intersectLists familySpecificCudaCapabilities passthruExtra.cudaCapabilities;
-
-    # Whether the requested CUDA capabilities include family-specific CUDA capabilities.
-    hasFamilySpecificCudaCapability = passthruExtra.requestedFamilySpecificCudaCapabilities != [ ];
-
-    # Requested Jetson CUDA capabilities.
-    requestedJetsonCudaCapabilities = intersectLists jetsonCudaCapabilities passthruExtra.cudaCapabilities;
-
-    # Whether the requested CUDA capabilities include Jetson CUDA capabilities.
-    hasJetsonCudaCapability = passthruExtra.requestedJetsonCudaCapabilities != [ ];
   };
 
-  assertions =
-    let
-      # Jetson devices cannot be targeted by the same binaries which target non-Jetson devices. While
-      # NVIDIA provides both `linux-aarch64` and `linux-sbsa` packages, which both target `aarch64`,
-      # they are built with different settings and cannot be mixed.
-      jetsonMesssagePrefix = "Jetson CUDA capabilities (${toJSON passthruExtra.requestedJetsonCudaCapabilities})";
-
-      # Remove all known capabilities from the user's list to find unrecognized capabilities.
-      unrecognizedCudaCapabilities = subtractLists allSortedCudaCapabilities passthruExtra.cudaCapabilities;
-
-      # Remove all supported capabilities from the user's list to find unsupported capabilities.
-      unsupportedCudaCapabilities = subtractLists passthruExtra.supportedCudaCapabilities passthruExtra.cudaCapabilities;
-    in
-    [
-      {
-        message = "Unrecognized CUDA capabilities: ${toJSON unrecognizedCudaCapabilities}";
-        assertion = unrecognizedCudaCapabilities == [ ];
-      }
-      {
-        message = "Unsupported CUDA capabilities: ${toJSON unsupportedCudaCapabilities}";
-        assertion = unsupportedCudaCapabilities == [ ];
-      }
-      {
-        message =
-          "${jetsonMesssagePrefix} require hostPlatform (currently ${passthruExtra.hostNixSystem}) "
-          + "to be aarch64-linux";
-        assertion = passthruExtra.hasJetsonCudaCapability -> passthruExtra.hostNixSystem == "aarch64-linux";
-      }
-      {
-        message =
-          let
-            # Find the capabilities which are not Jetson capabilities.
-            requestedNonJetsonCudaCapabilities = subtractLists (
-              passthruExtra.requestedJetsonCudaCapabilities
-              ++ passthruExtra.requestedArchitectureSpecificCudaCapabilities
-              ++ passthruExtra.requestedFamilySpecificCudaCapabilities
-            ) passthruExtra.cudaCapabilities;
-          in
-          "${jetsonMesssagePrefix} cannot be specified with non-Jetson capabilities "
-          + "(${toJSON requestedNonJetsonCudaCapabilities})";
-        assertion =
-          passthruExtra.hasJetsonCudaCapability
-          -> passthruExtra.requestedJetsonCudaCapabilities == passthruExtra.cudaCapabilities;
-      }
-    ];
-
-  assertCondition = addErrorContext "while evaluating ${mkVersionedName "cudaPackages" cudaMajorMinorVersion}.backendStdenv" (
-    _evaluateAssertions assertions
-  );
-
+  assertCondition = flags != { };
   backendStdenv =
     stdenvAdapters.useLibsFrom stdenv
       pkgs."gcc${nvccCompatibilities.${cudaMajorMinorVersion}.gcc.maxMajorVersion}Stdenv";
diff --git a/pkgs/test/cuda/default.nix b/pkgs/test/cuda/default.nix
index 380fc6de8576..d1f4e16c924a 100644
--- a/pkgs/test/cuda/default.nix
+++ b/pkgs/test/cuda/default.nix
@@ -10,10 +10,6 @@
 
   cudaPackages,
 
-  cudaPackages_11_0,
-  cudaPackages_11_1,
-  cudaPackages_11_2,
-  cudaPackages_11_3,
   cudaPackages_11_4,
   cudaPackages_11_5,
   cudaPackages_11_6,
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92e73d6d3fe8..6a069244dbc7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2722,10 +2722,6 @@ with pkgs;
   # Top-level fix-point used in `cudaPackages`' internals
   _cuda = import ../development/cuda-modules/_cuda;
 
-  cudaPackages_11_0 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.0"; };
-  cudaPackages_11_1 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.1"; };
-  cudaPackages_11_2 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.2"; };
-  cudaPackages_11_3 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.3"; };
   cudaPackages_11_4 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.4"; };
   cudaPackages_11_5 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.5"; };
   cudaPackages_11_6 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.6"; };
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 53dd4b6029ea..4d0b54645667 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -23,7 +23,12 @@
 {
   config,
   _cuda,
-  cudaMajorMinorVersion,
+  cudaMajorMinorVersion, # Left for compatibility
+  pinProducts ? {
+    cuda = cudaMajorMinorVersion;
+  },
+  pinPackages ? { },
+  cudaBlueprint ? null,
   lib,
   newScope,
   stdenv,
@@ -40,111 +45,145 @@ let
 
   cudaLib = _cuda.lib;
 
-  # Since Jetson capabilities are never built by default, we can check if any of them were requested
-  # through final.config.cudaCapabilities and use that to determine if we should change some manifest versions.
-  # Copied from backendStdenv.
-  jetsonCudaCapabilities = lib.filter (
-    cudaCapability: _cuda.db.cudaCapabilityToInfo.${cudaCapability}.isJetson
-  ) _cuda.db.allSortedCudaCapabilities;
-  hasJetsonCudaCapability =
-    lib.intersectLists jetsonCudaCapabilities (config.cudaCapabilities or [ ]) != [ ];
-  redistSystem = _cuda.lib.getRedistSystem hasJetsonCudaCapability stdenv.hostPlatform.system;
+  flags =
+    let
+      flags' = cudaLib.mkFlagsRaw {
+        inherit stdenv;
+        inherit config cudaMajorMinorVersion;
+      };
+    in
+    flags'
+    // cudaLib.formatCapabilities {
+      inherit (flags')
+        cudaForwardCompat
+        cudaCapabilities
+        ;
+      inherit (_cuda.db) cudaCapabilityToInfo;
+    }
+    # TODO(@connorbaker): Enable the corresponding warnings in `../development/cuda-modules/aliases.nix` after some
+    # time to allow users to migrate to cudaLib and backendStdenv.
+    // {
+      inherit (cudaLib) dropDots;
+      cudaComputeCapabilityToName =
+        cudaCapability: _cuda.db.cudaCapabilityToInfo.${cudaCapability}.archName;
+      dropDot = cudaLib.dropDots;
+      isJetsonBuild = flags'.includeJetson;
+    };
+
+  solveGreedy =
+    args:
+    cudaLib.solveGreedy (
+      args
+      // {
+        hostPlatform = stdenv.hostPlatform // {
+          isJetson = flags.isJetsonBuild;
+        };
+      }
+    );
 
-  passthruFunction = final: {
-    # NOTE:
-    # It is important that _cuda is not part of the package set fixed-point. As described by
-    # @SomeoneSerge:
-    # > The layering should be: configuration -> (identifies/is part of) cudaPackages -> (is built using) cudaLib.
-    # > No arrows should point in the reverse directions.
-    # That is to say that cudaLib should only know about package sets and configurations, because it implements
-    # functionality for interpreting configurations, resolving them against data, and constructing package sets.
-    # This decision is driven both by a separation of concerns and by "NAMESET STRICTNESS" (see above).
-    # Also see the comment in `pkgs/top-level/all-packages.nix` about the `_cuda` attribute.
+  maybeOr = maybe: default: if maybe != null then maybe else default;
+  blueprint = maybeOr cudaBlueprint (solveGreedy {
+    inherit pinProducts pinPackages;
+  });
 
-    inherit cudaMajorMinorVersion;
+  passthruFunction =
+    final:
+    {
+      # NOTE:
+      # It is important that _cuda is not part of the package set fixed-point. As described by
+      # @SomeoneSerge:
+      # > The layering should be: configuration -> (identifies/is part of) cudaPackages -> (is built using) cudaLib.
+      # > No arrows should point in the reverse directions.
+      # That is to say that cudaLib should only know about package sets and configurations, because it implements
+      # functionality for interpreting configurations, resolving them against data, and constructing package sets.
+      # This decision is driven both by a separation of concerns and by "NAMESET STRICTNESS" (see above).
+      # Also see the comment in `pkgs/top-level/all-packages.nix` about the `_cuda` attribute.
 
-    cudaNamePrefix = "cuda${cudaMajorMinorVersion}";
+      inherit cudaMajorMinorVersion;
 
-    cudaMajorVersion = versions.major cudaMajorMinorVersion;
-    cudaOlder = strings.versionOlder cudaMajorMinorVersion;
-    cudaAtLeast = strings.versionAtLeast cudaMajorMinorVersion;
+      cudaNamePrefix = "cuda${cudaMajorMinorVersion}";
 
-    # Maintain a reference to the final cudaPackages.
-    # Without this, if we use `final.callPackage` and a package accepts `cudaPackages` as an
-    # argument, it's provided with `cudaPackages` from the top-level scope, which is not what we
-    # want. We want to provide the `cudaPackages` from the final scope -- that is, the *current*
-    # scope. However, we also want to prevent `pkgs/top-level/release-attrpaths-superset.nix` from
-    # recursing more than one level here.
-    cudaPackages = final // {
-      __attrsFailEvaluation = true;
-    };
+      cudaMajorVersion = versions.major cudaMajorMinorVersion;
+      cudaOlder = strings.versionOlder cudaMajorMinorVersion;
+      cudaAtLeast = strings.versionAtLeast cudaMajorMinorVersion;
 
-    flags =
-      cudaLib.formatCapabilities {
-        inherit (final.backendStdenv) cudaCapabilities cudaForwardCompat;
-        inherit (_cuda.db) cudaCapabilityToInfo;
-      }
-      # TODO(@connorbaker): Enable the corresponding warnings in `../development/cuda-modules/aliases.nix` after some
-      # time to allow users to migrate to cudaLib and backendStdenv.
-      // {
-        inherit (cudaLib) dropDots;
-        cudaComputeCapabilityToName =
-          cudaCapability: _cuda.db.cudaCapabilityToInfo.${cudaCapability}.archName;
-        dropDot = cudaLib.dropDots;
-        isJetsonBuild = final.backendStdenv.hasJetsonCudaCapability;
+      # Maintain a reference to the final cudaPackages.
+      # Without this, if we use `final.callPackage` and a package accepts `cudaPackages` as an
+      # argument, it's provided with `cudaPackages` from the top-level scope, which is not what we
+      # want. We want to provide the `cudaPackages` from the final scope -- that is, the *current*
+      # scope. However, we also want to prevent `pkgs/top-level/release-attrpaths-superset.nix` from
+      # recursing more than one level here.
+      cudaPackages = final // {
+        __attrsFailEvaluation = true;
       };
 
-    # Loose packages
-    # Barring packages which share a home (e.g., cudatoolkit and cudatoolkit-legacy-runfile), new packages
-    # should be added to ../development/cuda-modules/packages in "by-name" style, where they will be automatically
-    # discovered and added to the package set.
+      # Loose packages
+      # Barring packages which share a home (e.g., cudatoolkit and cudatoolkit-legacy-runfile), new packages
+      # should be added to ../development/cuda-modules/packages in "by-name" style, where they will be automatically
+      # discovered and added to the package set.
+      # TODO: Move to aliases.nix once all Nixpkgs has migrated to the splayed CUDA packages
+      cudatoolkit = final.callPackage ../development/cuda-modules/cudatoolkit/redist-wrapper.nix { };
+      cudatoolkit-legacy-runfile = final.callPackage ../development/cuda-modules/cudatoolkit { };
+      cusparselt = final.libcusparse_lt;
 
-    # TODO: Move to aliases.nix once all Nixpkgs has migrated to the splayed CUDA packages
-    cudatoolkit = final.callPackage ../development/cuda-modules/cudatoolkit/redist-wrapper.nix { };
-    cudatoolkit-legacy-runfile = final.callPackage ../development/cuda-modules/cudatoolkit { };
+      inherit flags;
 
-    tests =
-      let
-        bools = [
-          true
-          false
-        ];
-        configs = {
-          openCVFirst = bools;
-          useOpenCVDefaultCuda = bools;
-          useTorchDefaultCuda = bools;
-        };
-        builder =
-          {
-            openCVFirst,
-            useOpenCVDefaultCuda,
-            useTorchDefaultCuda,
-          }@config:
-          {
-            name = strings.concatStringsSep "-" (
-              [
-                "test"
-                (if openCVFirst then "opencv" else "torch")
-              ]
-              ++ lists.optionals (if openCVFirst then useOpenCVDefaultCuda else useTorchDefaultCuda) [
-                "with-default-cuda"
-              ]
-              ++ [
-                "then"
-                (if openCVFirst then "torch" else "opencv")
-              ]
-              ++ lists.optionals (if openCVFirst then useTorchDefaultCuda else useOpenCVDefaultCuda) [
-                "with-default-cuda"
-              ]
-            );
-            value = final.callPackage ../development/cuda-modules/tests/opencv-and-torch config;
+      tests =
+        let
+          bools = [
+            true
+            false
+          ];
+          configs = {
+            openCVFirst = bools;
+            useOpenCVDefaultCuda = bools;
+            useTorchDefaultCuda = bools;
           };
-      in
-      attrsets.listToAttrs (attrsets.mapCartesianProduct builder configs)
-      // {
-        flags = final.callPackage ../development/cuda-modules/tests/flags.nix { };
-      };
-  };
+          builder =
+            {
+              openCVFirst,
+              useOpenCVDefaultCuda,
+              useTorchDefaultCuda,
+            }@config:
+            {
+              name = strings.concatStringsSep "-" (
+                [
+                  "test"
+                  (if openCVFirst then "opencv" else "torch")
+                ]
+                ++ lists.optionals (if openCVFirst then useOpenCVDefaultCuda else useTorchDefaultCuda) [
+                  "with-default-cuda"
+                ]
+                ++ [
+                  "then"
+                  (if openCVFirst then "torch" else "opencv")
+                ]
+                ++ lists.optionals (if openCVFirst then useTorchDefaultCuda else useOpenCVDefaultCuda) [
+                  "with-default-cuda"
+                ]
+              );
+              value = final.callPackage ../development/cuda-modules/tests/opencv-and-torch config;
+            };
+        in
+        attrsets.listToAttrs (attrsets.mapCartesianProduct builder configs)
+        // {
+          flags = final.callPackage ../development/cuda-modules/tests/flags.nix { };
+        };
+
+    }
+    // lib.mapAttrs (
+      attrName: selection:
+      final.callPackage ../development/cuda-modules/generic-builders/manifest.nix {
+        inherit (selection) pname version src;
+        libPath =
+          if selection.pname != "cutensor" then
+            null
+          else if cudaMajorMinorVersion == "10.2" then
+            cudaMajorMinorVersion
+          else
+            versions.major cudaMajorMinorVersion;
+      }
+    ) blueprint;
 
   composedExtension = fixedPoints.composeManyExtensions (
     [
@@ -155,48 +194,6 @@ let
           directory = ../development/cuda-modules/packages;
         }
       )
-      (import ../development/cuda-modules/cuda/extension.nix { inherit cudaMajorMinorVersion lib; })
-      (import ../development/cuda-modules/generic-builders/multiplex.nix {
-        inherit
-          cudaLib
-          cudaMajorMinorVersion
-          lib
-          redistSystem
-          stdenv
-          ;
-        pname = "cudnn";
-        redistName = "cudnn";
-        releasesModule = ../development/cuda-modules/cudnn/releases.nix;
-        shimsFn = ../development/cuda-modules/cudnn/shims.nix;
-      })
-      (import ../development/cuda-modules/cutensor/extension.nix {
-        inherit
-          cudaLib
-          cudaMajorMinorVersion
-          lib
-          redistSystem
-          ;
-      })
-      (import ../development/cuda-modules/cusparselt/extension.nix {
-        inherit
-          cudaLib
-          lib
-          redistSystem
-          ;
-      })
-      (import ../development/cuda-modules/generic-builders/multiplex.nix {
-        inherit
-          cudaLib
-          cudaMajorMinorVersion
-          lib
-          redistSystem
-          stdenv
-          ;
-        pname = "tensorrt";
-        redistName = "tensorrt";
-        releasesModule = ../development/cuda-modules/tensorrt/releases.nix;
-        shimsFn = ../development/cuda-modules/tensorrt/shims.nix;
-      })
       (import ../development/cuda-modules/cuda-samples/extension.nix {
         inherit cudaMajorMinorVersion lib stdenv;
       })
