From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/50] nixos/services.xserver.desktopManager.mate: remove `with lib;`
Date: Mon, 30 Dec 2024 15:15:39 +0000
Message-ID: <369419.patch.60f9b34caea6@nixpkgs.nixlore.dev>
In-Reply-To: <369419@nixpkgs.nixlore.dev>
References: <369419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369419/commits/60f9b34caea659098c7e6def23551a11b06004e9
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/mate.nix    | 45 +++++++++----------
 1 file changed, 21 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/mate.nix b/nixos/modules/services/x11/desktop-managers/mate.nix
index e5144bc9d102..6bb3fad79dac 100644
--- a/nixos/modules/services/x11/desktop-managers/mate.nix
+++ b/nixos/modules/services/x11/desktop-managers/mate.nix
@@ -5,9 +5,6 @@
   utils,
   ...
 }:
-
-with lib;
-
 let
 
   xcfg = config.services.xserver;
@@ -19,48 +16,48 @@ in
   options = {
 
     services.xserver.desktopManager.mate = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Enable the MATE desktop environment";
       };
 
-      debug = mkEnableOption "mate-session debug messages";
+      debug = lib.mkEnableOption "mate-session debug messages";
 
-      extraPanelApplets = mkOption {
+      extraPanelApplets = lib.mkOption {
         default = [ ];
-        example = literalExpression "with pkgs.mate; [ mate-applets ]";
-        type = types.listOf types.package;
+        example = lib.literalExpression "with pkgs.mate; [ mate-applets ]";
+        type = lib.types.listOf lib.types.package;
         description = "Extra applets to add to mate-panel.";
       };
 
-      extraCajaExtensions = mkOption {
+      extraCajaExtensions = lib.mkOption {
         default = [ ];
         example = lib.literalExpression "with pkgs.mate; [ caja-extensions ]";
-        type = types.listOf types.package;
+        type = lib.types.listOf lib.types.package;
         description = "Extra extensions to add to caja.";
       };
 
-      enableWaylandSession = mkEnableOption "MATE Wayland session";
+      enableWaylandSession = lib.mkEnableOption "MATE Wayland session";
     };
 
-    environment.mate.excludePackages = mkOption {
+    environment.mate.excludePackages = lib.mkOption {
       default = [ ];
-      example = literalExpression "[ pkgs.mate.mate-terminal pkgs.mate.pluma ]";
-      type = types.listOf types.package;
+      example = lib.literalExpression "[ pkgs.mate.mate-terminal pkgs.mate.pluma ]";
+      type = lib.types.listOf lib.types.package;
       description = "Which MATE packages to exclude from the default environment";
     };
 
   };
 
-  config = mkMerge [
-    (mkIf (cfg.enable || cfg.enableWaylandSession) {
+  config = lib.mkMerge [
+    (lib.mkIf (cfg.enable || cfg.enableWaylandSession) {
       services.displayManager.sessionPackages = [
         pkgs.mate.mate-session-manager
       ];
 
       # Debugging
-      environment.sessionVariables.MATE_SESSION_DEBUG = mkIf cfg.debug "1";
+      environment.sessionVariables.MATE_SESSION_DEBUG = lib.mkIf cfg.debug "1";
 
       environment.systemPackages = utils.removePackagesByName (
         pkgs.mate.basePackages
@@ -83,11 +80,11 @@ in
 
       programs.dconf.enable = true;
       # Shell integration for VTE terminals
-      programs.bash.vteIntegration = mkDefault true;
-      programs.zsh.vteIntegration = mkDefault true;
+      programs.bash.vteIntegration = lib.mkDefault true;
+      programs.zsh.vteIntegration = lib.mkDefault true;
 
       # Mate uses this for printing
-      programs.system-config-printer.enable = (mkIf config.services.printing.enable (mkDefault true));
+      programs.system-config-printer.enable = (lib.mkIf config.services.printing.enable (lib.mkDefault true));
 
       services.gnome.at-spi2-core.enable = true;
       services.gnome.glib-networking.enable = true;
@@ -95,15 +92,15 @@ in
       services.udev.packages = [ pkgs.mate.mate-settings-daemon ];
       services.gvfs.enable = true;
       services.upower.enable = config.powerManagement.enable;
-      services.libinput.enable = mkDefault true;
+      services.libinput.enable = lib.mkDefault true;
 
       security.pam.services.mate-screensaver.unixAuth = true;
 
-      xdg.portal.configPackages = mkDefault [ pkgs.mate.mate-desktop ];
+      xdg.portal.configPackages = lib.mkDefault [ pkgs.mate.mate-desktop ];
 
       environment.pathsToLink = [ "/share" ];
     })
-    (mkIf cfg.enableWaylandSession {
+    (lib.mkIf cfg.enableWaylandSession {
       programs.wayfire.enable = true;
       programs.wayfire.plugins = [ pkgs.wayfirePlugins.firedecor ];
 
