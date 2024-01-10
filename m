From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/34] cudaPackages: cross-compilation attempt 2
Date: Wed, 10 Jan 2024 02:36:43 +0000
Message-ID: <279952.patch.cbde122958b8@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/cbde122958b83da0c89f322ef497bcfdf80a17c0
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

workaround bug in cross-compilation / meta.getExe

cudaPackages.autoAddCudaCompatRunpathHook: correct meta.platforms reference

cudaPackages.backendStdenv: use coreutils from buildPackages when cross-compiling
---
 .../cuda-modules/backend-stdenv.nix           |  4 +-
 .../cuda-modules/cuda/overrides.nix           |  9 ++-
 .../cuda-modules/cutensor/extension.nix       |  4 +-
 pkgs/development/cuda-modules/flags.nix       | 15 +++--
 .../generic-builders/manifest.nix             | 11 +++-
 .../generic-builders/multiplex.nix            |  4 +-
 .../cuda-modules/setup-hooks/extension.nix    | 17 ++---
 .../cuda-modules/tensorrt/fixup.nix           |  6 +-
 pkgs/top-level/cuda-packages.nix              | 64 +++++++++----------
 9 files changed, 72 insertions(+), 62 deletions(-)

diff --git a/pkgs/development/cuda-modules/backend-stdenv.nix b/pkgs/development/cuda-modules/backend-stdenv.nix
index bcca7118b163..32386ffbdd4c 100644
--- a/pkgs/development/cuda-modules/backend-stdenv.nix
+++ b/pkgs/development/cuda-modules/backend-stdenv.nix
@@ -3,10 +3,8 @@
   nvccCompatibilities,
   cudaVersion,
   pkgs,
-  overrideCC,
   stdenv,
-  wrapCCWith,
-  stdenvAdapters,
+  stdenvAdapters
 }:
 
 let
diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index f43d649afbbf..31d03dd0fc73 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -1,4 +1,4 @@
-{cudaVersion, lib, addDriverRunpath}:
+{cudaVersion, lib}:
 let
   inherit (lib) attrsets lists strings;
   # cudaVersionOlder : Version -> Boolean
@@ -58,7 +58,7 @@ attrsets.filterAttrs (attr: _: (builtins.hasAttr attr prev)) {
           while IFS= read -r -d $'\0' path ; do
             sed -i \
               -e "s|^libdir\s*=.*/lib\$|libdir=''${!outputLib}/lib/stubs|" \
-              -e "s|^Libs\s*:\(.*\)\$|Libs: \1 -Wl,-rpath,${addDriverRunpath.driverLink}/lib|" \
+              -e "s|^Libs\s*:\(.*\)\$|Libs: \1 -Wl,-rpath,${final.pkgs.addDriverRunpath.driverLink}/lib|" \
               "$path"
           done < <(find -iname 'cuda-*.pc' -print0)
         ''
@@ -92,6 +92,11 @@ attrsets.filterAttrs (attr: _: (builtins.hasAttr attr prev)) {
         "Trying to use cuda_compat on aarch64-linux targeting non-Jetson devices" =
           !final.flags.isJetsonBuild;
       };
+      meta = prevAttrs.meta // {
+        # For cross-compilation, we need the hostPlatform to be included in order to fetch and build the package. This
+        # doesn't change the fact that it won't work on non-Jetson devices, so we only add it when building for Jetson.
+        platforms = prevAttrs.meta.platforms ++ lib.optionals final.flags.isJetsonBuild [ "x86_64-linux" ];
+      };
     }
   );
 
diff --git a/pkgs/development/cuda-modules/cutensor/extension.nix b/pkgs/development/cuda-modules/cutensor/extension.nix
index 534941887c6e..38b0b03248aa 100644
--- a/pkgs/development/cuda-modules/cutensor/extension.nix
+++ b/pkgs/development/cuda-modules/cutensor/extension.nix
@@ -15,7 +15,7 @@
 {
   cudaVersion,
   flags,
-  hostPlatform,
+  targetPlatform,
   lib,
   mkVersionedPackageName,
 }:
@@ -93,7 +93,7 @@ let
   # LibPath are not constant across the same release -- one platform may support fewer
   # CUDA versions than another.
   # redistArch :: String
-  redistArch = flags.getRedistArch hostPlatform.system;
+  redistArch = flags.getRedistArch targetPlatform.system;
   # platformIsSupported :: Manifests -> Boolean
   platformIsSupported =
     {feature, ...}:
