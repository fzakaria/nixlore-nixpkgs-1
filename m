From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/cosmic: init module
Date: Wed, 25 Sep 2024 09:24:25 +0000
Message-ID: <344397.patch.92520fd1c37d@nixpkgs.nixlore.dev>
In-Reply-To: <344397@nixpkgs.nixlore.dev>
References: <344397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344397/commits/92520fd1c37ddce6267014819565747d313d8ed2
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktop-managers/cosmic.nix      | 157 ++++++++++++++++++
 .../services/x11/desktop-managers/default.nix |   2 +-
 2 files changed, 158 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/desktop-managers/cosmic.nix

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
new file mode 100644
index 000000000000..b594c5ac9622
--- /dev/null
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -0,0 +1,157 @@
+# Copyright (c) 2024, Lily Foster <lily@lily.flowers>
+
+# Permission is hereby granted, free of charge, to any person obtaining a copy of
+# this software and associated documentation files (the "Software"), to deal in
+# the Software without restriction, including without limitation the rights to
+# use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of
+# the Software, and to permit persons to whom the Software is furnished to do so,
+# subject to the following conditions:
+
+# The above copyright notice and this permission notice shall be included in all
+# copies or substantial portions of the Software.
+
+# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS
+# FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR
+# COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER
+# IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
+# CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
+
+# This module was originally developed independently by lilystarlight in
+# https://github.com/lilyinstarlight/nixos-cosmic and was migrated to nixpkgs by Aleksana.
+
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.desktopManager.cosmic;
+in
+{
+  meta.maintainers = lib.teams.cosmic.members;
+
+  options = {
+    services.desktopManager.cosmic = {
+      enable = lib.mkEnableOption "COSMIC desktop environment";
+
+      xwayland.enable = lib.mkEnableOption "Xwayland support for cosmic-comp" // {
+        default = true;
+      };
+    };
+
+    environment.cosmic.excludePackages = lib.mkOption {
+      description = "List of COSMIC packages to exclude from the default environment";
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      example = lib.literalExpression "[ pkgs.cosmic-edit ]";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    # environment packages
+    environment.pathsToLink = [ "/share/cosmic" ];
+    environment.systemPackages = lib.utils.removePackagesByName (
+      with pkgs;
+      [
+        adwaita-icon-theme
+        alsa-utils
+        cosmic-applets
+        cosmic-applibrary
+        cosmic-bg
+        (cosmic-comp.override {
+          useXWayland = config.services.desktopManager.cosmic.xwayland.enable;
+        })
+        cosmic-edit
+        cosmic-files
+        cosmic-greeter
+        cosmic-icons
+        cosmic-launcher
+        cosmic-notifications
+        cosmic-osd
+        cosmic-panel
+        cosmic-randr
+        cosmic-screenshot
+        cosmic-session
+        cosmic-settings
+        cosmic-settings-daemon
+        cosmic-term
+        cosmic-wallpapers
+        cosmic-workspaces-epoch
+        hicolor-icon-theme
+        playerctl
+        pop-icon-theme
+        pop-launcher
+      ]
+      ++ lib.optionals config.services.flatpak.enable [
+        cosmic-store
+      ]
+    ) config.environment.cosmic.excludePackages;
+
+    # xdg portal packages and config
+    xdg.portal = {
+      enable = true;
+      extraPortals =
+        with pkgs;
+        [
+          xdg-desktop-portal-cosmic
+          xdg-desktop-portal-gtk
+        ];
+      configPackages = lib.mkDefault (
+        with pkgs;
+        [
+          xdg-desktop-portal-cosmic
+        ]
+      );
+    };
+
+    # fonts
+    fonts.packages = lib.utils.removePackagesByName (with pkgs; [
+      fira
+    ]) config.environment.cosmic.excludePackages;
+
+    # required features
+    hardware.graphics.enable = true;
+    services.libinput.enable = true;
+    xdg.mime.enable = true;
+    xdg.icons.enable = true;
+
+    # optional features
+    hardware.bluetooth.enable = lib.mkDefault true;
+    services.acpid.enable = lib.mkDefault true;
+    services.pipewire = {
+      enable = lib.mkDefault true;
+      alsa.enable = lib.mkDefault true;
+      pulse.enable = lib.mkDefault true;
+    };
+    services.gvfs.enable = lib.mkDefault true;
+    networking.networkmanager.enable = lib.mkDefault true;
+    services.gnome.gnome-keyring.enable = lib.mkDefault true;
+
+    # general graphical session features
+    programs.dconf.enable = lib.mkDefault true;
+
+    # required dbus services
+    services.accounts-daemon.enable = true;
+    services.upower.enable = true;
+    services.power-profiles-daemon.enable = lib.mkDefault (
+      !config.hardware.system76.power-daemon.enable
+    );
+    security.polkit.enable = true;
+    security.rtkit.enable = true;
+
+    # session packages
+    services.displayManager.sessionPackages = with pkgs; [ cosmic-session ];
+    systemd.packages = with pkgs; [ cosmic-session ];
+    # TODO: remove when upstream has XDG autostart support
+    systemd.user.targets.cosmic-session = {
+      wants = [ "xdg-desktop-autostart.target" ];
+      before = [ "xdg-desktop-autostart.target" ];
+    };
+
+    # required for screen locker
+    security.pam.services.cosmic-greeter = { };
+  };
+}
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 42e66e86e1a3..9650ba82b50b 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -20,7 +20,7 @@ in
     ./none.nix ./xterm.nix ./phosh.nix ./xfce.nix ./plasma5.nix ../../desktop-managers/plasma6.nix ./lumina.nix
     ./lxqt.nix ./enlightenment.nix ./gnome.nix ./retroarch.nix ./kodi.nix
     ./mate.nix ./pantheon.nix ./surf-display.nix ./cde.nix
-    ./cinnamon.nix ./budgie.nix ./deepin.nix ../../desktop-managers/lomiri.nix
+    ./cinnamon.nix ./budgie.nix ./deepin.nix ../../desktop-managers/lomiri.nix ../../desktop-managers/cosmic.nix
   ];
 
   options = {
