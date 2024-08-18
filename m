From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/44] nixos/services.kubernetes.addonManager: remove `with lib;`
Date: Sun, 18 Aug 2024 17:18:09 +0000
Message-ID: <335647.patch.42a84adc1c43@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647/commits/42a84adc1c43fc3d1c31718ea35d826c2b8e0edb
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/kubernetes/addon-manager.nix      | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/addon-manager.nix b/nixos/modules/services/cluster/kubernetes/addon-manager.nix
index 522cb0dd16da..af4346d3c3ce 100644
--- a/nixos/modules/services/cluster/kubernetes/addon-manager.nix
+++ b/nixos/modules/services/cluster/kubernetes/addon-manager.nix
@@ -1,17 +1,14 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   top = config.services.kubernetes;
   cfg = top.addonManager;
 
-  isRBACEnabled = elem "RBAC" top.apiserver.authorizationMode;
+  isRBACEnabled = lib.elem "RBAC" top.apiserver.authorizationMode;
 
   addons = pkgs.runCommand "kubernetes-addons" { } ''
     mkdir -p $out
     # since we are mounting the addons to the addon manager, they need to be copied
-    ${concatMapStringsSep ";" (a: "cp -v ${a}/* $out/") (mapAttrsToList (name: addon:
+    ${lib.concatMapStringsSep ";" (a: "cp -v ${a}/* $out/") (lib.mapAttrsToList (name: addon:
       pkgs.writeTextDir "${name}.json" (builtins.toJSON addon)
     ) (cfg.addons))}
   '';
@@ -20,14 +17,14 @@ in
   ###### interface
   options.services.kubernetes.addonManager = with lib.types; {
 
-    bootstrapAddons = mkOption {
+    bootstrapAddons = lib.mkOption {
       description = ''
         Bootstrap addons are like regular addons, but they are applied with cluster-admin rights.
         They are applied at addon-manager startup only.
       '';
       default = { };
       type = attrsOf attrs;
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           "my-service" = {
             "apiVersion" = "v1";
@@ -42,11 +39,11 @@ in
       '';
     };
 
-    addons = mkOption {
+    addons = lib.mkOption {
       description = "Kubernetes addons (any kind of Kubernetes resource can be an addon).";
       default = { };
       type = attrsOf (either attrs (listOf attrs));
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           "my-service" = {
             "apiVersion" = "v1";
@@ -62,11 +59,11 @@ in
       '';
     };
 
-    enable = mkEnableOption "Kubernetes addon manager";
+    enable = lib.mkEnableOption "Kubernetes addon manager";
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.etc."kubernetes/addons".source = "${addons}/";
 
     systemd.services.kube-addon-manager = {
@@ -89,7 +86,7 @@ in
       };
     };
 
-    services.kubernetes.addonManager.bootstrapAddons = mkIf isRBACEnabled
+    services.kubernetes.addonManager.bootstrapAddons = lib.mkIf isRBACEnabled
     (let
       name = "system:kube-addon-manager";
       namespace = "kube-system";