diff --git a/pkgs/development/cuda-modules/flags.nix b/pkgs/development/cuda-modules/flags.nix
index d5e01be01fd5..50a69d6fd1d1 100644
--- a/pkgs/development/cuda-modules/flags.nix
+++ b/pkgs/development/cuda-modules/flags.nix
@@ -7,7 +7,9 @@
   cudaForwardCompat ? (config.cudaForwardCompat or true),
   lib,
   cudaVersion,
+  buildPlatform,
   hostPlatform,
+  targetPlatform,
   # gpus :: List Gpu
   gpus,
 }:
@@ -216,16 +218,19 @@ let
             lists.filter (cap: !(builtins.elem cap requestedJetsonDevices))
               cudaCapabilities;
           jetsonBuildSufficientCondition = requestedJetsonDevices != [];
-          jetsonBuildNecessaryCondition = requestedNonJetsonDevices == [] && hostPlatform.isAarch64;
+          jetsonBuildNecessaryCondition = requestedNonJetsonDevices == [] && targetPlatform.isAarch64;
         in
         trivial.throwIf (jetsonBuildSufficientCondition && !jetsonBuildNecessaryCondition)
           ''
-            Jetson devices cannot be targeted with non-Jetson devices. Additionally, they require hostPlatform to be aarch64.
-            You requested ${builtins.toJSON cudaCapabilities} for host platform ${hostPlatform.system}.
+            Jetson devices cannot be targeted with non-Jetson devices. Additionally, they require targetPlatform to be aarch64.
+            You requested ${builtins.toJSON cudaCapabilities} for:
+            - Build platform ${buildPlatform.system}
+            - Host platform ${hostPlatform.system}
+            - Target platform ${targetPlatform.system}
             Requested Jetson devices: ${builtins.toJSON requestedJetsonDevices}.
             Requested non-Jetson devices: ${builtins.toJSON requestedNonJetsonDevices}.
             Exactly one of the following must be true:
-            - All CUDA capabilities belong to Jetson devices and hostPlatform is aarch64.
+            - All CUDA capabilities belong to Jetson devices and targetPlatform is aarch64.
             - No CUDA capabilities belong to Jetson devices.
             See ${./gpus.nix} for a list of architectures supported by this version of Nixpkgs.
           ''
@@ -346,7 +351,7 @@ assert let
 in
 asserts.assertMsg
   # We can't do this test unless we're targeting aarch64
-  (hostPlatform.isAarch64 -> (expected == actualWrapped))
+  (targetPlatform.isAarch64 -> (expected == actualWrapped))
   ''
     Jetson devices can only be built with other Jetson devices.
     Both 6.2 and 7.2 are Jetson devices.
diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
index 4f40b7f01dc2..049c8936426d 100644
--- a/pkgs/development/cuda-modules/generic-builders/manifest.nix
+++ b/pkgs/development/cuda-modules/generic-builders/manifest.nix
@@ -10,7 +10,7 @@
   markForCudatoolkitRootHook,
   flags,
   stdenv,
-  hostPlatform,
+  targetPlatform,
   # Builder-specific arguments
   # Short package name (e.g., "cuda_cccl")
   # pname : String
@@ -46,7 +46,7 @@ let
   # redistArch :: String
   # The redistArch is the name of the architecture for which the redistributable is built.
   # It is `"unsupported"` if the redistributable is not supported on the target platform.
-  redistArch = flags.getRedistArch hostPlatform.system;
+  redistArch = flags.getRedistArch targetPlatform.system;
 
   sourceMatchesHost = flags.getNixSystem redistArch == stdenv.hostPlatform.system;
 in
@@ -195,6 +195,8 @@ backendStdenv.mkDerivation (
       # Check e.g. with `patchelf --print-rpath path/to/my/binary
       autoAddDriverRunpath
       markForCudatoolkitRootHook
+      # To create fat outputs from each component and find a version of `lndir` built for the host platform.
+      lndir
     ]
     # autoAddCudaCompatRunpath depends on cuda_compat and would cause
     # infinite recursion if applied to `cuda_compat` itself (beside the fact
