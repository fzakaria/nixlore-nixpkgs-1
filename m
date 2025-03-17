From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ociTools: use lib.extendMkDerivation
Date: Mon, 17 Mar 2025 10:13:22 +0000
Message-ID: <390624.patch.77af9e0b70a2@nixpkgs.nixlore.dev>
In-Reply-To: <390624@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624/commits/77af9e0b70a20d4dff36c6e2cf7d6b067a88a13e
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/oci/default.nix | 68 ++++++++++++++++--------------
 1 file changed, 37 insertions(+), 31 deletions(-)

diff --git a/pkgs/build-support/oci/default.nix b/pkgs/build-support/oci/default.nix
index 77fb931926ad..9b136c882e6e 100644
--- a/pkgs/build-support/oci/default.nix
+++ b/pkgs/build-support/oci/default.nix
@@ -24,40 +24,46 @@ rec {
       - `tarball`: The output will be a tarball of an OCI directory.
   */
   toOCIImage =
-    {
-      docker-tarball,
-      name ? null,
-      outputFormat ? "directory",
-    }:
-    let
-      outputName =
-        if name != null then
-          name
-        else if lib.hasAttr "name" docker-tarball then
-          "${lib.strings.removeSuffix ".tar.gz" docker-tarball.name}-oci"
-        else
-          throw "The `name` argument attribute must be provided if the `docker-tarball` input does not have a `name` attribute";
+    lib.extendMkDerivation {
+      constructDrv = stdenvNoCC.mkDerivation;
+      excludeDrvArgNames = [ "docker-tarball" "name" "outputFormat" ];
+      extendDrvArgs =
+        finalAttrs:
+        { docker-tarball
+        , name ? null
+        , outputFormat ? "directory"
+        ,
+        }@args:
+        let
+          outputName =
+            if name != null then
+              name
+            else if lib.hasAttr "name" docker-tarball then
+              "${lib.strings.removeSuffix ".tar.gz" docker-tarball.name}-oci"
+            else
+              throw "The `name` argument attribute must be provided if the `docker-tarball` input does not have a `name` attribute";
 
-      skopeoOutputFormats = {
-        directory = "oci";
-        tarball = "oci-archive";
-      };
-      skopeoOutputFormat =
-        skopeoOutputFormats."${outputFormat}"
-          or (throw "`outputFormat` must be one of: ${lib.concatStringsSep ", " (lib.attrNames skopeoOutputFormats)}");
-    in
-    stdenvNoCC.mkDerivation {
-      name = outputName;
-      src = docker-tarball;
-      dontUnpack = true;
-      nativeBuildInputs = [ skopeo ];
-      buildPhase = ''
-        runHook preBuild
+          skopeoOutputFormats = {
+            directory = "oci";
+            tarball = "oci-archive";
+          };
+          skopeoOutputFormat =
+            skopeoOutputFormats."${outputFormat}"
+              or (throw "`outputFormat` must be one of: ${lib.concatStringsSep ", " (lib.attrNames skopeoOutputFormats)}");
+        in
+        stdenvNoCC.mkDerivation {
+          name = outputName;
+          src = docker-tarball;
+          dontUnpack = true;
+          nativeBuildInputs = [ skopeo ];
+          buildPhase = ''
+            runHook preBuild
 
-        skopeo copy docker-archive:$src ${skopeoOutputFormat}:$out --insecure-policy --tmpdir .
+            skopeo copy docker-archive:$src ${skopeoOutputFormat}:$out --insecure-policy --tmpdir .
 
-        runHook postBuild
-      '';
+            runHook postBuild
+          '';
+        };
     };
 
   # Convenience bindings for drop-in compatibility with `dockerTools`.
