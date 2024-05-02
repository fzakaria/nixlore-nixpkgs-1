From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] treewide: resolve xkb options renames
Date: Thu, 02 May 2024 09:05:21 +0000
Message-ID: <308475.patch.c49c997fa6bb@nixpkgs.nixlore.dev>
In-Reply-To: <308475@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475/commits/c49c997fa6bb4d6e4f1800213040bd4a1e1ee5c0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/console.nix              | 21 ++++++-------
 nixos/modules/installer/tools/tools.nix       |  6 ++--
 .../services/display-managers/sddm.nix        | 12 ++++----
 .../services/misc/graphical-desktop.nix       | 30 +++++++++++--------
 nixos/modules/services/x11/extra-layouts.nix  | 27 ++++++++---------
 5 files changed, 50 insertions(+), 46 deletions(-)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 5aadc0836fe7..4dcd0ad56329 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -120,16 +120,17 @@ in
   ###### implementation
 
   config = mkMerge [
-    { console.keyMap = with config.services.xserver;
-        mkIf cfg.useXkbConfig
-          (pkgs.runCommand "xkb-console-keymap" { preferLocalBuild = true; } ''
-            '${pkgs.buildPackages.ckbcomp}/bin/ckbcomp' \
-              ${optionalString (config.environment.sessionVariables ? XKB_CONFIG_ROOT)
-                "-I${config.environment.sessionVariables.XKB_CONFIG_ROOT}"
-              } \
-              -model '${xkb.model}' -layout '${xkb.layout}' \
-              -option '${xkb.options}' -variant '${xkb.variant}' > "$out"
-          '');
+    { console.keyMap = let
+      xkb = config.environment.xkb;
+    in mkIf cfg.useXkbConfig
+      (pkgs.runCommand "xkb-console-keymap" { preferLocalBuild = true; } ''
+        '${pkgs.buildPackages.ckbcomp}/bin/ckbcomp' \
+          ${optionalString (config.environment.sessionVariables ? XKB_CONFIG_ROOT)
+            "-I${config.environment.sessionVariables.XKB_CONFIG_ROOT}"
+          } \
+          -model '${xkb.model}' -layout '${xkb.layout}' \
+          -option '${xkb.options}' -variant '${xkb.variant}' > "$out"
+      '');
     }
 
     (mkIf (!cfg.enable) {
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 7f16b97440c1..9bd3b1629886 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -169,9 +169,9 @@ in
       $xserverConfig
 
       $desktopConfiguration
-        # Configure keymap in X11
-        # services.xserver.xkb.layout = "us";
-        # services.xserver.xkb.options = "eurosign:e,caps:escape";
+        # Configure keymap in X11 and Wayland
+        # environment.xkb.layout = "us";
+        # environment.xkb.options = "eurosign:e,caps:escape";
 
         # Enable CUPS to print documents.
         # services.printing.enable = true;
diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
index 54356f7bb617..ae630902e91b 100644
--- a/nixos/modules/services/display-managers/sddm.nix
+++ b/nixos/modules/services/display-managers/sddm.nix
@@ -115,11 +115,13 @@ let
             enable-tap = config.services.libinput.mouse.tapping;
             left-handed = config.services.libinput.mouse.leftHanded;
           };
-          keyboard = {
-            keymap_model = xcfg.xkb.model;
-            keymap_layout = xcfg.xkb.layout;
-            keymap_variant = xcfg.xkb.variant;
-            keymap_options = xcfg.xkb.options;
+          keyboard = let
+            inherit (config.environment) xkb;
+          in {
+            keymap_model = xkb.model;
+            keymap_layout = xkb.layout;
+            keymap_variant = xkb.variant;
+            keymap_options = xkb.options;
           };
         };
       in
diff --git a/nixos/modules/services/misc/graphical-desktop.nix b/nixos/modules/services/misc/graphical-desktop.nix
index 0b5ef033e38b..7195944aa509 100644
--- a/nixos/modules/services/misc/graphical-desktop.nix
+++ b/nixos/modules/services/misc/graphical-desktop.nix
@@ -6,7 +6,6 @@
 }:
 let
   cfg = config.services.graphical-desktop;
-  xcfg = config.services.xserver;
   dmcfg = config.services.displayManager;
 in
 {
@@ -14,7 +13,7 @@ in
     services.graphical-desktop.enable =
       lib.mkEnableOption "bits and pieces required for a graphical desktop session"
       // {
-        default = xcfg.enable || dmcfg.enable;
+        default = config.services.xserver.enable || dmcfg.enable;
         defaultText = lib.literalExpression "(config.services.xserver.enable || config.services.displayManager.enable)";
         internal = true;
       };
@@ -31,20 +30,25 @@ in
 
     environment = {
       # localectl looks into 00-keyboard.conf
-      etc."X11/xorg.conf.d/00-keyboard.conf".text = ''
-        Section "InputClass"
-          Identifier "Keyboard catchall"
-          MatchIsKeyboard "on"
-          Option "XkbModel" "${xcfg.xkb.model}"
-          Option "XkbLayout" "${xcfg.xkb.layout}"
-          Option "XkbOptions" "${xcfg.xkb.options}"
-          Option "XkbVariant" "${xcfg.xkb.variant}"
-        EndSection
-      '';
+      etc."X11/xorg.conf.d/00-keyboard.conf".text =
+        let
+          inherit (config.environment) xkb;
+        in
+        ''
+          Section "InputClass"
+            Identifier "Keyboard catchall"
+            MatchIsKeyboard "on"
+            Option "XkbModel" "${xkb.model}"
+            Option "XkbLayout" "${xkb.layout}"
+            Option "XkbOptions" "${xkb.options}"
+            Option "XkbVariant" "${xkb.variant}"
+          EndSection
+        '';
       systemPackages = with pkgs; [
         nixos-icons # needed for gnome and pantheon about dialog, nixos-manual and maybe more
         xdg-utils
       ];
+      xkb.enable = true;
     };
 
     fonts.enableDefaultPackages = lib.mkDefault true;
@@ -55,7 +59,7 @@ in
 
     services.speechd.enable = lib.mkDefault true;
 
-    systemd.defaultUnit = lib.mkIf (xcfg.autorun || dmcfg.enable) "graphical.target";
+    systemd.defaultUnit = lib.mkIf (config.services.xserver.autorun || dmcfg.enable) "graphical.target";
 
     xdg = {
       autostart.enable = true;
diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
index 758abc5750cb..2cff5547b63e 100644
--- a/nixos/modules/services/x11/extra-layouts.nix
+++ b/nixos/modules/services/x11/extra-layouts.nix
@@ -3,7 +3,7 @@
 with lib;
 
 let
-  layouts = config.services.xserver.xkb.extraLayouts;
+  layouts = config.environment.xkb.extraLayouts;
 
   layoutOpts = {
     options = {
@@ -79,7 +79,7 @@ let
   };
 
   xkb_patched = pkgs.xorg.xkeyboardconfig_custom {
-    layouts = config.services.xserver.xkb.extraLayouts;
+    layouts = config.environment.xkb.extraLayouts;
   };
 
 in
@@ -88,15 +88,14 @@ in
 
   imports = [
     (lib.mkRenamedOptionModuleWith {
-      sinceRelease = 2311;
       from = [ "services" "xserver" "extraLayouts" ];
-      to = [ "services" "xserver" "xkb" "extraLayouts" ];
+      to = [ "services" "xkb" "extraLayouts" ];
     })
   ];
 
   ###### interface
 
-  options.services.xserver.xkb = {
+  options.environment.xkb = {
     extraLayouts = mkOption {
       type = types.attrsOf (types.submodule layoutOpts);
       default = { };
@@ -125,18 +124,16 @@ in
 
   config = mkIf (layouts != { }) {
 
-    environment.sessionVariables = {
-      # runtime override supported by multiple libraries e. g. libxkbcommon
-      # https://xkbcommon.org/doc/current/group__include-path.html
-      XKB_CONFIG_ROOT = config.services.xserver.xkb.dir;
-    };
-
-    services.xserver = {
+    environment = {
       xkb.dir = "${xkb_patched}/etc/X11/xkb";
-      exportConfiguration = config.services.xserver.displayManager.startx.enable
-        || config.services.xserver.displayManager.sx.enable;
+      sessionVariables = {
+        # runtime override supported by multiple libraries e. g. libxkbcommon
+        # https://xkbcommon.org/doc/current/group__include-path.html
+        XKB_CONFIG_ROOT = config.environment.xkb.dir;
+      };
     };
 
+    services.xserver.exportConfiguration = config.services.xserver.displayManager.startx.enable
+        || config.services.xserver.displayManager.sx.enable;
   };
-
 }
