From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: Avoid lib.converge
Date: Thu, 21 Dec 2023 02:26:19 +0000
Message-ID: <275760.patch.f61df99302ee@nixpkgs.nixlore.dev>
In-Reply-To: <275760@nixpkgs.nixlore.dev>
References: <275760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275760/commits/f61df99302ee6e69f0c76e94b26f8d7c9ad4fdc2
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function is inefficient, it shouldn't be used
---
 nixos/modules/services/search/opensearch.nix  |  3 ++-
 .../ruby-modules/bundled-common/functions.nix | 19 ++++++++++++-------
 .../google-cloud-sdk/withExtraComponents.nix  | 15 ++++++++++++---
 3 files changed, 26 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
index 3c054b6d7caa..054b51a65fbb 100644
--- a/nixos/modules/services/search/opensearch.nix
+++ b/nixos/modules/services/search/opensearch.nix
@@ -114,7 +114,8 @@ in
     dataDir = lib.mkOption {
       type = lib.types.path;
       default = "/var/lib/opensearch";
-      apply = converge (removeSuffix "/");
+      # Remove all trailing `/`s
+      apply = str: head (builtins.split "/+$" str);
       description = lib.mdDoc ''
         Data directory for OpenSearch. If you change this, you need to
         manually create the directory. You also need to create the
diff --git a/pkgs/development/ruby-modules/bundled-common/functions.nix b/pkgs/development/ruby-modules/bundled-common/functions.nix
index 57a10dadc400..258b4ae429d2 100644
--- a/pkgs/development/ruby-modules/bundled-common/functions.nix
+++ b/pkgs/development/ruby-modules/bundled-common/functions.nix
@@ -32,14 +32,19 @@ in rec {
       platformGems = filterAttrs (_: platformMatches ruby) gemset;
       directlyMatchingGems = filterAttrs (_: groupMatches groups) platformGems;
 
-      expandDependencies = gems:
-        let
-          depNames = concatMap (gem: gem.dependencies or []) (attrValues gems);
-          deps = getAttrs depNames platformGems;
-        in
-          gems // deps;
+      withKeys = map (key: {
+        inherit key;
+        gem = platformGems.${key};
+      });
+
+      closure = builtins.genericClosure {
+        startSet = withKeys (lib.attrNames directlyMatchingGems);
+        operator = values: withKeys (values.gem.dependencies or []);
+      };
     in
-      converge expandDependencies directlyMatchingGems;
+      lib.listToAttrs (map (value:
+        lib.nameValuePair value.key value.gem
+      ) closure);
 
   platformMatches = {rubyEngine, version, ...}: attrs: (
   !(attrs ? platforms) ||
diff --git a/pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix b/pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix
index b65b5700c607..3fef5f5b08ed 100644
--- a/pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix
@@ -11,9 +11,18 @@ let
     builtins.filter (drv: !(builtins.elem drv preInstalledComponents));
 
   # Recursively build a list of components with their dependencies
-  # TODO this could be made faster, it checks the dependencies too many times
-  findDepsRecursive = lib.converge
-    (drvs: lib.unique (drvs ++ (builtins.concatMap (drv: drv.dependencies) drvs)));
+  findDepsRecursive = drvs:
+    let
+      addKeys = map (drv: {
+        key = drv.outPath;
+        inherit drv;
+      });
+      closure = builtins.genericClosure {
+        startSet = addKeys drvs;
+        operator = value: addKeys value.drv.dependencies;
+      };
+    in
+    map (value: value.drv) closure;
 
   # Components to install by default
   defaultComponents = with components; [ alpha beta ];
