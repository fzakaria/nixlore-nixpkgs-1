From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cuda-modules: wip refactor for cross-compilation
Date: Wed, 20 Dec 2023 04:17:46 +0000
Message-ID: <275560.patch.b8be36118696@nixpkgs.nixlore.dev>
In-Reply-To: <275560@nixpkgs.nixlore.dev>
References: <275560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275560/commits/b8be36118696fa49d86a4b7b59fd4a64dc63db4f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/modules/cuda/default.nix     |  78 ++---------
 .../cuda-modules/modules/cutensor/default.nix |  62 ++-------
 .../cuda-modules/modules/cutensor/fixup.nix   |   1 +
 .../modules/generic/manifests/default.nix     |  46 +++++++
 pkgs/top-level/all-packages.nix               |   7 +-
 pkgs/top-level/cuda-packages.nix              | 121 ++++++++++++------
 6 files changed, 157 insertions(+), 158 deletions(-)

diff --git a/pkgs/development/cuda-modules/modules/cuda/default.nix b/pkgs/development/cuda-modules/modules/cuda/default.nix
index fdaee6ffa3e9..fbee0f4248d5 100644
--- a/pkgs/development/cuda-modules/modules/cuda/default.nix
+++ b/pkgs/development/cuda-modules/modules/cuda/default.nix
@@ -1,72 +1,18 @@
-{ config, lib, ... }:
+{ config, lib, options, ... }:
 let
