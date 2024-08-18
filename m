From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] nixos/services.jupyter: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:27 +0000
Message-ID: <335603.patch.5134f4b55cb2@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/5134f4b55cb2305dde6b35b06d4c59a9efa54554
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/development/jupyter/default.nix  | 55 +++++++++----------
 1 file changed, 26 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
index 561ea86ea18b..b3991fa4c268 100644
--- a/nixos/modules/services/development/jupyter/default.nix
+++ b/nixos/modules/services/development/jupyter/default.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.jupyter;
@@ -21,13 +18,13 @@ let
   '';
 
 in {
-  meta.maintainers = with maintainers; [ aborsu ];
+  meta.maintainers = with lib.maintainers; [ aborsu ];
 
   options.services.jupyter = {
-    enable = mkEnableOption "Jupyter development server";
+    enable = lib.mkEnableOption "Jupyter development server";
 
-    ip = mkOption {
-      type = types.str;
+    ip = lib.mkOption {
+      type = lib.types.str;
       default = "localhost";
       description = ''
         IP address Jupyter will be listening on.
@@ -37,10 +34,10 @@ in {
     # NOTE: We don't use top-level jupyter because we don't
     # want to pass in JUPYTER_PATH but use .environment instead,
     # saving a rebuild.
-    package = mkPackageOption pkgs [ "python3" "pkgs" "notebook" ] { };
+    package = lib.mkPackageOption pkgs [ "python3" "pkgs" "notebook" ] { };
 
-    command = mkOption {
-      type = types.str;
+    command = lib.mkOption {
+      type = lib.types.str;
       default = "jupyter-notebook";
       example = "jupyter-lab";
       description = ''
@@ -49,24 +46,24 @@ in {
        '';
     };
 
-    port = mkOption {
-      type = types.port;
+    port = lib.mkOption {
+      type = lib.types.port;
       default = 8888;
       description = ''
         Port number Jupyter will be listening on.
       '';
     };
 
-    notebookDir = mkOption {
-      type = types.str;
+    notebookDir = lib.mkOption {
+      type = lib.types.str;
       default = "~/";
       description = ''
         Root directory for notebooks.
       '';
     };
 
-    user = mkOption {
-      type = types.str;
+    user = lib.mkOption {
+      type = lib.types.str;
       default = "jupyter";
       description = ''
         Name of the user used to run the jupyter service.
@@ -76,8 +73,8 @@ in {
       example = "aborsu";
     };
 
-    group = mkOption {
-      type = types.str;
+    group = lib.mkOption {
+      type = lib.types.str;
       default = "jupyter";
       description = ''
         Name of the group used to run the jupyter service.
@@ -86,8 +83,8 @@ in {
       example = "users";
     };
 
-    password = mkOption {
-      type = types.str;
+    password = lib.mkOption {
+      type = lib.types.str;
       description = ''
         Password to use with notebook.
         Can be generated using:
@@ -102,21 +99,21 @@ in {
       example = "'sha1:1b961dc713fb:88483270a63e57d18d43cf337e629539de1436ba'";
     };
 
-    notebookConfig = mkOption {
-      type = types.lines;
+    notebookConfig = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       description = ''
         Raw jupyter config.
       '';
     };
 
-    kernels = mkOption {
-      type = types.nullOr (types.attrsOf(types.submodule (import ./kernel-options.nix {
+    kernels = lib.mkOption {
+      type = lib.types.nullOr (lib.types.attrsOf(lib.types.submodule (import ./kernel-options.nix {
         inherit lib pkgs;
       })));
 
       default = null;
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           python3 = let
             env = (pkgs.python3.withPackages (pythonPackages: with pythonPackages; [
@@ -153,8 +150,8 @@ in {
     };
   };
 
-  config = mkMerge [
-    (mkIf cfg.enable  {
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable  {
       systemd.services.jupyter = {
         description = "Jupyter development server";
 
@@ -183,10 +180,10 @@ in {
         };
       };
     })
-    (mkIf (cfg.enable && (cfg.group == "jupyter")) {
+    (lib.mkIf (cfg.enable && (cfg.group == "jupyter")) {
       users.groups.jupyter = {};
     })
-    (mkIf (cfg.enable && (cfg.user == "jupyter")) {
+    (lib.mkIf (cfg.enable && (cfg.user == "jupyter")) {
       users.extraUsers.jupyter = {
         extraGroups = [ cfg.group ];
         home = "/var/lib/jupyter";
