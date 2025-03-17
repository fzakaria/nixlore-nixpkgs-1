From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] ociTools: rework superfluous recursion
Date: Mon, 17 Mar 2025 10:13:23 +0000
Message-ID: <390624.patch.69308a87138a@nixpkgs.nixlore.dev>
In-Reply-To: <390624@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624/commits/69308a87138ab50f174136440f63d80f086f8bc4
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/oci/default.nix | 87 +++++++++++++++---------------
 1 file changed, 45 insertions(+), 42 deletions(-)

diff --git a/pkgs/build-support/oci/default.nix b/pkgs/build-support/oci/default.nix
index 9b136c882e6e..a483661332cd 100644
--- a/pkgs/build-support/oci/default.nix
+++ b/pkgs/build-support/oci/default.nix
@@ -8,8 +8,7 @@
   runCommand,
   nixosTests,
 }:
-
-rec {
+let
   /*
     toOCIImage is a generic conversion tool for converting Docker-style tarballs
     into OCI images (directories or tarballs).
@@ -23,48 +22,51 @@ rec {
       - `directory`: The output will be an OCI directory.
       - `tarball`: The output will be a tarball of an OCI directory.
   */
-  toOCIImage =
-    lib.extendMkDerivation {
-      constructDrv = stdenvNoCC.mkDerivation;
-      excludeDrvArgNames = [ "docker-tarball" "name" "outputFormat" ];
-      extendDrvArgs =
-        finalAttrs:
-        { docker-tarball
-        , name ? null
-        , outputFormat ? "directory"
-        ,
-        }@args:
-        let
-          outputName =
-            if name != null then
-              name
-            else if lib.hasAttr "name" docker-tarball then
-              "${lib.strings.removeSuffix ".tar.gz" docker-tarball.name}-oci"
-            else
-              throw "The `name` argument attribute must be provided if the `docker-tarball` input does not have a `name` attribute";
+  toOCIImage = lib.extendMkDerivation {
+    constructDrv = stdenvNoCC.mkDerivation;
+    excludeDrvArgNames = [
+      "docker-tarball"
+      "name"
+      "outputFormat"
+    ];
+    extendDrvArgs =
+      finalAttrs:
+      {
+        docker-tarball,
+        name ? null,
+        outputFormat ? "directory",
+      }:
+      let
+        outputName =
+          if name != null then
+            name
+          else if lib.hasAttr "name" docker-tarball then
+            "${lib.strings.removeSuffix ".tar.gz" docker-tarball.name}-oci"
+          else
+            throw "The `name` argument attribute must be provided if the `docker-tarball` input does not have a `name` attribute";
 
-          skopeoOutputFormats = {
-            directory = "oci";
-            tarball = "oci-archive";
-          };
-          skopeoOutputFormat =
-            skopeoOutputFormats."${outputFormat}"
-              or (throw "`outputFormat` must be one of: ${lib.concatStringsSep ", " (lib.attrNames skopeoOutputFormats)}");
-        in
-        stdenvNoCC.mkDerivation {
-          name = outputName;
-          src = docker-tarball;
-          dontUnpack = true;
-          nativeBuildInputs = [ skopeo ];
-          buildPhase = ''
-            runHook preBuild
+        skopeoOutputFormats = {
+          directory = "oci";
+          tarball = "oci-archive";
+        };
+        skopeoOutputFormat =
+          skopeoOutputFormats."${outputFormat}"
+            or (throw "`outputFormat` must be one of: ${lib.concatStringsSep ", " (lib.attrNames skopeoOutputFormats)}");
+      in
+      stdenvNoCC.mkDerivation {
+        name = outputName;
+        src = docker-tarball;
+        dontUnpack = true;
+        nativeBuildInputs = [ skopeo ];
+        buildPhase = ''
+          runHook preBuild
 
-            skopeo copy docker-archive:$src ${skopeoOutputFormat}:$out --insecure-policy --tmpdir .
+          skopeo copy docker-archive:$src ${skopeoOutputFormat}:$out --insecure-policy --tmpdir .
 
-            runHook postBuild
-          '';
-        };
-    };
+          runHook postBuild
+        '';
+      };
+  };
 
   # Convenience bindings for drop-in compatibility with `dockerTools`.
   mkDockerToolsDropin =
@@ -78,7 +80,8 @@ rec {
       }
       // (args.extraOCIArgs or { })
     );
-
+in
+{
   buildImage = mkDockerToolsDropin "buildImage";
   buildLayeredImage = mkDockerToolsDropin "buildLayeredImage";
 