-  inherit (lib)
-    filesystem
-    options
-    types
-    ;
+  inherit (lib) filesystem modules;
+  opt = options.generic.manifests;
   cfg = config.generic.manifests;
 in
 {
-  options.cuda = {
-    # TODO(@connorbaker): Figure out how to move these general options into `generic.manifests.options`
-    # and re-use them here, ideally overriding only the default values to get the effects we want.
-    manifestPathParser = options.mkOption {
-      description = "Function to parse a manifest path into a manifest";
-      default = cfg.utils.manifestPathToManifestMeta;
-      type = types.functionTo cfg.types.manifestMeta;
-    };
-    manifestPaths = options.mkOption {
-      description = "List of paths to CUDA redistributable manifests";
-      default = filesystem.listFilesRecursive ./manifests;
-      type = types.listOf types.path;
-    };
-    manifestMetas = options.mkOption {
-      description = "List of meta information about CUDA redistributable manifests";
-      default = builtins.map cfg.utils.manifestPathToManifestMeta config.cuda.manifestPaths;
-      type = types.listOf cfg.types.manifestMeta;
-    };
-    manifestMetasToManifests = options.mkOption {
-      description = "Function to convert a list of manifest metas to a list of manifests";
-      default = cfg.utils.manifestMetasToManifests;
-      type = types.functionTo cfg.types.manifests;
-    };
-    manifests = options.mkOption {
-      description = "Mapping of manifest version (major and minor) to feature and redistributable manifests";
-      default = cfg.utils.manifestMetasToManifests config.cuda.manifestMetas;
-      type = cfg.types.manifests;
-    };
-    fixupFns = options.mkOption {
-      description = ''
-        Functions to pass to a derivation's overrideAttrs function to perform fixup after being callPackage'd
-      '';
-      default = { };
-      type = types.submodule {
-        options = {
-          generalFixupFn = options.mkOption {
-            description = ''
-              A general fixup applied to all redistributables's. Note that it requires `callPackage` to provide a
-              `manifests` argument.
-              NOTE: The value must be inspectable by `callPackage`. It seems that when functions are exposed via module
-              configurations, they do not preserve functionArgs, and so callPackage will fail because it cannot supply
-              arguments by default.
-            '';
-            default = ./fixup.nix;
-            type = types.path;
-          };
-          indexedFixupFn = options.mkOption {
-            description = ''
-              Attribute set of functions where each key is the `pname` of a redistributable and each value is a
-              function to fixup the derivation's attributes after being callPackage'd
-              NOTE: The value must be inspectable by `callPackage`. It seems that when functions are exposed via module
-              configurations, they do not preserve functionArgs, and so callPackage will fail because it cannot supply
-              arguments by default.
-            '';
-            default = ./fixups.nix;
-            type = types.path;
-          };
-        };
-      };
-    };
+  options.cuda = opt.options;
+  config.cuda = {
+    manifestPaths = modules.mkDefault (filesystem.listFilesRecursive ./manifests);
+    manifestMetas = modules.mkDefault (
+      builtins.map cfg.utils.manifestPathToManifestMeta config.cuda.manifestPaths
+    );
+    manifests = modules.mkDefault (cfg.utils.manifestMetasToManifests config.cuda.manifestMetas);
+    generalFixupFn = modules.mkDefault ./fixup.nix;
+    indexedFixupFn = modules.mkDefault ./fixups.nix;
   };
 }
diff --git a/pkgs/development/cuda-modules/modules/cutensor/default.nix b/pkgs/development/cuda-modules/modules/cutensor/default.nix
index 5b997472323b..c5efffcfce00 100644
--- a/pkgs/development/cuda-modules/modules/cutensor/default.nix
+++ b/pkgs/development/cuda-modules/modules/cutensor/default.nix
@@ -1,57 +1,17 @@
-{ config, lib, ... }:
+{ config, lib, options, ... }:
 let
-  inherit (lib) filesystem options types;
+  inherit (lib) filesystem modules;
+  opt = options.generic.manifests;
   cfg = config.generic.manifests;
 in
 {
-  options.cutensor = {
-    # TODO(@connorbaker): Figure out how to move these general options into `generic.manifests.options`
-    # and re-use them here, ideally overriding only the default values to get the effects we want.
-    manifestPathParser = options.mkOption {
-      description = "Function to parse a manifest path into a manifest";
-      default = cfg.utils.manifestPathToManifestMeta;
-      type = types.functionTo cfg.types.manifestMeta;
-    };
-    manifestPaths = options.mkOption {
-      description = "List of paths to CUDA redistributable manifests";
-      default = filesystem.listFilesRecursive ./manifests;
-      type = types.listOf types.path;
-    };
-    manifestMetas = options.mkOption {
-      description = "List of meta information about CUDA redistributable manifests";
-      default = builtins.map cfg.utils.manifestPathToManifestMeta config.cutensor.manifestPaths;
-      type = types.listOf cfg.types.manifestMeta;
-    };
-    manifestMetasToManifests = options.mkOption {
-      description = "Function to convert a list of manifest metas to a list of manifests";
-      default = cfg.utils.manifestMetasToManifests;
-      type = types.functionTo cfg.types.manifests;
-    };
-    manifests = options.mkOption {
-      description = "Mapping of manifest version (major and minor) to feature and redistributable manifests";
-      default = cfg.utils.manifestMetasToManifests config.cutensor.manifestMetas;
-      type = cfg.types.manifests;
-    };
-    fixupFns = options.mkOption {
-      description = ''
-        Functions to pass to a derivation's overrideAttrs function to perform fixup after being callPackage'd
-      '';
-      default = { };
-      type = types.submodule {
-        options = {
-          generalFixupFn = options.mkOption {
-            description = ''
-              A general fixup applied to all redistributables's.
-
-              NOTE: The value must be inspectable by `callPackage`. It seems that when functions are exposed via module
-              configurations, they do not preserve functionArgs, and so callPackage will fail because it cannot supply
-              arguments by default.
-            '';
-            default = ./fixup.nix;
-            type = types.path;
-          };
-        };
-      };
-    };
+  options.cutensor = opt.options;
+  config.cutensor = {
+    manifestPaths = modules.mkDefault (filesystem.listFilesRecursive ./manifests);
+    manifestMetas = modules.mkDefault (
+      builtins.map cfg.utils.manifestPathToManifestMeta config.cutensor.manifestPaths
+    );
+    manifests = modules.mkDefault (cfg.utils.manifestMetasToManifests config.cutensor.manifestMetas);
+    generalFixupFn = modules.mkDefault ./fixup.nix;
   };
 }
diff --git a/pkgs/development/cuda-modules/modules/cutensor/fixup.nix b/pkgs/development/cuda-modules/modules/cutensor/fixup.nix
index ae57a016e520..b814483f3546 100644
--- a/pkgs/development/cuda-modules/modules/cutensor/fixup.nix
+++ b/pkgs/development/cuda-modules/modules/cutensor/fixup.nix
@@ -4,6 +4,7 @@
   cudaVersionAtLeast,
   cudaPackages,
   lib,
+  ...
 }:
 let
   inherit (lib) lists strings;
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/default.nix b/pkgs/development/cuda-modules/modules/generic/manifests/default.nix
index 895ae11f581d..2d839badf0cb 100644
--- a/pkgs/development/cuda-modules/modules/generic/manifests/default.nix
+++ b/pkgs/development/cuda-modules/modules/generic/manifests/default.nix
@@ -64,6 +64,52 @@ in
             { };
       };
     };
