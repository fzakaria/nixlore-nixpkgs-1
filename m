From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/49] nixos/services.xserver.windowManager.i3: remove `with lib;`
Date: Mon, 30 Dec 2024 15:15:50 +0000
Message-ID: <369420.patch.81734be0b2e1@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/81734be0b2e1a0b42648f1c7ce4cc9a0d07fbb31
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/i3.nix       | 33 +++++++++----------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/i3.nix b/nixos/modules/services/x11/window-managers/i3.nix
index 47c927b85456..24354a87c47d 100644
--- a/nixos/modules/services/x11/window-managers/i3.nix
+++ b/nixos/modules/services/x11/window-managers/i3.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.i3;
   updateSessionEnvironmentScript = ''
@@ -17,44 +14,44 @@ in
 
 {
   options.services.xserver.windowManager.i3 = {
-    enable = mkEnableOption "i3 window manager";
+    enable = lib.mkEnableOption "i3 window manager";
 
-    configFile = mkOption {
+    configFile = lib.mkOption {
       default = null;
-      type = with types; nullOr path;
+      type = with lib.types; nullOr path;
       description = ''
         Path to the i3 configuration file.
         If left at the default value, $HOME/.i3/config will be used.
       '';
     };
 
-    updateSessionEnvironment = mkOption {
+    updateSessionEnvironment = lib.mkOption {
       default = true;
-      type = types.bool;
+      type = lib.types.bool;
       description = ''
         Whether to run dbus-update-activation-environment and systemctl import-environment before session start.
         Required for xdg portals to function properly.
       '';
     };
 
-    extraSessionCommands = mkOption {
+    extraSessionCommands = lib.mkOption {
       default = "";
-      type = types.lines;
+      type = lib.types.lines;
       description = ''
         Shell commands executed just before i3 is started.
       '';
     };
 
-    package = mkPackageOption pkgs "i3" { };
+    package = lib.mkPackageOption pkgs "i3" { };
 
-    extraPackages = mkOption {
-      type = with types; listOf package;
+    extraPackages = lib.mkOption {
+      type = with lib.types; listOf package;
       default = with pkgs; [
         dmenu
         i3status
         i3lock
       ];
-      defaultText = literalExpression ''
+      defaultText = lib.literalExpression ''
         with pkgs; [
           dmenu
           i3status
@@ -67,7 +64,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.xserver.windowManager.session = [
       {
         name = "i3";
@@ -76,19 +73,19 @@ in
 
           ${lib.optionalString cfg.updateSessionEnvironment updateSessionEnvironmentScript}
 
-          ${cfg.package}/bin/i3 ${optionalString (cfg.configFile != null) "-c /etc/i3/config"} &
+          ${cfg.package}/bin/i3 ${lib.optionalString (cfg.configFile != null) "-c /etc/i3/config"} &
           waitPID=$!
         '';
       }
     ];
     environment.systemPackages = [ cfg.package ] ++ cfg.extraPackages;
-    environment.etc."i3/config" = mkIf (cfg.configFile != null) {
+    environment.etc."i3/config" = lib.mkIf (cfg.configFile != null) {
       source = cfg.configFile;
     };
   };
 
   imports = [
-    (mkRemovedOptionModule [
+    (lib.mkRemovedOptionModule [
       "services"
       "xserver"
       "windowManager"
