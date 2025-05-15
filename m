From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] tests.cuda.db: init
Date: Thu, 15 May 2025 02:44:10 +0000
Message-ID: <407233.patch.91d9cdfc0446@nixpkgs.nixlore.dev>
In-Reply-To: <407233@nixpkgs.nixlore.dev>
References: <407233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407233/commits/91d9cdfc044653bebf3e24b7f4850a7261aed31a
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original motivation behind using evalModules in cudaPackages
was to ensure that the Data used to generate the package set
can be evaluated (& inspected) in its entirety. This focus was lost in implementation
---
 pkgs/development/cuda-modules/db/default.nix  |  40 +++++
 pkgs/development/cuda-modules/db/json.nix     | 125 ++++++++++++++++
 pkgs/development/cuda-modules/db/schema.nix   | 139 ++++++++++++++++++
 .../modules/generic/manifests/default.nix     |  13 +-
 .../generic/manifests/redistrib/manifest.nix  |  12 +-
 .../generic/manifests/redistrib/release.nix   |   7 +-
 pkgs/test/cuda/default.nix                    |   5 +
 7 files changed, 332 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/db/default.nix
 create mode 100644 pkgs/development/cuda-modules/db/json.nix
 create mode 100644 pkgs/development/cuda-modules/db/schema.nix