+    options = {
+      manifestPathParser = options.mkOption {
+        description = "Function to parse a manifest path into a manifest";
+        default = config.generic.manifests.utils.manifestPathToManifestMeta;
+        type = types.functionTo config.generic.manifests.types.manifestMeta;
+      };
+      manifestPaths = options.mkOption {
+        description = "List of paths to CUDA redistributable manifests";
+        type = types.listOf types.path;
+      };
+      manifestMetas = options.mkOption {
+        description = "List of meta information about CUDA redistributable manifests";
+        type = types.listOf config.generic.manifests.types.manifestMeta;
+      };
+      manifestMetasToManifests = options.mkOption {
+        description = "Function to convert a list of manifest metas to a list of manifests";
+        default = config.generic.manifests.utils.manifestMetasToManifests;
+        type = types.functionTo config.generic.manifests.types.manifests;
+      };
+      manifests = options.mkOption {
+        description = "Mapping of manifest version (major and minor) to feature and redistributable manifests";
+        type = config.generic.manifests.types.manifests;
+      };
+      generalFixupFn = options.mkOption {
+        description = ''
+          A general fixup applied to all redistributables's. Note that it requires `callPackage` to provide a
+          `manifests` argument.
+          NOTE: The value must be inspectable by `callPackage`. It seems that when functions are exposed via module
+          configurations, they do not preserve functionArgs, and so callPackage will fail because it cannot supply
+          arguments by default.
+        '';
+        default = _: {};
+        type = types.oneOf [types.path (types.functionTo types.attrs)];
+      };
+      indexedFixupFn = options.mkOption {
+        description = ''
+          Attribute set of functions where each key is the `pname` of a redistributable and each value is a
+          function to fixup the derivation's attributes after being callPackage'd
+          NOTE: The value must be inspectable by `callPackage`. It seems that when functions are exposed via module
+          configurations, they do not preserve functionArgs, and so callPackage will fail because it cannot supply
+          arguments by default.
+        '';
+        default = {};
+        type = types.oneOf [types.path types.attrs];
+      };
+    };
     types = options.mkOption {
       description = "A set of generic types.";
       type = types.attrsOf types.optionType;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7bb6251b371a..b48c9b2383f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7332,6 +7332,7 @@ with pkgs;
 
   snooze = callPackage ../tools/system/snooze { };
 
+  # recurseIntoAttrs is applied inside cuda-packages.nix.
   inherit (callPackage ./cuda-packages.nix {})
     # CUDA Packages 10.x
     cudaPackages_10_0
@@ -7356,9 +7357,9 @@ with pkgs;
     cudaPackages_12_3
   ;
 
-  cudaPackages_10 = recurseIntoAttrs cudaPackages_10_2;
-  cudaPackages_11 = recurseIntoAttrs cudaPackages_11_8;
-  cudaPackages_12 = recurseIntoAttrs cudaPackages_12_0;
+  cudaPackages_10 = cudaPackages_10_2;
+  cudaPackages_11 = cudaPackages_11_8;
+  cudaPackages_12 = cudaPackages_12_0;
 
   # Use the older cudaPackages for tensorflow and jax, as determined by cudnn
   # compatibility: https://www.tensorflow.org/install/source#gpu
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 7f85829e84cb..f0f17dfc7f8e 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -38,19 +38,18 @@ let
     versions
     ;
 
-  inherit
-    (modules.evalModules {
-      modules = [
-        {
-          inherit (pkgs.config) cudaSupport;
-          cudaCapabilities = pkgs.config.cudaCapabilities or [ ];
-          cudaForwardCompat = pkgs.config.cudaForwardCompat or true;
-        }
-        ../development/cuda-modules/modules
-      ];
-    })
-    config
-    ;
+  # cuda-modules contains all the information we need to build our packages.
+  cuda-modules = modules.evalModules {
+    modules = [
+      {
+        inherit (pkgs.config) cudaSupport;
+        cudaCapabilities = pkgs.config.cudaCapabilities or [ ];
+        cudaForwardCompat = pkgs.config.cudaForwardCompat or true;
+      }
+      ../development/cuda-modules/modules
+    ];
+  };
+  config = attrsets.dontRecurseIntoAttrs cuda-modules.config;
 
   mkVersionedPackageName =
     name: version:
@@ -59,13 +58,10 @@ let
       (strings.replaceStrings [ "." ] [ "_" ] (versions.majorMinor version))
     ];
 
