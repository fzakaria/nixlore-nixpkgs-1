From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/53] nixos/services.networkd-dispatcher: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:36 +0000
Message-ID: <361256.patch.92061e8387aa@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/92061e8387aa2d49fb41fd6f7df8324430199d12
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/networkd-dispatcher.nix        | 29 +++++++++----------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/networking/networkd-dispatcher.nix b/nixos/modules/services/networking/networkd-dispatcher.nix
index 49d5cd545656..dd2f85a97748 100644
--- a/nixos/modules/services/networking/networkd-dispatcher.nix
+++ b/nixos/modules/services/networking/networkd-dispatcher.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.networkd-dispatcher;
@@ -17,13 +14,13 @@ in
   options = {
     services.networkd-dispatcher = {
 
-      enable = mkEnableOption ''
+      enable = lib.mkEnableOption ''
         Networkd-dispatcher service for systemd-networkd connection status
         change. See [upstream instructions](https://gitlab.com/craftyguy/networkd-dispatcher)
         for usage
       '';
 
-      rules = mkOption {
+      rules = lib.mkOption {
         default = { };
         example = lib.literalExpression ''
           { "restart-tor" = {
@@ -44,12 +41,12 @@ in
           [upstream instructions](https://gitlab.com/craftyguy/networkd-dispatcher)
           for an introduction and example scripts.
         '';
-        type = types.attrsOf (
-          types.submodule {
+        type = lib.types.attrsOf (
+          lib.types.submodule {
             options = {
-              onState = mkOption {
-                type = types.listOf (
-                  types.enum [
+              onState = lib.mkOption {
+                type = lib.types.listOf (
+                  lib.types.enum [
                     "routable"
                     "dormant"
                     "no-carrier"
@@ -67,8 +64,8 @@ in
                   for a description of the specific state type.
                 '';
               };
-              script = mkOption {
-                type = types.lines;
+              script = lib.mkOption {
+                type = lib.types.lines;
                 description = ''
                   Shell commands executed on specified operational states.
                 '';
@@ -78,19 +75,19 @@ in
         );
       };
 
-      extraArgs = mkOption {
-        type = types.listOf types.str;
+      extraArgs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = ''
           Extra arguments to pass to the networkd-dispatcher command.
         '';
-        apply = escapeShellArgs;
+        apply = lib.escapeShellArgs;
       };
 
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     systemd = {
       packages = [ pkgs.networkd-dispatcher ];