diff --git a/pkgs/development/cuda-modules/db/default.nix b/pkgs/development/cuda-modules/db/default.nix
new file mode 100644
index 000000000000..7b5350246d40
--- /dev/null
+++ b/pkgs/development/cuda-modules/db/default.nix
@@ -0,0 +1,40 @@
+let
+  lib = import ../../../../lib;
+  inherit (lib) evalModules;
+
+  # NOTE: move to cudaLib
+  intreeManifests =
+    let
+      root = ../.;
+    in
+    lib.concatMap (
+      name:
+      let
+        manifestsDir = root + "/${name}/manifests";
+        children = lib.attrsToList (builtins.readDir manifestsDir);
+        isManifest = { name, value }: value == "regular" && lib.hasSuffix ".json" name;
+        entToPath = { name, ... }: manifestsDir + "/${name}";
+        manifests = map entToPath (builtins.filter isManifest children);
+      in
+      lib.optionals (lib.pathIsDirectory manifestsDir) manifests
+    ) (builtins.attrNames (builtins.readDir root));
+  jsonToModule = import ./json.nix { inherit lib; };
+in
+{
+  manifests ? intreeManifests, # :: List Path
+  extraModules ? [ ],
+}:
+let
+  manifestModules = builtins.map jsonToModule manifests;
+in
+evalModules {
+  modules =
+    extraModules
+    ++ manifestModules
+    ++ [
+      ./schema.nix
+    ];
+}
+// {
+  inherit intreeManifests;
+}
diff --git a/pkgs/development/cuda-modules/db/json.nix b/pkgs/development/cuda-modules/db/json.nix
new file mode 100644
index 000000000000..612bbff2563e
--- /dev/null
+++ b/pkgs/development/cuda-modules/db/json.nix
@@ -0,0 +1,125 @@
+# NOTE: belongs in cudaLib
+{
+  lib ? import ../../../../lib,
+}:
+path:
+
+let
+  platformsMap = {
+    "source".platforms = lib.platforms.all;
+    "linux-aarch64".platforms = [ "aarch64-linux" ];
+    "linux-all".platforms = lib.platforms.linux;
+    "linux-ppc64le".platforms = [ "powerpc64le-linux" ];
+    "linux-sbsa".platforms = [ "aarch64-linux" ];
+    "linux-x86_64".platforms = [ "x86_64-linux" ];
+    "windows-x86_64".platforms = lib.platforms.windows;
+  };
+  known.platforms = builtins.attrNames platformsMap;
+  known.badProducts = [
+    "cudnn-v8-9-cuda-12"
+    "cudnn-v8-9-cuda-11"
+    null
+  ];
+  known.products = [
+    "cuda"
+    "cudnn"
+    "cutensor"
+  ];
+  known.toplevel = [
+    "release_date"
+    "release_label"
+    "release_product"
+  ];
+  looksLikePackage =
+    name: p:
+    !(builtins.elem name known.toplevel)
+    && builtins.isAttrs p
+    && builtins.any (lib.flip builtins.elem known.platforms) (builtins.attrNames p);
+  licenseOf =
+    pname: rawPackage:
+    if rawPackage.license != null then
+      rawPackage.license
+    else if productName == "cuda" then
+      lib.licenses.nvidiaCudaRedist.shortName
+    else if productName != null then
+      productName
+    else
+      null;
+  evaluated = lib.evalModules {
+    modules = [
+      (builtins.fromJSON (builtins.readFile path))
+      (import ../modules/generic/manifests/redistrib/manifest.nix { inherit lib; })
+    ];
+  };
+  raw = evaluated.config;
+  concatMapRaw = lib.flip lib.concatMap (lib.attrsToList raw);
+  concatMapAttrsRaw = lib.flip lib.concatMapAttrs raw;
+  productName =
+    if builtins.elem raw.release_product known.badProducts then
+      builtins.head (
+        lib.optionals (raw.release_product != null)
+          # Cf. cudnn circa 8.9 (e.g. cudnn-v8-9-cuda-12)
+          (lib.splitString "-" raw.release_product)
+        ++ concatMapRaw (
+          { name, value }:
+          let
+            rawPackage = value;
+          in
+          lib.optionals (looksLikePackage name rawPackage) (
+            lib.optionals (builtins.elem name known.products) [
+              name
+            ]
+          )
+        )
+        ++ [ null ]
+      )
+    else
+      raw.release_product;
+
+  mkDefaultHarder = lib.mkOverride 900;
+in
+{
+  recipes = concatMapAttrsRaw (
+    name: rawPackage:
+    let
+      license = licenseOf name rawPackage;
+    in
+    lib.optionalAttrs (looksLikePackage name rawPackage) {
+      ${name} =
+        {
+          license = if rawPackage.license != null then license else lib.mkDefault license;
+          platforms = lib.genAttrs (builtins.concatMap (
+            nv-platform: platformsMap.${nv-platform}.platforms or [ ]
+          ) (builtins.attrNames rawPackage)) (_: "");
+        }
+        // lib.optionalAttrs (rawPackage.name != null) {
+          name =
+            let
+              # Handle inconsistencies like "Imex" v. "Nvidia-Imex"
+              prioByLength =
+                maxPrio: s:
+                lib.mkOverride (lib.modules.defaultOverridePriority - (lib.min maxPrio (lib.stringLength s))) s;
+            in
+            prioByLength 40 rawPackage.name;
+        };
+    }
+  );
+  licenses = concatMapAttrsRaw (
+    name: rawPackage:
+    let
+      shortName = licenseOf name rawPackage;
+    in
+    lib.optionalAttrs (looksLikePackage name rawPackage && shortName != null) {
+      ${shortName} =
+        {
+          license_path = lib.mkDefault "${name}/LICENSE.txt";
+        }
+        // lib.optionalAttrs (productName != null) {
+          distribution_path = mkDefaultHarder "${productName}/redist/";
+        }
+        // lib.optionalAttrs (rawPackage.license_path != null) {
+          license_path = rawPackage.license_path;
+        };
+    }
+  );
+}
diff --git a/pkgs/development/cuda-modules/db/schema.nix b/pkgs/development/cuda-modules/db/schema.nix
new file mode 100644
index 000000000000..670365f6d433
--- /dev/null
+++ b/pkgs/development/cuda-modules/db/schema.nix
@@ -0,0 +1,139 @@
+{ lib, config, ... }:
+let
+  inherit (lib) mkOption;
+  inherit (lib.types)
+    attrsOf
+    nullOr
+    bool
+    str
+    submodule
+    enum
+    ;
+
+  Unit = enum [ "" ];
+  SetOfStr = attrsOf Unit;
+
+  cudb = config;
+in
+{
+  imports = [
+  ];
+  options =
+    let
+      Recipe = submodule (
+        { name, ... }:
+        let
+          pname = name;
+        in
+        {
+          options = {
+            pname = mkOption {
+              type = str;
+              default = pname;
+            };
+            name = mkOption {
+              type = nullOr str;
+              default = null;
+            };
+            platforms = mkOption {
+              type = SetOfStr;
+              default = { };
+              description = "All platforms potentially supported by the package";
+            };
+            license = mkOption {
+              type = enum (builtins.attrNames config.licenses);
+              default = "${pname} EULA";
+              defaultText = "\${pname} EULA";
+            };
+          };
+        }
+      );
+      License = submodule (
+        { name, config, ... }:
+        let
+          shortName = name;
+        in
+        {
+          options = {
+            distribution_path = mkOption {
+              type = nullOr str;
+              example = "cutensor/redist/";
+            };
+            license_path = mkOption {
+              type = nullOr str;
+              # default = "cuda_cudart/LICENSE.txt";
+            };
+            compiled = {
+              fullName = mkOption {
+                type = str;
+                default = config.compiled.shortName;
+                defaultText = "<shortName>";
+              };
+              shortName = mkOption {
+                type = str;
+                default = shortName;
+                defaultText = "<name>";
+              };
+              free = mkOption {
+                type = bool;
+                default = false;
+              };
+              redistributable = mkOption {
+                type = bool;
+                default = true;
+              };
+              deprecated = mkOption {
+                type = bool;
+                default = false;
+              };
+              spdxId = mkOption {
+                type = nullOr str;
+                default = null;
+              };
+              url = mkOption {
+                type = nullOr str;
+                default = "${cudb.base_url}${config.distribution_path}${config.license_path}";
+                defaultText = "\${cudb.base_url}\${distribution_path}\${license_path}";
+              };
+            };
+          };
+        }
+      );
+    in
+    {
+      recipes = mkOption {
+        default = { };
+        type = attrsOf Recipe;
+      };
+      licenses = mkOption {
+        default = { };
+        type = attrsOf License;
+      };
+      base_url = mkOption {
+        type = str;
+        default = "https://developer.download.nvidia.com/compute/";
+      };
+    };
+  config = {
+    licenses =
+      let
+        redist = lib.licenses.nvidiaCudaRedist;
+        legacy = lib.licenses.nvidiaCuda;
+      in
+      {
+        "${redist.shortName}" = {
+          compiled = redist;
+        };
+        "${legacy.shortName}" = {
+          compiled = redist;
+          distribution_path = lib.mkDefault null;
+          license_path = lib.mkDefault null;
+        };
+        "MIT" = {
+          compiled = lib.licenses.mit;
+          distribution_path = lib.mkDefault null;
+          license_path = lib.mkDefault null;
+        };
+      };
+  };
+}
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/default.nix b/pkgs/development/cuda-modules/modules/generic/manifests/default.nix
index c30589af6219..86d8fe2cdce0 100644
--- a/pkgs/development/cuda-modules/modules/generic/manifests/default.nix
+++ b/pkgs/development/cuda-modules/modules/generic/manifests/default.nix
@@ -1,7 +1,18 @@
 { lib, config, ... }:
