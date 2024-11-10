From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/lxqt: refactor to take wayland into account
Date: Sun, 10 Nov 2024 00:16:19 +0000
Message-ID: <354883.patch.df725929dbf3@nixpkgs.nixlore.dev>
In-Reply-To: <354883@nixpkgs.nixlore.dev>
References: <354883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354883/commits/df725929dbf395b189ad0e34fb34f89ebb963550
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/lxqt.nix    | 100 +++++++++++++-----
 1 file changed, 71 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
index 7651275c3ee2..bf3d0b332c7c 100644
--- a/nixos/modules/services/x11/desktop-managers/lxqt.nix
+++ b/nixos/modules/services/x11/desktop-managers/lxqt.nix
@@ -9,8 +9,7 @@
 with lib;
 
 let
-  xcfg = config.services.xserver;
-  cfg = xcfg.desktopManager.lxqt;
+  cfg = config.services.xserver.desktopManager.lxqt;
 
 in
 
@@ -21,16 +20,33 @@ in
 
   options = {
 
-    services.xserver.desktopManager.lxqt.enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = "Enable the LXQt desktop manager";
+    services.xserver.desktopManager.lxqt.enable = mkEnableOption "the LXQt desktop manager";
+
+    services.xserver.desktopManager.lxqt.enableWaylandSession =
+      mkEnableOption "the experimental LXQt Wayland session";
+
+    services.xserver.desktopManager.lxqt.iconThemePackage =
+      lib.mkPackageOption pkgs [ "kdePackages" "breeze-icons" ] { }
+      // {
+        description = "The package that provides a default icon theme.";
+      };
+
+    services.xserver.desktopManager.lxqt.extraPackages = lib.mkOption {
+      type = with lib.types; listOf package;
+      default = with pkgs; [
+        openbox
+        lxqt.obconf-qt
+      ];
+      defaultText = lib.literalExpression "with pkgs; [ openbox lxqt.obconf-qt ]";
+      example = lib.literalExpression "with pkgs; [ xscreensaver ]";
+      description = "Extra packages to be installed system wide.";
     };
 
     environment.lxqt.excludePackages = mkOption {
+      type = with lib.types; listOf package;
       default = [ ];
-      example = literalExpression "[ pkgs.lxqt.qterminal ]";
-      type = types.listOf types.package;
+      defaultText = lib.literalExpression "[ ]";
+      example = lib.literalExpression "with pkgs; [ lxqt.qterminal lxqt.screengrab ]";
       description = "Which LXQt packages to exclude from the default environment";
     };
 
@@ -38,30 +54,54 @@ in
 
   config = mkIf cfg.enable {
 
-    services.xserver.desktopManager.session = singleton {
-      name = "lxqt";
-      bgSupport = true;
-      start = ''
-        # Upstream installs default configuration files in
-        # $prefix/share/lxqt instead of $prefix/etc/xdg, (arguably)
-        # giving distributors freedom to ship custom default
-        # configuration files more easily. In order to let the session
-        # manager find them the share subdirectory is added to the
-        # XDG_CONFIG_DIRS environment variable.
-        #
-        # For an explanation see
-        # https://github.com/lxqt/lxqt/issues/1521#issuecomment-405097453
-        #
-        export XDG_CONFIG_DIRS=$XDG_CONFIG_DIRS''${XDG_CONFIG_DIRS:+:}${config.system.path}/share
-
-        exec ${pkgs.lxqt.lxqt-session}/bin/startlxqt
-      '';
-    };
+    services.xserver.desktopManager.session =
+      let
+        lxqtSession =
+          if cfg.enableWaylandSession then
+            "${pkgs.lxqt.lxqt-wayland-session}/bin/startlxqtwayland"
+          else
+            "${pkgs.lxqt.lxqt-session}/bin/startlxqt";
+      in
+      singleton {
+        name = "lxqt";
+        prettyName = "LXQt Session";
+        desktopNames = [ "LXQt " ];
+        bgSupport = true;
+        start = ''
+          # Upstream installs default configuration files in
+          # $prefix/share/lxqt instead of $prefix/etc/xdg, (arguably)
+          # giving distributors freedom to ship custom default
+          # configuration files more easily. In order to let the session
+          # manager find them the share subdirectory is added to the
+          # XDG_CONFIG_DIRS environment variable.
+          #
+          # For an explanation see
+          # https://github.com/lxqt/lxqt/issues/1521#issuecomment-405097453
+          #
+          export XDG_CONFIG_DIRS=$XDG_CONFIG_DIRS''${XDG_CONFIG_DIRS:+:}${config.system.path}/share
+
+          exec ${lxqtSession}
+        '';
+      };
 
     environment.systemPackages =
       pkgs.lxqt.preRequisitePackages
       ++ pkgs.lxqt.corePackages
-      ++ (utils.removePackagesByName pkgs.lxqt.optionalPackages config.environment.lxqt.excludePackages);
+      ++ optionals cfg.enableWaylandSession [
+        pkgs.kdePackages.layer-shell-qt
+        pkgs.lxqt.lxqt-wayland-session
+        pkgs.qt6.qtwayland
+
+        # used in the default sway configuration for LXQt
+        pkgs.libnotify
+        pkgs.swaybg
+        pkgs.swayidle
+      ]
+      ++ [
+        cfg.iconThemePackage
+      ]
+      ++ (utils.removePackagesByName pkgs.lxqt.optionalPackages config.environment.lxqt.excludePackages)
+      ++ cfg.extraPackages;
 
     # Link some extra directories in /run/current-system/software/share
     environment.pathsToLink = [ "/share" ];
@@ -69,7 +109,7 @@ in
     programs.gnupg.agent.pinentryPackage = mkDefault pkgs.pinentry-qt;
 
     # virtual file systems support for PCManFM-QT
-    services.gvfs.enable = true;
+    services.gvfs.enable = mkDefault true;
 
     services.upower.enable = config.powerManagement.enable;
 
@@ -82,6 +122,8 @@ in
       "lxqt"
       "gtk"
     ];
+
+    programs.labwc.enable = mkDefault (cfg.enableWaylandSession);
   };
 
 }
