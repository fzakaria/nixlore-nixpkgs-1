From: "Niko Cantero" <97130632+nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cosmic: init
Date: Fri, 01 Mar 2024 15:43:33 +0000
Message-ID: <292601.patch.37035f594d56@nixpkgs.nixlore.dev>
In-Reply-To: <292601@nixpkgs.nixlore.dev>
References: <292601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292601/commits/37035f594d5634500f8dd4bf7a30d9a30409ac3f
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktop-managers/cosmic.nix      | 162 ++++++++++++++++++
 .../services/x11/desktop-managers/default.nix |   2 +-
 2 files changed, 163 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/desktop-managers/cosmic.nix

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
new file mode 100644
index 000000000000..b441c59945c8
--- /dev/null
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -0,0 +1,162 @@
+{
+  config,
+  pkgs,
+  lib,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.desktopManager.cosmic;
+in
+{
+  meta.maintainers = with lib.maintainers; [ nyanbinary ];
+
+  options = {
+    services.desktopManager.cosmic = {
+      enable = lib.mkEnableOption (lib.mdDoc "COSMIC desktop environment");
+
+      xwayland.enable = lib.mkEnableOption "Xwayland support for cosmic-comp" // {
+        default = true;
+      };
+    };
+
+    environment.cosmic.excludePackages = lib.mkOption {
+      description = lib.mdDoc "List of COSMIC packages to exclude from the default environment";
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      example = lib.literalExpression "[ pkgs.cosmic-edit ]";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    # seed configuration in nixos-generate-config
+    system.nixos-generate-config.desktopConfiguration = [
+      ''
+        # Enable the COSMIC Desktop Environment.
+        services.displayManager.cosmic-greeter.enable = true;
+        services.desktopManager.cosmic.enable = true;
+      ''
+    ];
+
+    # environment packages
+    environment.pathsToLink = [ "/share/cosmic" ];
+    environment.systemPackages = utils.removePackagesByName (
+      with pkgs;
+      (
+        if lib.versionAtLeast lib.version "24.11" then
+          [
+            adwaita-icon-theme
+          ]
+        else
+          [
+            gnome.adwaita-icon-theme
+          ]
+      )
+      ++ [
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
+        ]
+        # Workaround for conflicting xdg-desktop-portal-gtk
+        # see https://github.com/lilyinstarlight/nixos-cosmic/issues/17
+        ++ lib.optional (
+          !(
+            config.services.xserver.desktopManager.gnome.enable
+            || config.services.xserver.desktopManager.deepin.enable
+            || config.services.xserver.desktopManager.cinnamon.enable
+            || config.services.xserver.desktopManager.phosh.enable
+          )
+        ) pkgs.xdg-desktop-portal-gtk;
+      configPackages = lib.mkDefault (
+        with pkgs;
+        [
+          xdg-desktop-portal-cosmic
+        ]
+      );
+    };
+
+    # fonts
+    fonts.packages = utils.removePackagesByName (with pkgs; [
+      fira
+    ]) config.environment.cosmic.excludePackages;
+
+    # required features
+    hardware.${if lib.versionAtLeast lib.version "24.11" then "graphics" else "opengl"}.enable = true;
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