+  # Create a fixed-point for makeScopeWithSplicing' parameterized by cudaVersion.
   makeCudaPackages =
-    cudaVersion: final:
+    cudaVersion:
     let
-      # NOTE: Use of `final.callPackage` for `callPackageOnAttrs` doesn't run the risk of infinite recursion,
-      # as the `final` argument is not used to compute the attribute names.
-      callPackageOnAttrs = attrsets.mapAttrs (_: value: final.callPackage value { });
-
       # Flags used to enable different features of cudaPackages -- we cannot use final.callPackage
       # because we use `flags` to determine the presence of certain packages, which would cause
       # infinite recursion.
@@ -87,17 +83,44 @@ let
       cudaVersionOlder = strings.versionOlder cudaVersion;
       # cudaVersionAtLeast : Version -> Boolean
       cudaVersionAtLeast = strings.versionAtLeast cudaVersion;
+    in
 
+    final:
+    let
+      # NOTE: Use of `final.callPackage` for `callPackageOnAttrs` doesn't run the risk of infinite recursion,
+      # as the `final` argument is not used to compute the attribute names.
+      callPackageOnAttrs = attrsets.mapAttrs (_: value: final.callPackage value { });
+
+      # Helper function to get the general fixup function for a redistributable package.
+      getGeneralFixupFn =
+        {
+          redistName,
+          args ? { },
+        }:
+        final.callPackage config.${redistName}.generalFixupFn args;
+
+      # Helper function to get the indexed fixup function for a redistributable package.
+      getIndexedFixupFn =
+        { redistName }:
+        trivial.pipe config.${redistName}.indexedFixupFn [
+          # If it's a path, we need to import it before passing it along.
+          # The default value is an empty attrset so we don't need to import it.
+          (iff: if builtins.isPath iff then builtins.import iff else iff)
+          callPackageOnAttrs
+        ];
+
+      # Helper function which wraps the generic manifest builder.
       genericManifestBuilderFn =
         {
           pname,
           redistName,
           manifests,
-          generalFixupFn ? { },
-          indexedFixupFn ? { },
+          generalFixupFn,
+          indexedFixupFn,
           libPath ? null,
         }:
         trivial.pipe ../development/cuda-modules/generic-builders/manifest.nix [
+          # Build the package
           (
             path:
             final.callPackage path {
@@ -109,10 +132,13 @@ let
                 ;
             }
           )
+          # General package fixup
           (drv: drv.overrideAttrs generalFixupFn)
-          (drv: drv.overrideAttrs (indexedFixupFn.${pname} or { }))
+          # Package-specific fixup if it exists
+          (drv: drv.overrideAttrs (attrsets.attrByPath [ pname ] { } indexedFixupFn))
         ];
 