+let
+  inherit (lib)
+    trivial
+    types
+    ;
+in
 {
   options.generic.manifests = {
     feature = import ./feature/manifest.nix { inherit lib config; };
-    redistrib = import ./redistrib/manifest.nix { inherit lib; };
+
+    redistrib = lib.mkOption {
+      description = "Redistributable manifest is an attribute set which includes a mapping from package name to release";
+      example = trivial.importJSON ../../../cuda/manifests/redistrib_11.5.2.json;
+      type = types.submodule (import ./redistrib/manifest.nix { inherit lib; });
+    };
   };
 }
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix
index b6f765a38a07..3de3e84fb28e 100644
--- a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix
+++ b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix
@@ -1,12 +1,13 @@
 { lib, ... }:
 let
-  inherit (lib) options trivial types;
+  inherit (lib)
+    options
+    types
+    ;
   Release = import ./release.nix { inherit lib; };
 in
-options.mkOption {
-  description = "Redistributable manifest is an attribute set which includes a mapping from package name to release";
-  example = trivial.importJSON ../../../../cuda/manifests/redistrib_11.5.2.json;
-  type = types.submodule {
+{
+  keepIndent = {
     # Allow any attribute name as these will be the package names
     freeformType = types.attrsOf Release.type;
     options = {
@@ -31,3 +32,4 @@ options.mkOption {
     };
   };
 }
+.keepIndent
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix
index 0165ecbb08bc..6ded8f06acef 100644
--- a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix
+++ b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix
@@ -5,7 +5,6 @@ let
 in
 options.mkOption {
   description = "Release is an attribute set which includes a mapping from platform to package";
-  example = (import ./manifest.nix { inherit lib; }).cuda_cccl;
   type = types.submodule {
     # Allow any attribute name as these will be the platform names
     freeformType = types.attrsOf Package.type;
@@ -13,12 +12,14 @@ options.mkOption {
       name = options.mkOption {
         description = "Full name of the package";
         example = "CXX Core Compute Libraries";
-        type = types.str;
+        type = types.nullOr types.str;
+        default = null;
       };
       license = options.mkOption {
         description = "License of the package";
         example = "CUDA Toolkit";
-        type = types.str;
+        type = types.nullOr types.str;
+        default = null;
       };
       license_path = options.mkOption {
         description = "Path to the license of the package";
diff --git a/pkgs/test/cuda/default.nix b/pkgs/test/cuda/default.nix
index bfe5d1c909c1..c9712e91ee0b 100644
--- a/pkgs/test/cuda/default.nix
+++ b/pkgs/test/cuda/default.nix
@@ -2,6 +2,8 @@
   lib,
   recurseIntoAttrs,
 
+  formats,
+
   cudaPackages,
 
   cudaPackages_11_0,
@@ -46,3 +48,6 @@ in
   ))
   recurseIntoAttrs
 ])
+// {
+  db = (formats.json { }).generate "cudb.json" (import ../../development/cuda-modules/db { }).config;
+}
