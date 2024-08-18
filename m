From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] nixos/services.jupyter.kernels: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:28 +0000
Message-ID: <335603.patch.a986e3c10a26@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/a986e3c10a263569ea4dfb909cb45648fc807a23
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/jupyter/kernel-options.nix    | 39 +++++++++----------
 1 file changed, 18 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/development/jupyter/kernel-options.nix b/nixos/modules/services/development/jupyter/kernel-options.nix
index 8a91125e6cce..421e1a0cf51d 100644
--- a/nixos/modules/services/development/jupyter/kernel-options.nix
+++ b/nixos/modules/services/development/jupyter/kernel-options.nix
@@ -1,17 +1,14 @@
 # Options that can be used for creating a jupyter kernel.
 { lib, pkgs }:
-
-with lib;
-
 {
   freeformType = (pkgs.formats.json { }).type;
 
   options = {
 
-    displayName = mkOption {
-      type = types.str;
+    displayName = lib.mkOption {
+      type = lib.types.str;
       default = "";
-      example = literalExpression ''
+      example = lib.literalExpression ''
         "Python 3"
         "Python 3 for Data Science"
       '';
@@ -20,8 +17,8 @@ with lib;
       '';
     };
 
-    argv = mkOption {
-      type = types.listOf types.str;
+    argv = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       example = [
         "{customEnv.interpreter}"
         "-m"
@@ -34,16 +31,16 @@ with lib;
       '';
     };
 
-    language = mkOption {
-      type = types.str;
+    language = lib.mkOption {
+      type = lib.types.str;
       example = "python";
       description = ''
         Language of the environment. Typically the name of the binary.
       '';
     };
 
-    env = mkOption {
-      type = types.attrsOf types.str;
+    env = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
       default = { };
       example = { OMP_NUM_THREADS = "1"; };
       description = ''
@@ -51,27 +48,27 @@ with lib;
       '';
     };
 
-    logo32 = mkOption {
-      type = types.nullOr types.path;
+    logo32 = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
-      example = literalExpression ''"''${env.sitePackages}/ipykernel/resources/logo-32x32.png"'';
+      example = lib.literalExpression ''"''${env.sitePackages}/ipykernel/resources/logo-32x32.png"'';
       description = ''
         Path to 32x32 logo png.
       '';
     };
-    logo64 = mkOption {
-      type = types.nullOr types.path;
+    logo64 = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
-      example = literalExpression ''"''${env.sitePackages}/ipykernel/resources/logo-64x64.png"'';
+      example = lib.literalExpression ''"''${env.sitePackages}/ipykernel/resources/logo-64x64.png"'';
       description = ''
         Path to 64x64 logo png.
       '';
     };
 
-    extraPaths = mkOption {
-      type = types.attrsOf types.path;
+    extraPaths = lib.mkOption {
+      type = lib.types.attrsOf lib.types.path;
       default = { };
-      example = literalExpression ''"{ examples = ''${env.sitePack}/IRkernel/kernelspec/kernel.js"; }'';
+      example = lib.literalExpression ''"{ examples = ''${env.sitePack}/IRkernel/kernelspec/kernel.js"; }'';
       description = ''
         Extra paths to link in kernel directory
       '';