+      # Helper function which wraps the generic multiplex builder.
       genericMultiplexBuilderFn =
         pname:
         (builtins.import ../development/cuda-modules/generic-builders/multiplex.nix {
@@ -166,17 +192,31 @@ let
     // (
       let
         redistName = "cuda";
-        inherit (config.${redistName}) fixupFns;
+
+        # Retrieve the manifests for our cudaVersion.
+        # We unconditionally access manifests.feature so we need to make sure it exists (even if it is empty).
+        # manifests :: { redistrib, feature }
         manifests =
-          let
-            default = {
+          attrsets.attrByPath
+            [
+              redistName
+              "manifests"
+              cudaVersion
+            ]
+            ({
               redistrib = { };
               feature = { };
-            };
-          in
-          config.${redistName}.manifests.${cudaVersion} or default;
-        generalFixupFn = final.callPackage fixupFns.generalFixupFn { inherit manifests; };
-        indexedFixupFn = callPackageOnAttrs (builtins.import fixupFns.indexedFixupFn);
+            })
+            config;
+
+        # Retrieve our fixup functions.
+        generalFixupFn = getGeneralFixupFn { 
+          inherit redistName;
+          args = {inherit manifests; };
+        };
+        indexedFixupFn = getIndexedFixupFn { inherit redistName; };
+
+        # Build a single redistributable package.
         buildRedistPackage =
           pname:
           genericManifestBuilderFn {
@@ -188,6 +228,9 @@ let
               indexedFixupFn
               ;
           };
+
+        # Map our buildRedistPackage function over all the packages in manifests.feature.
+        # This is an empty attrset if manifests.feature is empty, which is what we want.
         redistPackages = trivial.pipe manifests.feature [
           # Get all the package names
           builtins.attrNames
@@ -200,14 +243,11 @@ let
     # CuTensor
     // (
       let
-        # A release is supported if it has a libPath that matches our CUDA version for our platform.
-        # LibPath are not constant across the same release -- one platform may support fewer
-        # CUDA versions than another.
         # redistArch :: Optional String
         redistArch = flags.getRedistArch hostPlatform.system;
         redistName = "cutensor";
         pname = "libcutensor";
-        inherit (config.${redistName}) fixupFns;
+        
         # Our cudaVersion tells us which version of CUDA we're building against.
         # The subdirectories in lib/ tell us which versions of CUDA are supported.
         # Typically the names will look like this:
@@ -218,9 +258,10 @@ let
         # - 12
         # libPath :: String
         libPath = if cudaVersion == "10.2" then cudaVersion else cudaMajorVersion;
-        # Our build for cutensor is actually multiplexed -- we build a cutensor package for each
-        # version of CUDA that cutensor supports.
-        # We do this by filtering out the leaves of the manifest tree which don't contain the libPath we want.
+        
+        # Our build for cutensor is actually multiplexed -- we build a cutensor package for each version of CUDA that
+        # cutensor supports. Currently, we don't know ahead of time what the contents of the lib directory are for
+        # each package, so building these is best-effort.
         # manifests :: { ${version} = { redistrib, feature }; }
         manifests =
           attrsets.filterAttrs
@@ -242,7 +283,9 @@ let
             )
             config.${redistName}.manifests;
 
-        generalFixupFn = final.callPackage fixupFns.generalFixupFn { };
+        # Retrieve our fixup functions.
+        generalFixupFn = getGeneralFixupFn { inherit redistName; };
+        indexedFixupFn = getIndexedFixupFn { inherit redistName; };
 
         redistPackages =
           attrsets.mapAttrs'
@@ -254,6 +297,7 @@ let
                   pname
                   redistName
                   generalFixupFn
+                  indexedFixupFn
                   libPath
                   ;
               };
@@ -289,7 +333,7 @@ trivial.pipe config.versions [
     cudaVersion: {
       name = mkVersionedPackageName "cudaPackages" cudaVersion;
       value =
-        lib.recurseIntoAttrs (
+        attrsets.recurseIntoAttrs (
           makeScopeWithSplicing' {
             otherSplices = generateSplicesForMkScope "cudaPackages";
             f = makeCudaPackages cudaVersion;
@@ -300,6 +344,7 @@ trivial.pipe config.versions [
         };
     }
   ))
+  # Make sure not to recurse into config
   builtins.listToAttrs
 ]
 
