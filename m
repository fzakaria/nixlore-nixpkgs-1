From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] nixos/services.jupyterhub: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:29 +0000
Message-ID: <335603.patch.df4401eac86f@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/df4401eac86fcc7528f02f143aa802997ab9a562
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/jupyterhub/default.nix        | 53 +++++++++----------
 1 file changed, 25 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/development/jupyterhub/default.nix b/nixos/modules/services/development/jupyterhub/default.nix
index d9a37ad915d4..196d4aafabd4 100644
--- a/nixos/modules/services/development/jupyterhub/default.nix
+++ b/nixos/modules/services/development/jupyterhub/default.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.jupyterhub;
@@ -27,13 +24,13 @@ let
     ${cfg.extraConfig}
   '';
 in {
-  meta.maintainers = with maintainers; [ costrouc ];
+  meta.maintainers = with lib.maintainers; [ costrouc ];
 
   options.services.jupyterhub = {
-    enable = mkEnableOption "Jupyterhub development server";
+    enable = lib.mkEnableOption "Jupyterhub development server";
 
-    authentication = mkOption {
-      type = types.str;
+    authentication = lib.mkOption {
+      type = lib.types.str;
       default = "jupyterhub.auth.PAMAuthenticator";
       description = ''
         Jupyterhub authentication to use
@@ -43,8 +40,8 @@ in {
       '';
     };
 
-    spawner = mkOption {
-      type = types.str;
+    spawner = lib.mkOption {
+      type = lib.types.str;
       default = "systemdspawner.SystemdSpawner";
       description = ''
         Jupyterhub spawner to use
@@ -54,8 +51,8 @@ in {
       '';
     };
 
-    extraConfig = mkOption {
-      type = types.lines;
+    extraConfig = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       description = ''
         Extra contents appended to the jupyterhub configuration
@@ -72,13 +69,13 @@ in {
       '';
     };
 
-    jupyterhubEnv = mkOption {
-      type = types.package;
+    jupyterhubEnv = lib.mkOption {
+      type = lib.types.package;
       default = pkgs.python3.withPackages (p: with p; [
         jupyterhub
         jupyterhub-systemdspawner
       ]);
-      defaultText = literalExpression ''
+      defaultText = lib.literalExpression ''
         pkgs.python3.withPackages (p: with p; [
           jupyterhub
           jupyterhub-systemdspawner
@@ -94,13 +91,13 @@ in {
       '';
     };
 
-    jupyterlabEnv = mkOption {
-      type = types.package;
+    jupyterlabEnv = lib.mkOption {
+      type = lib.types.package;
       default = pkgs.python3.withPackages (p: with p; [
         jupyterhub
         jupyterlab
       ]);
-      defaultText = literalExpression ''
+      defaultText = lib.literalExpression ''
         pkgs.python3.withPackages (p: with p; [
           jupyterhub
           jupyterlab
@@ -117,13 +114,13 @@ in {
       '';
     };
 
-    kernels = mkOption {
-      type = types.nullOr (types.attrsOf(types.submodule (import ../jupyter/kernel-options.nix {
+    kernels = lib.mkOption {
+      type = lib.types.nullOr (lib.types.attrsOf(lib.types.submodule (import ../jupyter/kernel-options.nix {
         inherit lib pkgs;
       })));
 
       default = null;
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           python3 = let
             env = (pkgs.python3.withPackages (pythonPackages: with pythonPackages; [
@@ -156,24 +153,24 @@ in {
       '';
     };
 
-    port = mkOption {
-      type = types.port;
+    port = lib.mkOption {
+      type = lib.types.port;
       default = 8000;
       description = ''
         Port number Jupyterhub will be listening on
       '';
     };
 
-    host = mkOption {
-      type = types.str;
+    host = lib.mkOption {
+      type = lib.types.str;
       default = "0.0.0.0";
       description = ''
         Bind IP JupyterHub will be listening on
       '';
     };
 
-    stateDirectory = mkOption {
-      type = types.str;
+    stateDirectory = lib.mkOption {
+      type = lib.types.str;
       default = "jupyterhub";
       description = ''
         Directory for jupyterhub state (token + database)
@@ -181,8 +178,8 @@ in {
     };
   };
 
-  config = mkMerge [
-    (mkIf cfg.enable  {
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable  {
       systemd.services.jupyterhub = {
         description = "Jupyterhub development server";
 
