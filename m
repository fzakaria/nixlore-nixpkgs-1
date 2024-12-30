From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/49] nixos/services.xserver.windowManager.exwm: remove `with lib;`
Date: Mon, 30 Dec 2024 15:15:43 +0000
Message-ID: <369420.patch.b1f6a38b80d1@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/b1f6a38b80d1c05fdf2f01878ec0f0db6295cace
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/exwm.nix     | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/exwm.nix b/nixos/modules/services/x11/window-managers/exwm.nix
index 301a3c85d9e1..7e4bc2bb9441 100644
--- a/nixos/modules/services/x11/window-managers/exwm.nix
+++ b/nixos/modules/services/x11/window-managers/exwm.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.exwm;
   loadScript = pkgs.writeText "emacs-exwm-load" ''
@@ -18,17 +15,17 @@ in
 {
 
   imports = [
-    (mkRemovedOptionModule [ "services" "xserver" "windowManager" "exwm" "enableDefaultConfig" ]
+    (lib.mkRemovedOptionModule [ "services" "xserver" "windowManager" "exwm" "enableDefaultConfig" ]
       "The upstream EXWM project no longer provides a default configuration, instead copy (parts of) exwm-config.el to your local config."
     )
   ];
 
   options = {
     services.xserver.windowManager.exwm = {
-      enable = mkEnableOption "exwm";
-      loadScript = mkOption {
+      enable = lib.mkEnableOption "exwm";
+      loadScript = lib.mkOption {
         default = "(require 'exwm)";
-        type = types.lines;
+        type = lib.types.lines;
         example = ''
           (require 'exwm)
           (exwm-enable)
@@ -38,11 +35,11 @@ in
           file.
         '';
       };
-      extraPackages = mkOption {
-        type = types.functionTo (types.listOf types.package);
+      extraPackages = lib.mkOption {
+        type = lib.types.functionTo (lib.types.listOf lib.types.package);
         default = epkgs: [ ];
-        defaultText = literalExpression "epkgs: []";
-        example = literalExpression ''
+        defaultText = lib.literalExpression "epkgs: []";
+        example = lib.literalExpression ''
           epkgs: [
             epkgs.emms
             epkgs.magit
@@ -58,8 +55,8 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "exwm";
       start = ''
         ${exwm-emacs}/bin/emacs -l ${loadScript}