@@ -296,11 +298,14 @@ backendStdenv.mkDerivation (
 
     # For each output, create a symlink to it in the out output.
     # NOTE: We must recreate the out output here, because the setup hook will have deleted it if it was empty.
+    # TODO: Previously we used `meta.getExe lndir` to get the path to lndir, but that doesn't work under
+    # cross-compilation -- whatever machinery Nixpkgs uses to get a version built for hostPlatform (so it can run
+    # during the build) doesn't extend to `meta.getExe`.
     postPatchelf = ''
       mkdir -p "$out"
       for output in $(getAllOutputNames); do
         if [[ "$output" != "out" ]]; then
-          ${meta.getExe lndir} "''${!output}" "$out"
+          lndir "''${!output}" "$out"
         fi
       done
     '';
diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
index f2a9c6840ecd..deeb2da6e004 100644
--- a/pkgs/development/cuda-modules/generic-builders/multiplex.nix
+++ b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
@@ -3,7 +3,7 @@
   lib,
   cudaVersion,
   flags,
-  hostPlatform,
+  targetPlatform,
   # Expected to be passed by the caller
   mkVersionedPackageName,
   # pname :: String
@@ -74,7 +74,7 @@ let
   # Get all of the packages for our given platform.
   # redistArch :: String
   # Value is `"unsupported"` if the platform is not supported.
-  redistArch = flags.getRedistArch hostPlatform.system;
+  redistArch = flags.getRedistArch targetPlatform.system;
 
   preferable =
     p1: p2: (isSupported p2 -> isSupported p1) && (strings.versionAtLeast p1.version p2.version);
diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
index ece70da52b02..b9afd4f1998c 100644
--- a/pkgs/development/cuda-modules/setup-hooks/extension.nix
+++ b/pkgs/development/cuda-modules/setup-hooks/extension.nix
@@ -71,22 +71,19 @@ final: _: {
   autoAddCudaCompatRunpath =
     final.callPackage
       (
-        {makeSetupHook, autoFixElfFiles, cuda_compat ? null }:
+        {makeSetupHook, autoFixElfFiles, lib, flags, cuda_compat ? null }:
         makeSetupHook
           {
             name = "auto-add-cuda-compat-runpath-hook";
             propagatedBuildInputs = [autoFixElfFiles];
 
-            substitutions = {
-              # Hotfix Ofborg evaluation
-              libcudaPath = if final.flags.isJetsonBuild then "${cuda_compat}/compat" else null;
-            };
-
-            meta.broken = !final.flags.isJetsonBuild;
+            substitutions.libcudaPath = lib.optionalString flags.isJetsonBuild "${cuda_compat}/compat";
 
-            # Pre-cuda_compat CUDA release:
-            meta.badPlatforms = final.lib.optionals (cuda_compat == null) final.lib.platforms.all;
-            meta.platforms = cuda_compat.meta.platforms or [ ];
+            meta = {
+              broken = !flags.isJetsonBuild;
+              badPlatforms = lib.optionals (cuda_compat == null) lib.platforms.all;
+              platforms = cuda_compat.meta.platforms or [ ];
+            };
           }
           ./auto-add-cuda-compat-runpath.sh
       )
diff --git a/pkgs/development/cuda-modules/tensorrt/fixup.nix b/pkgs/development/cuda-modules/tensorrt/fixup.nix
index 51ca3d652bd1..c6cbd137a0e4 100644
--- a/pkgs/development/cuda-modules/tensorrt/fixup.nix
+++ b/pkgs/development/cuda-modules/tensorrt/fixup.nix
@@ -1,7 +1,7 @@
 {
   cudaVersion,
   final,
-  hostPlatform,
+  targetPlatform,
   lib,
   mkVersionedPackageName,
   package,
@@ -18,7 +18,7 @@ let
     versions
     ;
   # targetArch :: String
-  targetArch = attrsets.attrByPath [ hostPlatform.system ] "unsupported" {
+  targetArch = attrsets.attrByPath [ targetPlatform.system ] "unsupported" {
     x86_64-linux = "x86_64-linux-gnu";
     aarch64-linux = "aarch64-linux-gnu";
   };
@@ -106,7 +106,7 @@ finalAttrs: prevAttrs: {
   meta = prevAttrs.meta // {
     badPlatforms =
       prevAttrs.meta.badPlatforms or [ ]
-      ++ lib.optionals (targetArch == "unsupported") [ hostPlatform.system ];
+      ++ lib.optionals (targetArch == "unsupported") [ targetPlatform.system ];
     homepage = "https://developer.nvidia.com/tensorrt";
     maintainers = prevAttrs.meta.maintainers ++ [maintainers.aidalgol];
   };
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 4b8ad4646485..eb0efcb10865 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -21,17 +21,16 @@
 #
 # I've (@connorbaker) attempted to do that, though I'm unsure of how this will interact with overrides.
 {
-  callPackage,
+  config,
   cudaVersion,
+  generateSplicesForMkScope,
   lib,
-  newScope,
+  makeScopeWithSplicing',
   pkgs,
   __attrsFailEvaluation ? true,
 }:
 let
   inherit (lib)
-    attrsets
-    customisation
     fixedPoints
     strings
     versions
@@ -39,13 +38,13 @@ let
   # Backbone
   gpus = builtins.import ../development/cuda-modules/gpus.nix;
   nvccCompatibilities = builtins.import ../development/cuda-modules/nvcc-compatibilities.nix;
-  flags = callPackage ../development/cuda-modules/flags.nix {inherit cudaVersion gpus;};
   passthruFunction =
     final:
     (
       {
         inherit cudaVersion lib pkgs;
-        inherit gpus nvccCompatibilities flags;
+        inherit gpus nvccCompatibilities;
+        flags = final.callPackage ../development/cuda-modules/flags.nix {};
         cudaMajorVersion = versions.major cudaVersion;
         cudaMajorMinorVersion = versions.majorMinor cudaVersion;
         cudaOlder = strings.versionOlder cudaVersion;
@@ -58,7 +57,7 @@ let
         cudaPackages = final;
 
         # TODO(@connorbaker): `cudaFlags` is an alias for `flags` which should be removed in the future.
-        cudaFlags = flags;
+        cudaFlags = final.flags;
 
         # Exposed as cudaPackages.backendStdenv.
         # This is what nvcc uses as a backend,
@@ -86,32 +85,33 @@ let
     ];
 
   composedExtension = fixedPoints.composeManyExtensions [
-    (import ../development/cuda-modules/setup-hooks/extension.nix)
-    (callPackage ../development/cuda-modules/cuda/extension.nix {inherit cudaVersion;})
-    (callPackage ../development/cuda-modules/cuda/overrides.nix {inherit cudaVersion;})
-    (callPackage ../development/cuda-modules/generic-builders/multiplex.nix {
-      inherit cudaVersion flags mkVersionedPackageName;
-      pname = "cudnn";
-      releasesModule = ../development/cuda-modules/cudnn/releases.nix;
-      shimsFn = ../development/cuda-modules/cudnn/shims.nix;
-      fixupFn = ../development/cuda-modules/cudnn/fixup.nix;
-    })
-    (callPackage ../development/cuda-modules/cutensor/extension.nix {
-      inherit cudaVersion flags mkVersionedPackageName;
-    })
-    (callPackage ../development/cuda-modules/generic-builders/multiplex.nix {
-      inherit cudaVersion flags mkVersionedPackageName;
-      pname = "tensorrt";
-      releasesModule = ../development/cuda-modules/tensorrt/releases.nix;
-      shimsFn = ../development/cuda-modules/tensorrt/shims.nix;
-      fixupFn = ../development/cuda-modules/tensorrt/fixup.nix;
-    })
-    (callPackage ../development/cuda-modules/cuda-samples/extension.nix {inherit cudaVersion;})
-    (callPackage ../development/cuda-modules/cuda-library-samples/extension.nix {})
+    (builtins.import ../development/cuda-modules/setup-hooks/extension.nix)
+    (builtins.import ../development/cuda-modules/cuda/extension.nix {inherit cudaVersion lib;})
+    (builtins.import ../development/cuda-modules/cuda/overrides.nix {inherit cudaVersion lib;})
+    # (callPackage ../development/cuda-modules/generic-builders/multiplex.nix {
+    #   inherit cudaVersion flags mkVersionedPackageName;
+    #   pname = "cudnn";
+    #   releasesModule = ../development/cuda-modules/cudnn/releases.nix;
+    #   shimsFn = ../development/cuda-modules/cudnn/shims.nix;
+    #   fixupFn = ../development/cuda-modules/cudnn/fixup.nix;
+    # })
+    # (callPackage ../development/cuda-modules/cutensor/extension.nix {
+    #   inherit cudaVersion flags mkVersionedPackageName;
+    # })
+    # (callPackage ../development/cuda-modules/generic-builders/multiplex.nix {
+    #   inherit cudaVersion flags mkVersionedPackageName;
+    #   pname = "tensorrt";
+    #   releasesModule = ../development/cuda-modules/tensorrt/releases.nix;
+    #   shimsFn = ../development/cuda-modules/tensorrt/shims.nix;
+    #   fixupFn = ../development/cuda-modules/tensorrt/fixup.nix;
+    # })
+    # (callPackage ../development/cuda-modules/cuda-samples/extension.nix {inherit cudaVersion;})
+    # (callPackage ../development/cuda-modules/cuda-library-samples/extension.nix {})
   ];
 
-  cudaPackages = customisation.makeScope newScope (
-    fixedPoints.extends composedExtension passthruFunction
-  );
+  cudaPackages = makeScopeWithSplicing' {
+    otherSplices = generateSplicesForMkScope "cudaPackages";
+    f = fixedPoints.extends composedExtension passthruFunction;
+  };
 in
 cudaPackages // { inherit __attrsFailEvaluation; }
