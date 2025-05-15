From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] test.cuda.db: init tensorrt
Date: Thu, 15 May 2025 02:44:11 +0000
Message-ID: <407233.patch.559d767f62fd@nixpkgs.nixlore.dev>
In-Reply-To: <407233@nixpkgs.nixlore.dev>
References: <407233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407233/commits/559d767f62fd3d87ecbdcf6a4f40c4afb8b5d00f
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/db/default.nix  |  5 +++++
 .../cuda-modules/db/release_file.nix          | 22 +++++++++++++++++++
 pkgs/development/cuda-modules/db/schema.nix   | 15 +++++++++++++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/db/release_file.nix

diff --git a/pkgs/development/cuda-modules/db/default.nix b/pkgs/development/cuda-modules/db/default.nix
index 7b5350246d40..31ff7d0178cf 100644
--- a/pkgs/development/cuda-modules/db/default.nix
+++ b/pkgs/development/cuda-modules/db/default.nix
@@ -19,6 +19,7 @@ let
       lib.optionals (lib.pathIsDirectory manifestsDir) manifests
     ) (builtins.attrNames (builtins.readDir root));
   jsonToModule = import ./json.nix { inherit lib; };
+  parseReleasesFile = import ./release_file.nix { inherit lib; };
 in
 {
   manifests ? intreeManifests, # :: List Path
@@ -26,10 +27,14 @@ in
 }:
 let
   manifestModules = builtins.map jsonToModule manifests;
+  releasesModules = builtins.map parseReleasesFile [
+    ../tensorrt/releases.nix
+  ];
 in
 evalModules {
   modules =
     extraModules
+    ++ releasesModules
     ++ manifestModules
     ++ [
       ./schema.nix
diff --git a/pkgs/development/cuda-modules/db/release_file.nix b/pkgs/development/cuda-modules/db/release_file.nix
new file mode 100644
index 000000000000..2892eab55e37
--- /dev/null
+++ b/pkgs/development/cuda-modules/db/release_file.nix
@@ -0,0 +1,22 @@
+# NOTE: belongs in cudaLib
+# NOTE: cf. tensorrt/releases.nix for a sample input
+# NOTE: included in db/default.nix
+{
+  lib ? import ../../../../lib,
+}:
+
+arg:
+
+let
+  attrs = if builtins.isPath arg then import arg else arg;
+in
+
+assert lib.isAttrs attrs;
+assert lib.all (child: child ? releases) (lib.attrValues attrs);
+
+{
+  recipes = lib.mapAttrs (name: { releases }: {
+    name = lib.mkDefault name;
+    platforms = lib.genAttrs (builtins.attrNames releases) (_: "");
+  }) attrs;
+}
diff --git a/pkgs/development/cuda-modules/db/schema.nix b/pkgs/development/cuda-modules/db/schema.nix
index 670365f6d433..c8ebf285b072 100644
--- a/pkgs/development/cuda-modules/db/schema.nix
+++ b/pkgs/development/cuda-modules/db/schema.nix
@@ -114,6 +114,7 @@ in
         default = "https://developer.download.nvidia.com/compute/";
       };
     };
+  # Fill in the gaps
   config = {
     licenses =
       let
@@ -134,6 +135,20 @@ in
           distribution_path = lib.mkDefault null;
           license_path = lib.mkDefault null;
         };
+        "NvidiaProprietary" = {
+          compiled = lib.licenses.unfree // {
+            shortName = "NvidiaProprietary";
+            spdxId = "LicenseRef-NvidiaProprietary"; # Shows up e.g. in TensorRT's doc/Acknowledgements.txt
+            url = lib.mkDefault null;
+          };
+          distribution_path = lib.mkDefault null;
+          license_path = lib.mkDefault null;
+        };
+      };
+    recipes = {
+      tensorrt = {
+        license = "NvidiaProprietary";
       };
+    };
   };
 }
