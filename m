From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/49] nixos/services.xserver.windowManager.qtile: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:00 +0000
Message-ID: <369420.patch.05f7b04e793c@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/05f7b04e793c43cddb45340d7aebdf93eb9caa15
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/qtile.nix    | 31 +++++++++----------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
index 4603ca3fb50f..5d98b7c7102f 100644
--- a/nixos/modules/services/x11/window-managers/qtile.nix
+++ b/nixos/modules/services/x11/window-managers/qtile.nix
@@ -1,35 +1,32 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.qtile;
 in
 
 {
   imports = [
-    (mkRemovedOptionModule [ "services" "xserver" "windowManager" "qtile" "backend" ] "The qtile package now provides separate display sessions for both X11 and Wayland.")
+    (lib.mkRemovedOptionModule [ "services" "xserver" "windowManager" "qtile" "backend" ] "The qtile package now provides separate display sessions for both X11 and Wayland.")
   ];
 
   options.services.xserver.windowManager.qtile = {
-    enable = mkEnableOption "qtile";
+    enable = lib.mkEnableOption "qtile";
 
-    package = mkPackageOption pkgs "qtile-unwrapped" { };
+    package = lib.mkPackageOption pkgs "qtile-unwrapped" { };
 
-    configFile = mkOption {
-      type = with types; nullOr path;
+    configFile = lib.mkOption {
+      type = with lib.types; nullOr path;
       default = null;
-      example = literalExpression "./your_config.py";
+      example = lib.literalExpression "./your_config.py";
       description = ''
           Path to the qtile configuration file.
           If null, $XDG_CONFIG_HOME/qtile/config.py will be used.
       '';
     };
 
-    extraPackages = mkOption {
-        type = types.functionTo (types.listOf types.package);
+    extraPackages = lib.mkOption {
+        type = lib.types.functionTo (lib.types.listOf lib.types.package);
         default = _: [];
-        defaultText = literalExpression ''
+        defaultText = lib.literalExpression ''
           python3Packages: with python3Packages; [];
         '';
         description = ''
@@ -37,29 +34,29 @@ in
           An example would be to include `python3Packages.qtile-extras`
           for additional unofficial widgets.
         '';
-        example = literalExpression ''
+        example = lib.literalExpression ''
           python3Packages: with python3Packages; [
             qtile-extras
           ];
         '';
       };
 
-    finalPackage = mkOption {
-      type = types.package;
+    finalPackage = lib.mkOption {
+      type = lib.types.package;
       visible = false;
       readOnly = true;
       description = "The resulting Qtile package, bundled with extra packages";
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services = {
       xserver.windowManager.qtile.finalPackage = pkgs.python3.pkgs.qtile.override { extraPackages = cfg.extraPackages pkgs.python3.pkgs; };
       displayManager.sessionPackages = [ cfg.finalPackage ];
     };
 
     environment = {
-      etc."xdg/qtile/config.py" = mkIf (cfg.configFile != null) { source = cfg.configFile; };
+      etc."xdg/qtile/config.py" = lib.mkIf (cfg.configFile != null) { source = cfg.configFile; };
       systemPackages = [ cfg.finalPackage ];
     };
   };
