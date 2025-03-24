From: "s0me1newithhand7s" <litvinovb0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Mon, 24 Mar 2025 18:14:00 +0000
Message-ID: <392804.patch.0b504d027a80@nixpkgs.nixlore.dev>
In-Reply-To: <392804@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804/commits/0b504d027a8003b79424a8beadfa8be9cbba4e5f
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 .github/labeler.yml                           |   2 +-
 .../manual/configuration/x-windows.chapter.md |   4 +-
 .../manual/release-notes/rl-2505.section.md   |   2 +-
 ...tallation-cd-graphical-calamares-gnome.nix |   4 +-
 .../installation-cd-graphical-gnome.nix       |   4 +-
 nixos/modules/module-list.nix                 |   2 +-
 nixos/modules/programs/gpaste.nix             |   2 +-
 .../programs/nautilus-open-any-terminal.nix   |   2 +-
 nixos/modules/programs/zoom-us.nix            |   2 +-
 .../services/desktop-managers/gnome.md        | 185 ++++++
 .../services/desktop-managers/gnome.nix       | 550 ++++++++++++++++++
 .../services/display-managers/default.nix     |   2 +-
 .../modules/services/display-managers/gdm.nix | 420 +++++++++++++
 .../services/x11/desktop-managers/default.nix |   2 +-
 .../services/x11/desktop-managers/gnome.md    | 185 ------
 .../services/x11/desktop-managers/gnome.nix   | 518 -----------------
 .../services/x11/display-managers/gdm.nix     | 390 -------------
 .../modules/services/x11/terminal-server.nix  |   2 +-
 nixos/modules/services/x11/xserver.nix        |   2 +-
 nixos/release.nix                             |   4 +-
 nixos/tests/gnome-extensions.nix              |   4 +-
 nixos/tests/gnome-flashback.nix               |  12 +-
 nixos/tests/gnome-xorg.nix                    |  10 +-
 nixos/tests/gnome.nix                         |  10 +-
 nixos/tests/nixos-generate-config.nix         |   6 +-
 pkgs/by-name/gd/gdm/package.nix               |   2 +-
 pkgs/by-name/ne/nemo-seahorse/package.nix     |   2 +-
 27 files changed, 1196 insertions(+), 1134 deletions(-)
 create mode 100644 nixos/modules/services/desktop-managers/gnome.md
 create mode 100644 nixos/modules/services/desktop-managers/gnome.nix
 create mode 100644 nixos/modules/services/display-managers/gdm.nix
 delete mode 100644 nixos/modules/services/x11/desktop-managers/gnome.md
 delete mode 100644 nixos/modules/services/x11/desktop-managers/gnome.nix
 delete mode 100644 nixos/modules/services/x11/display-managers/gdm.nix

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 7f1ac6d2ea32..f97045795fdd 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -162,7 +162,7 @@
       - any-glob-to-any-file:
         - doc/languages-frameworks/gnome.section.md
         - nixos/modules/services/desktops/gnome/**/*
-        - nixos/modules/services/x11/desktop-managers/gnome.nix
+        - nixos/modules/services/desktop-managers/gnome.nix
         - nixos/tests/gnome-xorg.nix
         - nixos/tests/gnome.nix
         - pkgs/desktops/gnome/**/*
diff --git a/nixos/doc/manual/configuration/x-windows.chapter.md b/nixos/doc/manual/configuration/x-windows.chapter.md
index ec07e146de93..5569f9d123ed 100644
--- a/nixos/doc/manual/configuration/x-windows.chapter.md
+++ b/nixos/doc/manual/configuration/x-windows.chapter.md
@@ -29,7 +29,7 @@ Thus you should pick one or more of the following lines:
 {
   services.xserver.desktopManager.plasma5.enable = true;
   services.xserver.desktopManager.xfce.enable = true;
-  services.xserver.desktopManager.gnome.enable = true;
+  services.desktopManager.gnome.enable = true;
   services.xserver.desktopManager.mate.enable = true;
   services.xserver.windowManager.xmonad.enable = true;
   services.xserver.windowManager.twm.enable = true;
@@ -46,7 +46,7 @@ alternative one by picking one of the following lines:
 ```nix
 {
   services.displayManager.sddm.enable = true;
-  services.xserver.displayManager.gdm.enable = true;
+  services.displayManager.gdm.enable = true;
 }
 ```
 
diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 883ccb4e7abb..7a3982c95795 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -20,7 +20,7 @@ Alongside many enhancements to NixOS modules and general system improvements, th
 - GNOME has been updated to version 48.
 
   - `decibels` music player is now installed by default. You can disable it using [](#opt-environment.gnome.excludePackages).
-  - `gnome-shell-extensions` extension collection (which included GNOME Classic extensions, Apps Menu, and User Themes, among others) are no longer installed by default. You can install them again with [](#opt-services.xserver.desktopManager.gnome.sessionPath).
+  - `gnome-shell-extensions` extension collection (which included GNOME Classic extensions, Apps Menu, and User Themes, among others) are no longer installed by default. You can install them again with {option}`services.xserver.desktopManager.gnome.sessionPath`.
   - Option [](#opt-services.gnome.core-developer-tools.enable) now also installs `sysprof` and `d-spy`.
   - Option `services.gnome.core-utilities.enable` has been renamed to [](#opt-services.gnome.core-apps.enable).
   - `cantarell-fonts`, `source-code-pro` and `source-sans` fonts are no longer installed by default. They have been replaced by `adwaita-fonts`.
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix
index eda704381db0..1a5e741c4597 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix
@@ -7,7 +7,7 @@
 
   isoImage.edition = lib.mkDefault "gnome";
 
-  services.xserver.desktopManager.gnome = {
+  services.desktopManager.gnome = {
     # Add Firefox and other tools useful for installation to the launcher
     favoriteAppsOverride = ''
       [org.gnome.shell]
@@ -35,7 +35,7 @@
     QT_QPA_PLATFORM = "$([[ $XDG_SESSION_TYPE = \"wayland\" ]] && echo \"wayland\")";
   };
 
-  services.xserver.displayManager.gdm = {
+  services.displayManager.gdm = {
     enable = true;
     # autoSuspend makes the machine automatically suspend after inactivity.
     # It's possible someone could/try to ssh'd into the machine and obviously
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
index 7b355b191455..afee096d8579 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
@@ -7,7 +7,7 @@
 
   isoImage.edition = lib.mkDefault "gnome";
 
-  services.xserver.desktopManager.gnome = {
+  services.desktopManager.gnome = {
     # Add Firefox and other tools useful for installation to the launcher
     favoriteAppsOverride = ''
       [org.gnome.shell]
@@ -16,7 +16,7 @@
     enable = true;
   };
 
-  services.xserver.displayManager.gdm = {
+  services.displayManager.gdm = {
     enable = true;
     # autoSuspend makes the machine automatically suspend after inactivity.
     # It's possible someone could/try to ssh'd into the machine and obviously
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f864dbf613b2..caa775b7a11e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -589,6 +589,7 @@
   ./services/development/zammad.nix
   ./services/display-managers/cosmic-greeter.nix
   ./services/display-managers/default.nix
+  ./services/display-managers/gdm.nix
   ./services/display-managers/greetd.nix
   ./services/display-managers/ly.nix
   ./services/display-managers/sddm.nix
@@ -1706,7 +1707,6 @@
   ./services/x11/colord.nix
   ./services/x11/desktop-managers/default.nix
   ./services/x11/display-managers/default.nix
-  ./services/x11/display-managers/gdm.nix
   ./services/x11/display-managers/lightdm.nix
   ./services/x11/display-managers/slim.nix
   ./services/x11/display-managers/startx.nix
diff --git a/nixos/modules/programs/gpaste.nix b/nixos/modules/programs/gpaste.nix
index 042bd812cca7..4918edc95bfa 100644
--- a/nixos/modules/programs/gpaste.nix
+++ b/nixos/modules/programs/gpaste.nix
@@ -27,7 +27,7 @@
     services.dbus.packages = [ pkgs.gpaste ];
     systemd.packages = [ pkgs.gpaste ];
     # gnome-control-center crashes in Keyboard Shortcuts pane without the GSettings schemas.
-    services.xserver.desktopManager.gnome.sessionPath = [ pkgs.gpaste ];
+    services.desktopManager.gnome.sessionPath = [ pkgs.gpaste ];
     # gpaste-reloaded applet doesn't work without the typelib
     services.xserver.desktopManager.cinnamon.sessionPath = [ pkgs.gpaste ];
   };
diff --git a/nixos/modules/programs/nautilus-open-any-terminal.nix b/nixos/modules/programs/nautilus-open-any-terminal.nix
index 41f26e03d312..1293f6892375 100644
--- a/nixos/modules/programs/nautilus-open-any-terminal.nix
+++ b/nixos/modules/programs/nautilus-open-any-terminal.nix
@@ -28,7 +28,7 @@ in
       nautilus-open-any-terminal
     ];
 
-    environment.sessionVariables = lib.mkIf (!config.services.xserver.desktopManager.gnome.enable) {
+    environment.sessionVariables = lib.mkIf (!config.services.desktopManager.gnome.enable) {
       NAUTILUS_4_EXTENSION_DIR = "${pkgs.nautilus-python}/lib/nautilus/extensions-4";
     };
 
diff --git a/nixos/modules/programs/zoom-us.nix b/nixos/modules/programs/zoom-us.nix
index 22c6e3f8eedd..b5b6c8acf7b6 100644
--- a/nixos/modules/programs/zoom-us.nix
+++ b/nixos/modules/programs/zoom-us.nix
@@ -33,7 +33,7 @@
 
         # Support GNOME desktop environment if it's enabled on the system.
         gnomeXdgDesktopPortalSupport =
-          prev.gnomeXdgDesktopPortalSupport or config.services.xserver.desktopManager.gnome.enable;
+          prev.gnomeXdgDesktopPortalSupport or config.services.desktopManager.gnome.enable;
 
         # Support Hyprland desktop for Wayland if it's enabled on the system.
         hyprlandXdgDesktopPortalSupport =
diff --git a/nixos/modules/services/desktop-managers/gnome.md b/nixos/modules/services/desktop-managers/gnome.md
new file mode 100644
index 000000000000..4b45b0872aa7
--- /dev/null
+++ b/nixos/modules/services/desktop-managers/gnome.md
@@ -0,0 +1,185 @@
+# GNOME Desktop {#chap-gnome}
+
+GNOME provides a simple, yet full-featured desktop environment with a focus on productivity. Its Mutter compositor supports both Wayland and X server, and the GNOME Shell user interface is fully customizable by extensions.
+
+## Enabling GNOME {#sec-gnome-enable}
+
+All of the core apps, optional apps, games, and core developer tools from GNOME are available.
+
+To enable the GNOME desktop use:
+
+```nix
+{
+  services.desktopManager.gnome.enable = true;
+  services.displayManager.gdm.enable = true;
+}
+```
+
+::: {.note}
+While it is not strictly necessary to use GDM as the display manager with GNOME, it is recommended, as some features such as screen lock [might not work](#sec-gnome-faq-can-i-use-lightdm-with-gnome) without it.
+:::
+
+The default applications used in NixOS are very minimal, inspired by the defaults used in [gnome-build-meta](https://gitlab.gnome.org/GNOME/gnome-build-meta/blob/48.0/elements/core/meta-gnome-core-apps.bst).
+
+### GNOME without the apps {#sec-gnome-without-the-apps}
+
+If you’d like to only use the GNOME desktop and not the apps, you can disable them with:
+
+```nix
+{
+  services.gnome.core-apps.enable = false;
+}
+```
+
+and none of them will be installed.
+
+If you’d only like to omit a subset of the core utilities, you can use
+[](#opt-environment.gnome.excludePackages).
+Note that this mechanism can only exclude core utilities, games and core developer tools.
+
+### Disabling GNOME services {#sec-gnome-disabling-services}
+
+It is also possible to disable many of the [core services](https://github.com/NixOS/nixpkgs/blob/b8ec4fd2a4edc4e30d02ba7b1a2cc1358f3db1d5/nixos/modules/services/x11/desktop-managers/gnome.nix#L329-L348). For example, if you do not need indexing files, you can disable TinySPARQL with:
+
+```nix
+{
+  services.gnome.localsearch.enable = false;
+  services.gnome.tinysparql.enable = false;
+}
+```
+
+Note, however, that doing so is not supported and might break some applications. Notably, GNOME Music cannot work without TinySPARQL.
+
+### GNOME games {#sec-gnome-games}
+
+You can install all of the GNOME games with:
+
+```nix
+{
+  services.gnome.games.enable = true;
+}
+```
+
+### GNOME core developer tools {#sec-gnome-core-developer-tools}
+
+You can install GNOME core developer tools with:
+
+```nix
+{
+  services.gnome.core-developer-tools.enable = true;
+}
+```
+
+## Enabling GNOME Flashback {#sec-gnome-enable-flashback}
+
+GNOME Flashback provides a desktop environment based on the classic GNOME 2 architecture. You can enable the default GNOME Flashback session, which uses the Metacity window manager, with:
+
+```nix
+{
+  services.desktopManager.gnome.flashback.enableMetacity = true;
+}
+```
+
+It is also possible to create custom sessions that replace Metacity with a different window manager using [](#opt-services.desktopManager.gnome.flashback.customSessions).
+
+The following example uses `xmonad` window manager:
+
+```nix
+{
+  services.desktopManager.gnome.flashback.customSessions = [
+    {
+      wmName = "xmonad";
+      wmLabel = "XMonad";
+      wmCommand = "${pkgs.haskellPackages.xmonad}/bin/xmonad";
+      enableGnomePanel = false;
+    }
+  ];
+}
+```
+
+## Icons and GTK Themes {#sec-gnome-icons-and-gtk-themes}
+
+Icon themes and GTK themes don’t require any special option to install in NixOS.
+
+You can add them to [](#opt-environment.systemPackages) and switch to them with GNOME Tweaks.
+If you’d like to do this manually in dconf, change the values of the following keys:
+
+```
+/org/gnome/desktop/interface/gtk-theme
+/org/gnome/desktop/interface/icon-theme
+```
+
+in `dconf-editor`
+
+## Shell Extensions {#sec-gnome-shell-extensions}
+
+Most Shell extensions are packaged under the `gnomeExtensions` attribute.
+Some packages that include Shell extensions, like `gpaste`, don’t have their extension decoupled under this attribute.
+
+You can install them like any other package:
+
+```nix
+{
+  environment.systemPackages = [
+    gnomeExtensions.dash-to-dock
+    gnomeExtensions.gsconnect
+    gnomeExtensions.mpris-indicator-button
+  ];
+}
+```
+
+Unfortunately, we lack a way for these to be managed in a completely declarative way.
+So you have to enable them manually with an Extensions application.
+It is possible to use a [GSettings override](#sec-gnome-gsettings-overrides) for this on `org.gnome.shell.enabled-extensions`, but that will only influence the default value.
+
+## GSettings Overrides {#sec-gnome-gsettings-overrides}
+
+Majority of software building on the GNOME platform use GLib’s [GSettings](https://developer.gnome.org/gio/unstable/GSettings.html) system to manage runtime configuration. For our purposes, the system consists of XML schemas describing the individual configuration options, stored in the package, and a settings backend, where the values of the settings are stored. On NixOS, like on most Linux distributions, dconf database is used as the backend.
+
+[GSettings vendor overrides](https://developer.gnome.org/gio/unstable/GSettings.html#id-1.4.19.2.9.25) can be used to adjust the default values for settings of the GNOME desktop and apps by replacing the default values specified in the XML schemas. Using overrides will allow you to pre-seed user settings before you even start the session.
+
+::: {.warning}
+Overrides really only change the default values for GSettings keys so if you or an application changes the setting value, the value set by the override will be ignored. Until [NixOS’s dconf module implements changing values](https://github.com/NixOS/nixpkgs/issues/54150), you will either need to keep that in mind and clear the setting from the backend using `dconf reset` command when that happens, or use the [module from home-manager](https://nix-community.github.io/home-manager/options.html#opt-dconf.settings).
+:::
+
+You can override the default GSettings values using the
+[](#opt-services.desktopManager.gnome.extraGSettingsOverrides) option.
+
+Take note that whatever packages you want to override GSettings for, you need to add them to
+[](#opt-services.desktopManager.gnome.extraGSettingsOverridePackages).
+
+You can use `dconf-editor` tool to explore which GSettings you can set.
+
+### Example {#sec-gnome-gsettings-overrides-example}
+
+```nix
+{
+  services.desktopManager.gnome = {
+    extraGSettingsOverrides = ''
+      # Change default background
+      [org.gnome.desktop.background]
+      picture-uri='file://${pkgs.nixos-artwork.wallpapers.mosaic-blue.gnomeFilePath}'
+
+      # Favorite apps in gnome-shell
+      [org.gnome.shell]
+      favorite-apps=['org.gnome.Console.desktop', 'org.gnome.Nautilus.desktop']
+    '';
+
+    extraGSettingsOverridePackages = [
+      pkgs.gsettings-desktop-schemas # for org.gnome.desktop
+      pkgs.gnome-shell # for org.gnome.shell
+    ];
+  };
+}
+```
+
+## Frequently Asked Questions {#sec-gnome-faq}
+
+### Can I use LightDM with GNOME? {#sec-gnome-faq-can-i-use-lightdm-with-gnome}
+
+Yes you can, and any other display-manager in NixOS.
+
+However, it doesn’t work correctly for the Wayland session of GNOME Shell yet, and
+won’t be able to lock your screen.
+
+See [this issue.](https://github.com/NixOS/nixpkgs/issues/56342)
diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
new file mode 100644
index 000000000000..aa86bc81f70e
--- /dev/null
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -0,0 +1,550 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkOption
+    types
+    mkDefault
+    mkEnableOption
+    literalExpression
+    ;
+
+  cfg = config.services.desktopManager.gnome;
+  serviceCfg = config.services.gnome;
+
+  # Prioritize nautilus by default when opening directories
+  mimeAppsList = pkgs.writeTextFile {
+    name = "gnome-mimeapps";
+    destination = "/share/applications/mimeapps.list";
+    text = ''
+      [Default Applications]
+      inode/directory=nautilus.desktop;org.gnome.Nautilus.desktop
+    '';
+  };
+
+  defaultFavoriteAppsOverride = ''
+    [org.gnome.shell]
+    favorite-apps=[ 'org.gnome.Epiphany.desktop', 'org.gnome.Geary.desktop', 'org.gnome.Calendar.desktop', 'org.gnome.Music.desktop', 'org.gnome.Nautilus.desktop' ]
+  '';
+
+  nixos-background-light = pkgs.nixos-artwork.wallpapers.simple-blue;
+  nixos-background-dark = pkgs.nixos-artwork.wallpapers.simple-dark-gray;
+
+  # TODO: Having https://github.com/NixOS/nixpkgs/issues/54150 would supersede this
+  nixos-gsettings-desktop-schemas = pkgs.gnome.nixos-gsettings-overrides.override {
+    inherit (cfg) extraGSettingsOverrides extraGSettingsOverridePackages favoriteAppsOverride;
+    inherit flashbackEnabled nixos-background-dark nixos-background-light;
+  };
+
+  nixos-background-info = pkgs.writeTextFile rec {
+    name = "nixos-background-info";
+    text = ''
+      <?xml version="1.0"?>
+      <!DOCTYPE wallpapers SYSTEM "gnome-wp-list.dtd">
+      <wallpapers>
+        <wallpaper deleted="false">
+          <name>Blobs</name>
+          <filename>${nixos-background-light.gnomeFilePath}</filename>
+          <filename-dark>${nixos-background-dark.gnomeFilePath}</filename-dark>
+          <options>zoom</options>
+          <shade_type>solid</shade_type>
+          <pcolor>#3a4ba0</pcolor>
+          <scolor>#2f302f</scolor>
+        </wallpaper>
+      </wallpapers>
+    '';
+    destination = "/share/gnome-background-properties/nixos.xml";
+  };
+
+  flashbackEnabled = cfg.flashback.enableMetacity || lib.length cfg.flashback.customSessions > 0;
+  flashbackWms =
+    lib.optional cfg.flashback.enableMetacity {
+      wmName = "metacity";
+      wmLabel = "Metacity";
+      wmCommand = "${pkgs.metacity}/bin/metacity";
+      enableGnomePanel = true;
+    }
+    ++ cfg.flashback.customSessions;
+
+  notExcluded =
+    pkg: mkDefault (utils.disablePackageByName pkg config.environment.gnome.excludePackages);
+
+in
+
+{
+  meta = {
+    doc = ./gnome.md;
+    maintainers = lib.teams.gnome.members;
+  };
+
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "desktopManager" "gnome" "enable" ]
+      [ "services" "desktopManager" "gnome" "enable" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "desktopManager" "gnome" "extraGSettingsOverrides" ]
+      [ "services" "desktopManager" "gnome" "extraGSettingsOverrides" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "desktopManager" "gnome" "extraGSettingsOverridePackages" ]
+      [ "services" "desktopManager" "gnome" "extraGSettingsOverridePackages" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "desktopManager" "gnome" "debug" ]
+      [ "services" "desktopManager" "gnome" "debug" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "desktopManager" "gnome" "sessionPath" ]
+      [ "services" "desktopManager" "gnome" "sessionPath" ]
+    )
+    # flashback options
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "desktopManager" "gnome" "flashback" "customSessions" ]
+      [ "services" "desktopManager" "gnome" "flashback" "customSessions" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "desktopManager" "gnome" "flashback" "enableMetacity" ]
+      [ "services" "desktopManager" "gnome" "flashback" "enableMetacity" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "desktopManager" "gnome" "flashback" "panelModulePackages" ]
+      [ "services" "desktopManager" "gnome" "flashback" "panelModulePackages" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "gnome" "core-utilities" "enable" ]
+      [ "services" "gnome" "core-apps" "enable" ]
+    )
+  ];
+
+  options = {
+
+    services.gnome = {
+      core-os-services.enable = mkEnableOption "essential services for GNOME3";
+      core-shell.enable = mkEnableOption "GNOME Shell services";
+      core-apps.enable = mkEnableOption "GNOME core apps";
+      core-developer-tools.enable = mkEnableOption "GNOME core developer tools";
+      games.enable = mkEnableOption "GNOME games";
+    };
+
+    services.desktopManager.gnome = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable GNOME desktop manager.";
+      };
+
+      sessionPath = mkOption {
+        default = [ ];
+        type = types.listOf types.package;
+        example = literalExpression "[ pkgs.gpaste ]";
+        description = ''
+          Additional list of packages to be added to the session search path.
+          Useful for GNOME Shell extensions or GSettings-conditional autostart.
+
+          Note that this should be a last resort; patching the package is preferred (see GPaste).
+        '';
+      };
+
+      favoriteAppsOverride = mkOption {
+        internal = true; # this is messy
+        default = defaultFavoriteAppsOverride;
+        type = types.lines;
+        example = literalExpression ''
+          '''
+            [org.gnome.shell]
+            favorite-apps=[ 'firefox.desktop', 'org.gnome.Calendar.desktop' ]
+          '''
+        '';
+        description = "List of desktop files to put as favorite apps into pkgs.gnome-shell. These need to be installed somehow globally.";
+      };
+
+      extraGSettingsOverrides = mkOption {
+        default = "";
+        type = types.lines;
+        description = "Additional gsettings overrides.";
+      };
+
+      extraGSettingsOverridePackages = mkOption {
+        default = [ ];
+        type = types.listOf types.path;
+        description = "List of packages for which gsettings are overridden.";
+      };
+
+      debug = mkEnableOption "pkgs.gnome-session debug messages";
+
+      flashback = {
+        enableMetacity = mkEnableOption "the standard GNOME Flashback session with Metacity";
+
+        customSessions = mkOption {
+          type = types.listOf (
+            types.submodule {
+              options = {
+                wmName = mkOption {
+                  type = types.strMatching "[a-zA-Z0-9_-]+";
+                  description = "A unique identifier for the window manager.";
+                  example = "xmonad";
+                };
+
+                wmLabel = mkOption {
+                  type = types.str;
+                  description = "The name of the window manager to show in the session chooser.";
+                  example = "XMonad";
+                };
+
+                wmCommand = mkOption {
+                  type = types.str;
+                  description = "The executable of the window manager to use.";
+                  example = literalExpression ''"''${pkgs.haskellPackages.xmonad}/bin/xmonad"'';
+                };
+
+                enableGnomePanel = mkOption {
+                  type = types.bool;
+                  default = true;
+                  example = false;
+                  description = "Whether to enable the GNOME panel in this session.";
+                };
+              };
+            }
+          );
+          default = [ ];
+          description = "Other GNOME Flashback sessions to enable.";
+        };
+
+        panelModulePackages = mkOption {
+          default = [ pkgs.gnome-applets ];
+          defaultText = literalExpression "[ pkgs.gnome-applets ]";
+          type = types.listOf types.package;
+          description = ''
+            Packages containing modules that should be made available to `pkgs.gnome-panel` (usually for applets).
+
+            If you're packaging something to use here, please install the modules in `$out/lib/gnome-panel/modules`.
+          '';
+        };
+      };
+    };
+
+    environment.gnome.excludePackages = mkOption {
+      default = [ ];
+      example = literalExpression "[ pkgs.totem ]";
+      type = types.listOf types.package;
+      description = "Which packages gnome should exclude from the default environment";
+    };
+
+  };
+
+  config = lib.mkMerge [
+    (lib.mkIf (cfg.enable || flashbackEnabled) {
+      # Seed our configuration into nixos-generate-config
+      system.nixos-generate-config.desktopConfiguration = [
+        ''
+          # Enable the GNOME Desktop Environment.
+          services.displayManager.gdm.enable = true;
+          services.desktopManager.gnome.enable = true;
+        ''
+      ];
+
+      services.gnome.core-os-services.enable = true;
+      services.gnome.core-shell.enable = true;
+      services.gnome.core-apps.enable = mkDefault true;
+
+      services.displayManager.sessionPackages = [ pkgs.gnome-session.sessions ];
+
+      environment.extraInit = ''
+        ${lib.concatMapStrings (p: ''
+          if [ -d "${p}/share/gsettings-schemas/${p.name}" ]; then
+            export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${p}/share/gsettings-schemas/${p.name}
+          fi
+
+          if [ -d "${p}/lib/girepository-1.0" ]; then
+            export GI_TYPELIB_PATH=$GI_TYPELIB_PATH''${GI_TYPELIB_PATH:+:}${p}/lib/girepository-1.0
+            export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}${p}/lib
+          fi
+        '') cfg.sessionPath}
+      '';
+
+      environment.systemPackages = cfg.sessionPath;
+
+      environment.sessionVariables.GNOME_SESSION_DEBUG = lib.mkIf cfg.debug "1";
+
+      # Override GSettings schemas
+      environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-desktop-schemas}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
+    })
+
+    (lib.mkIf flashbackEnabled {
+      services.displayManager.sessionPackages =
+        let
+          wmNames = map (wm: wm.wmName) flashbackWms;
+          namesAreUnique = lib.unique wmNames == wmNames;
+        in
+        assert (lib.assertMsg namesAreUnique "Flashback WM names must be unique.");
+        map (
+          wm:
+          pkgs.gnome-flashback.mkSessionForWm {
+            inherit (wm) wmName wmLabel wmCommand;
+          }
+        ) flashbackWms;
+
+      security.pam.services.gnome-flashback = {
+        enableGnomeKeyring = true;
+      };
+
+      systemd.packages = [
+        pkgs.gnome-flashback
+      ] ++ map pkgs.gnome-flashback.mkSystemdTargetForWm flashbackWms;
+
+      environment.systemPackages =
+        [
+          pkgs.gnome-flashback
+          (pkgs.gnome-panel-with-modules.override {
+            panelModulePackages = cfg.flashback.panelModulePackages;
+          })
+        ]
+        # For /share/applications/${wmName}.desktop
+        ++ (map (
+          wm: pkgs.gnome-flashback.mkWmApplication { inherit (wm) wmName wmLabel wmCommand; }
+        ) flashbackWms)
+        # For /share/pkgs.gnome-session/sessions/gnome-flashback-${wmName}.session
+        ++ (map (
+          wm: pkgs.gnome-flashback.mkGnomeSession { inherit (wm) wmName wmLabel enableGnomePanel; }
+        ) flashbackWms);
+    })
+
+    (lib.mkIf serviceCfg.core-os-services.enable {
+      hardware.bluetooth.enable = mkDefault true;
+      programs.dconf.enable = true;
+      security.polkit.enable = true;
+      security.rtkit.enable = mkDefault true;
+      services.accounts-daemon.enable = true;
+      services.dleyna.enable = mkDefault true;
+      services.power-profiles-daemon.enable = mkDefault true;
+      services.gnome.at-spi2-core.enable = true;
+      services.gnome.evolution-data-server.enable = true;
+      services.gnome.gnome-keyring.enable = true;
+      services.gnome.gnome-online-accounts.enable = mkDefault true;
+      services.gnome.localsearch.enable = mkDefault true;
+      services.gnome.tinysparql.enable = mkDefault true;
+      services.hardware.bolt.enable = mkDefault true;
+      # TODO: Enable once #177946 is resolved
+      # services.packagekit.enable = mkDefault true;
+      services.udisks2.enable = true;
+      services.upower.enable = config.powerManagement.enable;
+      services.libinput.enable = mkDefault true; # for controlling touchpad settings via gnome control center
+
+      # Explicitly enabled since GNOME will be severely broken without these.
+      xdg.mime.enable = true;
+      xdg.icons.enable = true;
+
+      xdg.portal.enable = true;
+      xdg.portal.extraPortals = [
+        pkgs.xdg-desktop-portal-gnome
+        pkgs.xdg-desktop-portal-gtk
+      ];
+      xdg.portal.configPackages = mkDefault [ pkgs.gnome-session ];
+
+      networking.networkmanager.enable = mkDefault true;
+
+      services.xserver.updateDbusEnvironment = true;
+
+      # gnome has a custom alert theme but it still
+      # inherits from the freedesktop theme.
+      environment.systemPackages = with pkgs; [
+        sound-theme-freedesktop
+      ];
+
+      # Needed for themes and backgrounds
+      environment.pathsToLink = [
+        "/share" # TODO: https://github.com/NixOS/nixpkgs/issues/47173
+      ];
+    })
+
+    (lib.mkIf serviceCfg.core-shell.enable {
+      services.desktopManager.gnome.sessionPath = [
+        pkgs.gnome-shell
+      ];
+
+      services.colord.enable = mkDefault true;
+      services.gnome.glib-networking.enable = true;
+      services.gnome.gnome-browser-connector.enable = mkDefault true;
+      services.gnome.gnome-initial-setup.enable = mkDefault true;
+      services.gnome.gnome-remote-desktop.enable = mkDefault true;
+      services.gnome.gnome-settings-daemon.enable = true;
+      services.gnome.gnome-user-share.enable = mkDefault true;
+      services.gnome.rygel.enable = mkDefault true;
+      services.gvfs.enable = true;
+      services.system-config-printer.enable = (lib.mkIf config.services.printing.enable (mkDefault true));
+
+      systemd.packages = [
+        pkgs.gnome-session
+        pkgs.gnome-shell
+      ];
+
+      services.udev.packages = [
+        # Force enable KMS modifiers for devices that require them.
+        # https://gitlab.gnome.org/GNOME/pkgs.mutter/-/merge_requests/1443
+        pkgs.mutter
+      ];
+
+      services.avahi.enable = mkDefault true;
+
+      services.geoclue2.enable = mkDefault true;
+      services.geoclue2.enableDemoAgent = false; # GNOME has its own geoclue agent
+
+      services.geoclue2.appConfig.gnome-datetime-panel = {
+        isAllowed = true;
+        isSystem = true;
+      };
+      services.geoclue2.appConfig.gnome-color-panel = {
+        isAllowed = true;
+        isSystem = true;
+      };
+      services.geoclue2.appConfig."org.gnome.Shell" = {
+        isAllowed = true;
+        isSystem = true;
+      };
+
+      services.orca.enable = notExcluded pkgs.orca;
+
+      fonts.packages = utils.removePackagesByName [
+        pkgs.adwaita-fonts
+      ] config.environment.gnome.excludePackages;
+
+      # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/blob/gnome-48/elements/core/meta-gnome-core-shell.bst
+      environment.systemPackages =
+        let
+          mandatoryPackages = [
+            pkgs.gnome-shell
+          ];
+          optionalPackages = [
+            pkgs.adwaita-icon-theme
+            nixos-background-info
+            pkgs.gnome-backgrounds
+            pkgs.gnome-bluetooth
+            pkgs.gnome-color-manager
+            pkgs.gnome-control-center
+            pkgs.gnome-tour # GNOME Shell detects the .desktop file on first log-in.
+            pkgs.gnome-user-docs
+            pkgs.glib # for gsettings program
+            pkgs.gnome-menus
+            pkgs.gtk3.out # for gtk-launch program
+            pkgs.xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
+            pkgs.xdg-user-dirs-gtk # Used to create the default bookmarks
+          ];
+        in
+        mandatoryPackages
+        ++ utils.removePackagesByName optionalPackages config.environment.gnome.excludePackages;
+    })
+
+    # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/gnome-48/elements/core/meta-gnome-core-apps.bst
+    (lib.mkIf serviceCfg.core-apps.enable {
+      environment.systemPackages = utils.removePackagesByName (
+        [
+          pkgs.baobab
+          pkgs.decibels
+          pkgs.epiphany
+          pkgs.gnome-text-editor
+          pkgs.gnome-calculator
+          pkgs.gnome-calendar
+          pkgs.gnome-characters
+          pkgs.gnome-clocks
+          pkgs.gnome-console
+          pkgs.gnome-contacts
+          pkgs.gnome-font-viewer
+          pkgs.gnome-logs
+          pkgs.gnome-maps
+          pkgs.gnome-music
+          pkgs.gnome-system-monitor
+          pkgs.gnome-weather
+          pkgs.loupe
+          pkgs.nautilus
+          pkgs.gnome-connections
+          pkgs.simple-scan
+          pkgs.snapshot
+          pkgs.totem
+          pkgs.yelp
+        ]
+        ++ lib.optionals config.services.flatpak.enable [
+          # Since PackageKit Nix support is not there yet,
+          # only install gnome-software if flatpak is enabled.
+          pkgs.gnome-software
+        ]
+      ) config.environment.gnome.excludePackages;
+
+      # Enable default program modules
+      # Since some of these have a corresponding package, we only
+      # enable that program module if the package hasn't been excluded
+      # through `environment.gnome.excludePackages`
+      programs.evince.enable = notExcluded pkgs.evince;
+      programs.file-roller.enable = notExcluded pkgs.file-roller;
+      programs.geary.enable = notExcluded pkgs.geary;
+      programs.gnome-disks.enable = notExcluded pkgs.gnome-disk-utility;
+      programs.seahorse.enable = notExcluded pkgs.seahorse;
+      services.gnome.sushi.enable = notExcluded pkgs.sushi;
+
+      # VTE shell integration for gnome-console
+      programs.bash.vteIntegration = mkDefault true;
+      programs.zsh.vteIntegration = mkDefault true;
+
+      # Let nautilus find extensions
+      # TODO: Create nautilus-with-extensions package
+      environment.sessionVariables.NAUTILUS_4_EXTENSION_DIR = "${config.system.path}/lib/nautilus/extensions-4";
+
+      # Override default mimeapps for nautilus
+      environment.sessionVariables.XDG_DATA_DIRS = [ "${mimeAppsList}/share" ];
+
+      environment.pathsToLink = [
+        "/share/nautilus-python/extensions"
+      ];
+    })
+
+    (lib.mkIf serviceCfg.games.enable {
+      environment.systemPackages = utils.removePackagesByName [
+        pkgs.aisleriot
+        pkgs.atomix
+        pkgs.five-or-more
+        pkgs.four-in-a-row
+        pkgs.gnome-2048
+        pkgs.gnome-chess
+        pkgs.gnome-klotski
+        pkgs.gnome-mahjongg
+        pkgs.gnome-mines
+        pkgs.gnome-nibbles
+        pkgs.gnome-robots
+        pkgs.gnome-sudoku
+        pkgs.gnome-taquin
+        pkgs.gnome-tetravex
+        pkgs.hitori
+        pkgs.iagno
+        pkgs.lightsoff
+        pkgs.quadrapassel
+        pkgs.swell-foop
+        pkgs.tali
+      ] config.environment.gnome.excludePackages;
+    })
+
+    # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/gnome-48/elements/core/meta-gnome-core-developer-tools.bst
+    (lib.mkIf serviceCfg.core-developer-tools.enable {
+      environment.systemPackages = utils.removePackagesByName [
+        pkgs.dconf-editor
+        pkgs.devhelp
+        pkgs.d-spy
+        pkgs.gnome-builder
+        # boxes would make sense in this option, however
+        # it doesn't function well enough to be included
+        # in default configurations.
+        # https://github.com/NixOS/nixpkgs/issues/60908
+        # pkgs.gnome-boxes
+        pkgs.sysprof
+      ] config.environment.gnome.excludePackages;
+
+      services.sysprof.enable = notExcluded pkgs.sysprof;
+    })
+  ];
+
+}
diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
index 2bcef6106cc0..50afbd9f6ffb 100644
--- a/nixos/modules/services/display-managers/default.nix
+++ b/nixos/modules/services/display-managers/default.nix
@@ -257,7 +257,7 @@ in
         dmConf = config.services.xserver.displayManager;
         noDmUsed =
           !(
-            dmConf.gdm.enable || cfg.sddm.enable || dmConf.xpra.enable || dmConf.lightdm.enable || cfg.ly.enable
+            cfg.gdm.enable || cfg.sddm.enable || dmConf.xpra.enable || dmConf.lightdm.enable || cfg.ly.enable
           );
       in
       lib.mkIf noDmUsed (lib.mkDefault false);
diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
new file mode 100644
index 000000000000..960684809711
--- /dev/null
+++ b/nixos/modules/services/display-managers/gdm.nix
@@ -0,0 +1,420 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+
+  cfg = config.services.displayManager.gdm;
+  gdm = pkgs.gdm;
+  xdmcfg = config.services.xserver.displayManager;
+  pamLogin = config.security.pam.services.login;
+  settingsFormat = pkgs.formats.ini { };
+  configFile = settingsFormat.generate "custom.conf" cfg.settings;
+
+  xSessionWrapper =
+    if (xdmcfg.setupCommands == "") then
+      null
+    else
+      pkgs.writeScript "gdm-x-session-wrapper" ''
+        #!${pkgs.bash}/bin/bash
+        ${xdmcfg.setupCommands}
+        exec "$@"
+      '';
+
+  # Solves problems like:
+  # https://wiki.archlinux.org/index.php/Talk:Bluetooth_headset#GDMs_pulseaudio_instance_captures_bluetooth_headset
+  # Instead of blacklisting plugins, we use Fedora's PulseAudio configuration for GDM:
+  # https://src.fedoraproject.org/rpms/gdm/blob/master/f/default.pa-for-gdm
+  pulseConfig = pkgs.writeText "default.pa" ''
+    load-module module-device-restore
+    load-module module-card-restore
+    load-module module-udev-detect
+    load-module module-native-protocol-unix
+    load-module module-default-device-restore
+    load-module module-always-sink
+    load-module module-intended-roles
+    load-module module-suspend-on-idle
+    load-module module-position-event-sounds
+  '';
+
+  defaultSessionName = config.services.displayManager.defaultSession;
+
+  setSessionScript = pkgs.callPackage ../x11/display-managers/account-service-util.nix { };
+in
+
+{
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "displayManager" "gdm" "autoLogin" "enable" ]
+      [
+        "services"
+        "displayManager"
+        "autoLogin"
+        "enable"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "displayManager" "gdm" "autoLogin" "user" ]
+      [
+        "services"
+        "displayManager"
+        "autoLogin"
+        "user"
+      ]
+    )
+
+    (lib.mkRemovedOptionModule [
+      "services"
+      "xserver"
+      "displayManager"
+      "gdm"
+      "nvidiaWayland"
+    ] "We defer to GDM whether Wayland should be enabled.")
+
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "displayManager" "gdm" "enable" ]
+      [ "services" "displayManager" "gdm" "enable" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "displayManager" "gdm" "debug" ]
+      [ "services" "displayManager" "gdm" "debug" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "displayManager" "gdm" "banner" ]
+      [ "services" "displayManager" "gdm" "banner" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "displayManager" "gdm" "settings" ]
+      [ "services" "displayManager" "gdm" "settings" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "displayManager" "gdm" "wayland" ]
+      [ "services" "displayManager" "gdm" "wayland" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "displayManager" "gdm" "autoSuspend" ]
+      [ "services" "displayManager" "gdm" "autoSuspend" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "displayManager" "gdm" "autoLogin" "delay" ]
+      [ "services" "displayManager" "gdm" "autoLogin" "delay" ]
+    )
+  ];
+
+  meta = {
+    maintainers = lib.teams.gnome.members;
+  };
+
+  ###### interface
+
+  options = {
+
+    services.displayManager.gdm = {
+
+      enable = lib.mkEnableOption "GDM, the GNOME Display Manager";
+
+      debug = lib.mkEnableOption "debugging messages in GDM";
+
+      # Auto login options specific to GDM
+      autoLogin.delay = lib.mkOption {
+        type = lib.types.int;
+        default = 0;
+        description = ''
+          Seconds of inactivity after which the autologin will be performed.
+        '';
+      };
+
+      wayland = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Allow GDM to run on Wayland instead of Xserver.
+        '';
+      };
+
+      autoSuspend = lib.mkOption {
+        default = true;
+        description = ''
+          On the GNOME Display Manager login screen, suspend the machine after inactivity.
+          (Does not affect automatic suspend while logged in, or at lock screen.)
+        '';
+        type = lib.types.bool;
+      };
+
+      banner = lib.mkOption {
+        type = lib.types.nullOr lib.types.lines;
+        default = null;
+        example = ''
+          foo
+          bar
+          baz
+        '';
+        description = ''
+          Optional message to display on the login screen.
+        '';
+      };
+
+      settings = lib.mkOption {
+        type = settingsFormat.type;
+        default = { };
+        example = {
+          debug.enable = true;
+        };
+        description = ''
+          Options passed to the gdm daemon.
+          See [here](https://help.gnome.org/admin/gdm/stable/configuration.html.en#daemonconfig) for supported options.
+        '';
+      };
+
+    };
+
+  };
+
+  ###### implementation
+
+  config = lib.mkIf cfg.enable {
+
+    services.xserver.displayManager.lightdm.enable = false;
+
+    users.users.gdm = {
+      name = "gdm";
+      uid = config.ids.uids.gdm;
+      group = "gdm";
+      home = "/run/gdm";
+      description = "GDM user";
+    };
+
+    users.groups.gdm.gid = config.ids.gids.gdm;
+
+    # GDM needs different xserverArgs, presumable because using wayland by default.
+    services.xserver.tty = null;
+    services.xserver.display = null;
+    services.xserver.verbose = null;
+
+    services.displayManager = {
+      # Enable desktop session data
+      enable = true;
+
+      environment =
+        {
+          GDM_X_SERVER_EXTRA_ARGS = toString (lib.filter (arg: arg != "-terminate") xdmcfg.xserverArgs);
+          XDG_DATA_DIRS = lib.makeSearchPath "share" [
+            gdm # for gnome-login.session
+            config.services.displayManager.sessionData.desktops
+            pkgs.gnome-control-center # for accessibility icon
+            pkgs.adwaita-icon-theme
+            pkgs.hicolor-icon-theme # empty icon theme as a base
+          ];
+        }
+        // lib.optionalAttrs (xSessionWrapper != null) {
+          # Make GDM use this wrapper before running the session, which runs the
+          # configured setupCommands. This relies on a patched GDM which supports
+          # this environment variable.
+          GDM_X_SESSION_WRAPPER = "${xSessionWrapper}";
+        };
+      execCmd = "exec ${gdm}/bin/gdm";
+      preStart = lib.optionalString (defaultSessionName != null) ''
+        # Set default session in session chooser to a specified values – basically ignore session history.
+        ${setSessionScript}/bin/set-session ${config.services.displayManager.sessionData.autologinSession}
+      '';
+    };
+
+    systemd.tmpfiles.rules =
+      [
+        "d /run/gdm/.config 0711 gdm gdm"
+      ]
+      ++ lib.optionals config.services.pulseaudio.enable [
+        "d /run/gdm/.config/pulse 0711 gdm gdm"
+        "L+ /run/gdm/.config/pulse/${pulseConfig.name} - - - - ${pulseConfig}"
+      ]
+      ++ lib.optionals config.services.gnome.gnome-initial-setup.enable [
+        # Create stamp file for gnome-initial-setup to prevent it starting in GDM.
+        "f /run/gdm/.config/gnome-initial-setup-done 0711 gdm gdm - yes"
+      ];
+
+    # Otherwise GDM will not be able to start correctly and display Wayland sessions
+    systemd.packages = [
+      gdm
+      pkgs.gnome-session
+      pkgs.gnome-shell
+    ];
+    environment.systemPackages = [
+      pkgs.adwaita-icon-theme
+      pkgs.gdm # For polkit rules
+    ];
+
+    # We dont use the upstream gdm service
+    # it has to be disabled since the gdm package has it
+    # https://github.com/NixOS/nixpkgs/issues/108672
+    systemd.services.gdm.enable = false;
+
+    systemd.services.display-manager.wants = [
+      # Because sd_login_monitor_new requires /run/systemd/machines
+      "systemd-machined.service"
+      # setSessionScript wants AccountsService
+      "accounts-daemon.service"
+    ];
+
+    systemd.services.display-manager.after = [
+      "rc-local.service"
+      "systemd-machined.service"
+      "systemd-user-sessions.service"
+      "getty@tty${gdm.initialVT}.service"
+      "plymouth-quit.service"
+      "plymouth-start.service"
+    ];
+    systemd.services.display-manager.conflicts = [
+      "getty@tty${gdm.initialVT}.service"
+      "plymouth-quit.service"
+    ];
+    systemd.services.display-manager.onFailure = [
+      "plymouth-quit.service"
+    ];
+
+    # Prevent nixos-rebuild switch from bringing down the graphical
+    # session. (If multi-user.target wants plymouth-quit.service which
+    # conflicts display-manager.service, then when nixos-rebuild
+    # switch starts multi-user.target, display-manager.service is
+    # stopped so plymouth-quit.service can be started.)
+    systemd.services.plymouth-quit = lib.mkIf config.boot.plymouth.enable {
+      wantedBy = lib.mkForce [ ];
+    };
+
+    systemd.services.display-manager.serviceConfig = {
+      # Restart = "always"; - already defined in xserver.nix
+      KillMode = "mixed";
+      IgnoreSIGPIPE = "no";
+      BusName = "org.gnome.DisplayManager";
+      StandardError = "inherit";
+      ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
+      KeyringMode = "shared";
+      EnvironmentFile = "-/etc/locale.conf";
+    };
+
+    systemd.services.display-manager.path = [ pkgs.gnome-session ];
+
+    # Allow choosing an user account
+    services.accounts-daemon.enable = true;
+
+    services.dbus.packages = [ gdm ];
+
+    systemd.user.services.dbus.wantedBy = [ "default.target" ];
+
+    programs.dconf.profiles.gdm.databases =
+      lib.optionals (!cfg.autoSuspend) [
+        {
+          settings."org/gnome/settings-daemon/plugins/power" = {
+            sleep-inactive-ac-type = "nothing";
+            sleep-inactive-battery-type = "nothing";
+            sleep-inactive-ac-timeout = lib.gvariant.mkInt32 0;
+            sleep-inactive-battery-timeout = lib.gvariant.mkInt32 0;
+          };
+        }
+      ]
+      ++ lib.optionals (cfg.banner != null) [
+        {
+          settings."org/gnome/login-screen" = {
+            banner-message-enable = true;
+            banner-message-text = cfg.banner;
+          };
+        }
+      ]
+      ++ [ "${gdm}/share/gdm/greeter-dconf-defaults" ];
+
+    # Use AutomaticLogin if delay is zero, because it's immediate.
+    # Otherwise with TimedLogin with zero seconds the prompt is still
+    # presented and there's a little delay.
+    services.displayManager.gdm.settings = {
+      daemon = lib.mkMerge [
+        { WaylandEnable = cfg.wayland; }
+        # nested if else didn't work
+        (lib.mkIf (config.services.displayManager.autoLogin.enable && cfg.autoLogin.delay != 0) {
+          TimedLoginEnable = true;
+          TimedLogin = config.services.displayManager.autoLogin.user;
+          TimedLoginDelay = cfg.autoLogin.delay;
+        })
+        (lib.mkIf (config.services.displayManager.autoLogin.enable && cfg.autoLogin.delay == 0) {
+          AutomaticLoginEnable = true;
+          AutomaticLogin = config.services.displayManager.autoLogin.user;
+        })
+      ];
+      debug = lib.mkIf cfg.debug {
+        Enable = true;
+      };
+    };
+
+    environment.etc."gdm/custom.conf".source = configFile;
+
+    environment.etc."gdm/Xsession".source = config.services.displayManager.sessionData.wrapper;
+
+    # GDM LFS PAM modules, adapted somehow to NixOS
+    security.pam.services = {
+      gdm-launch-environment.text = ''
+        auth     required       pam_succeed_if.so audit quiet_success user = gdm
+        auth     optional       pam_permit.so
+
+        account  required       pam_succeed_if.so audit quiet_success user = gdm
+        account  sufficient     pam_unix.so
+
+        password required       pam_deny.so
+
+        session  required       pam_succeed_if.so audit quiet_success user = gdm
+        session  required       pam_env.so conffile=/etc/pam/environment readenv=0
+        session  optional       ${config.systemd.package}/lib/security/pam_systemd.so
+        session  optional       pam_keyinit.so force revoke
+        session  optional       pam_permit.so
+      '';
+
+      gdm-password.text = ''
+        auth      substack      login
+        account   include       login
+        password  substack      login
+        session   include       login
+      '';
+
+      gdm-autologin.text = ''
+        auth      requisite     pam_nologin.so
+        auth      required      pam_succeed_if.so uid >= 1000 quiet
+        ${lib.optionalString (pamLogin.enable && pamLogin.enableGnomeKeyring) ''
+          auth       [success=ok default=1]      ${gdm}/lib/security/pam_gdm.so
+          auth       optional                    ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so
+        ''}
+        auth      required      pam_permit.so
+
+        account   sufficient    pam_unix.so
+
+        password  requisite     pam_unix.so nullok yescrypt
+
+        session   optional      pam_keyinit.so revoke
+        session   include       login
+      '';
+
+      # This would block password prompt when included by gdm-password.
+      # GDM will instead run gdm-fingerprint in parallel.
+      login.fprintAuth = lib.mkIf config.services.fprintd.enable false;
+
+      gdm-fingerprint.text = lib.mkIf config.services.fprintd.enable ''
+        auth       required                    pam_shells.so
+        auth       requisite                   pam_nologin.so
+        auth       requisite                   pam_faillock.so      preauth
+        auth       required                    ${pkgs.fprintd}/lib/security/pam_fprintd.so
+        auth       required                    pam_env.so
+        ${lib.optionalString (pamLogin.enable && pamLogin.enableGnomeKeyring) ''
+          auth       [success=ok default=1]      ${gdm}/lib/security/pam_gdm.so
+          auth       optional                    ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so
+        ''}
+
+        account    include                     login
+
+        password   required                    pam_deny.so
+
+        session    include                     login
+      '';
+    };
+
+  };
+
+}
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 747f838e90ee..9dbb9a42d4fa 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -31,7 +31,6 @@ in
     ./lumina.nix
     ./lxqt.nix
     ./enlightenment.nix
-    ./gnome.nix
     ./retroarch.nix
     ./kodi.nix
     ./mate.nix
@@ -43,6 +42,7 @@ in
     ./deepin.nix
     ../../desktop-managers/lomiri.nix
     ../../desktop-managers/cosmic.nix
+    ../../desktop-managers/gnome.nix
   ];
 
   options = {
diff --git a/nixos/modules/services/x11/desktop-managers/gnome.md b/nixos/modules/services/x11/desktop-managers/gnome.md
deleted file mode 100644
index 7f7801305e23..000000000000
--- a/nixos/modules/services/x11/desktop-managers/gnome.md
+++ /dev/null
@@ -1,185 +0,0 @@
-# GNOME Desktop {#chap-gnome}
-
-GNOME provides a simple, yet full-featured desktop environment with a focus on productivity. Its Mutter compositor supports both Wayland and X server, and the GNOME Shell user interface is fully customizable by extensions.
-
-## Enabling GNOME {#sec-gnome-enable}
-
-All of the core apps, optional apps, games, and core developer tools from GNOME are available.
-
-To enable the GNOME desktop use:
-
-```nix
-{
-  services.xserver.desktopManager.gnome.enable = true;
-  services.xserver.displayManager.gdm.enable = true;
-}
-```
-
-::: {.note}
-While it is not strictly necessary to use GDM as the display manager with GNOME, it is recommended, as some features such as screen lock [might not work](#sec-gnome-faq-can-i-use-lightdm-with-gnome) without it.
-:::
-
-The default applications used in NixOS are very minimal, inspired by the defaults used in [gnome-build-meta](https://gitlab.gnome.org/GNOME/gnome-build-meta/blob/48.0/elements/core/meta-gnome-core-apps.bst).
-
-### GNOME without the apps {#sec-gnome-without-the-apps}
-
-If you’d like to only use the GNOME desktop and not the apps, you can disable them with:
-
-```nix
-{
-  services.gnome.core-apps.enable = false;
-}
-```
-
-and none of them will be installed.
-
-If you’d only like to omit a subset of the core utilities, you can use
-[](#opt-environment.gnome.excludePackages).
-Note that this mechanism can only exclude core utilities, games and core developer tools.
-
-### Disabling GNOME services {#sec-gnome-disabling-services}
-
-It is also possible to disable many of the [core services](https://github.com/NixOS/nixpkgs/blob/b8ec4fd2a4edc4e30d02ba7b1a2cc1358f3db1d5/nixos/modules/services/x11/desktop-managers/gnome.nix#L329-L348). For example, if you do not need indexing files, you can disable TinySPARQL with:
-
-```nix
-{
-  services.gnome.localsearch.enable = false;
-  services.gnome.tinysparql.enable = false;
-}
-```
-
-Note, however, that doing so is not supported and might break some applications. Notably, GNOME Music cannot work without TinySPARQL.
-
-### GNOME games {#sec-gnome-games}
-
-You can install all of the GNOME games with:
-
-```nix
-{
-  services.gnome.games.enable = true;
-}
-```
-
-### GNOME core developer tools {#sec-gnome-core-developer-tools}
-
-You can install GNOME core developer tools with:
-
-```nix
-{
-  services.gnome.core-developer-tools.enable = true;
-}
-```
-
-## Enabling GNOME Flashback {#sec-gnome-enable-flashback}
-
-GNOME Flashback provides a desktop environment based on the classic GNOME 2 architecture. You can enable the default GNOME Flashback session, which uses the Metacity window manager, with:
-
-```nix
-{
-  services.xserver.desktopManager.gnome.flashback.enableMetacity = true;
-}
-```
-
-It is also possible to create custom sessions that replace Metacity with a different window manager using [](#opt-services.xserver.desktopManager.gnome.flashback.customSessions).
-
-The following example uses `xmonad` window manager:
-
-```nix
-{
-  services.xserver.desktopManager.gnome.flashback.customSessions = [
-    {
-      wmName = "xmonad";
-      wmLabel = "XMonad";
-      wmCommand = "${pkgs.haskellPackages.xmonad}/bin/xmonad";
-      enableGnomePanel = false;
-    }
-  ];
-}
-```
-
-## Icons and GTK Themes {#sec-gnome-icons-and-gtk-themes}
-
-Icon themes and GTK themes don’t require any special option to install in NixOS.
-
-You can add them to [](#opt-environment.systemPackages) and switch to them with GNOME Tweaks.
-If you’d like to do this manually in dconf, change the values of the following keys:
-
-```
-/org/gnome/desktop/interface/gtk-theme
-/org/gnome/desktop/interface/icon-theme
-```
-
-in `dconf-editor`
-
-## Shell Extensions {#sec-gnome-shell-extensions}
-
-Most Shell extensions are packaged under the `gnomeExtensions` attribute.
-Some packages that include Shell extensions, like `gpaste`, don’t have their extension decoupled under this attribute.
-
-You can install them like any other package:
-
-```nix
-{
-  environment.systemPackages = [
-    gnomeExtensions.dash-to-dock
-    gnomeExtensions.gsconnect
-    gnomeExtensions.mpris-indicator-button
-  ];
-}
-```
-
-Unfortunately, we lack a way for these to be managed in a completely declarative way.
-So you have to enable them manually with an Extensions application.
-It is possible to use a [GSettings override](#sec-gnome-gsettings-overrides) for this on `org.gnome.shell.enabled-extensions`, but that will only influence the default value.
-
-## GSettings Overrides {#sec-gnome-gsettings-overrides}
-
-Majority of software building on the GNOME platform use GLib’s [GSettings](https://developer.gnome.org/gio/unstable/GSettings.html) system to manage runtime configuration. For our purposes, the system consists of XML schemas describing the individual configuration options, stored in the package, and a settings backend, where the values of the settings are stored. On NixOS, like on most Linux distributions, dconf database is used as the backend.
-
-[GSettings vendor overrides](https://developer.gnome.org/gio/unstable/GSettings.html#id-1.4.19.2.9.25) can be used to adjust the default values for settings of the GNOME desktop and apps by replacing the default values specified in the XML schemas. Using overrides will allow you to pre-seed user settings before you even start the session.
-
-::: {.warning}
-Overrides really only change the default values for GSettings keys so if you or an application changes the setting value, the value set by the override will be ignored. Until [NixOS’s dconf module implements changing values](https://github.com/NixOS/nixpkgs/issues/54150), you will either need to keep that in mind and clear the setting from the backend using `dconf reset` command when that happens, or use the [module from home-manager](https://nix-community.github.io/home-manager/options.html#opt-dconf.settings).
-:::
-
-You can override the default GSettings values using the
-[](#opt-services.xserver.desktopManager.gnome.extraGSettingsOverrides) option.
-
-Take note that whatever packages you want to override GSettings for, you need to add them to
-[](#opt-services.xserver.desktopManager.gnome.extraGSettingsOverridePackages).
-
-You can use `dconf-editor` tool to explore which GSettings you can set.
-
-### Example {#sec-gnome-gsettings-overrides-example}
-
-```nix
-{
-  services.xserver.desktopManager.gnome = {
-    extraGSettingsOverrides = ''
-      # Change default background
-      [org.gnome.desktop.background]
-      picture-uri='file://${pkgs.nixos-artwork.wallpapers.mosaic-blue.gnomeFilePath}'
-
-      # Favorite apps in gnome-shell
-      [org.gnome.shell]
-      favorite-apps=['org.gnome.Console.desktop', 'org.gnome.Nautilus.desktop']
-    '';
-
-    extraGSettingsOverridePackages = [
-      pkgs.gsettings-desktop-schemas # for org.gnome.desktop
-      pkgs.gnome-shell # for org.gnome.shell
-    ];
-  };
-}
-```
-
-## Frequently Asked Questions {#sec-gnome-faq}
-
-### Can I use LightDM with GNOME? {#sec-gnome-faq-can-i-use-lightdm-with-gnome}
-
-Yes you can, and any other display-manager in NixOS.
-
-However, it doesn’t work correctly for the Wayland session of GNOME Shell yet, and
-won’t be able to lock your screen.
-
-See [this issue.](https://github.com/NixOS/nixpkgs/issues/56342)
diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
deleted file mode 100644
index 1f980444e644..000000000000
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ /dev/null
@@ -1,518 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  utils,
-  ...
-}:
-
-let
-  inherit (lib)
-    mkOption
-    types
-    mkDefault
-    mkEnableOption
-    literalExpression
-    ;
-
-  cfg = config.services.xserver.desktopManager.gnome;
-  serviceCfg = config.services.gnome;
-
-  # Prioritize nautilus by default when opening directories
-  mimeAppsList = pkgs.writeTextFile {
-    name = "gnome-mimeapps";
-    destination = "/share/applications/mimeapps.list";
-    text = ''
-      [Default Applications]
-      inode/directory=nautilus.desktop;org.gnome.Nautilus.desktop
-    '';
-  };
-
-  defaultFavoriteAppsOverride = ''
-    [org.gnome.shell]
-    favorite-apps=[ 'org.gnome.Epiphany.desktop', 'org.gnome.Geary.desktop', 'org.gnome.Calendar.desktop', 'org.gnome.Music.desktop', 'org.gnome.Nautilus.desktop' ]
-  '';
-
-  nixos-background-light = pkgs.nixos-artwork.wallpapers.simple-blue;
-  nixos-background-dark = pkgs.nixos-artwork.wallpapers.simple-dark-gray;
-
-  # TODO: Having https://github.com/NixOS/nixpkgs/issues/54150 would supersede this
-  nixos-gsettings-desktop-schemas = pkgs.gnome.nixos-gsettings-overrides.override {
-    inherit (cfg) extraGSettingsOverrides extraGSettingsOverridePackages favoriteAppsOverride;
-    inherit flashbackEnabled nixos-background-dark nixos-background-light;
-  };
-
-  nixos-background-info = pkgs.writeTextFile rec {
-    name = "nixos-background-info";
-    text = ''
-      <?xml version="1.0"?>
-      <!DOCTYPE wallpapers SYSTEM "gnome-wp-list.dtd">
-      <wallpapers>
-        <wallpaper deleted="false">
-          <name>Blobs</name>
-          <filename>${nixos-background-light.gnomeFilePath}</filename>
-          <filename-dark>${nixos-background-dark.gnomeFilePath}</filename-dark>
-          <options>zoom</options>
-          <shade_type>solid</shade_type>
-          <pcolor>#3a4ba0</pcolor>
-          <scolor>#2f302f</scolor>
-        </wallpaper>
-      </wallpapers>
-    '';
-    destination = "/share/gnome-background-properties/nixos.xml";
-  };
-
-  flashbackEnabled = cfg.flashback.enableMetacity || lib.length cfg.flashback.customSessions > 0;
-  flashbackWms =
-    lib.optional cfg.flashback.enableMetacity {
-      wmName = "metacity";
-      wmLabel = "Metacity";
-      wmCommand = "${pkgs.metacity}/bin/metacity";
-      enableGnomePanel = true;
-    }
-    ++ cfg.flashback.customSessions;
-
-  notExcluded =
-    pkg: mkDefault (utils.disablePackageByName pkg config.environment.gnome.excludePackages);
-
-in
-
-{
-
-  meta = {
-    doc = ./gnome.md;
-    maintainers = lib.teams.gnome.members;
-  };
-
-  imports = [
-    (lib.mkRenamedOptionModule
-      [ "services" "gnome" "core-utilities" "enable" ]
-      [ "services" "gnome" "core-apps" "enable" ]
-    )
-  ];
-
-  options = {
-
-    services.gnome = {
-      core-os-services.enable = mkEnableOption "essential services for GNOME3";
-      core-shell.enable = mkEnableOption "GNOME Shell services";
-      core-apps.enable = mkEnableOption "GNOME core apps";
-      core-developer-tools.enable = mkEnableOption "GNOME core developer tools";
-      games.enable = mkEnableOption "GNOME games";
-    };
-
-    services.xserver.desktopManager.gnome = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable GNOME desktop manager.";
-      };
-
-      sessionPath = mkOption {
-        default = [ ];
-        type = types.listOf types.package;
-        example = literalExpression "[ pkgs.gpaste ]";
-        description = ''
-          Additional list of packages to be added to the session search path.
-          Useful for GNOME Shell extensions or GSettings-conditional autostart.
-
-          Note that this should be a last resort; patching the package is preferred (see GPaste).
-        '';
-      };
-
-      favoriteAppsOverride = mkOption {
-        internal = true; # this is messy
-        default = defaultFavoriteAppsOverride;
-        type = types.lines;
-        example = literalExpression ''
-          '''
-            [org.gnome.shell]
-            favorite-apps=[ 'firefox.desktop', 'org.gnome.Calendar.desktop' ]
-          '''
-        '';
-        description = "List of desktop files to put as favorite apps into pkgs.gnome-shell. These need to be installed somehow globally.";
-      };
-
-      extraGSettingsOverrides = mkOption {
-        default = "";
-        type = types.lines;
-        description = "Additional gsettings overrides.";
-      };
-
-      extraGSettingsOverridePackages = mkOption {
-        default = [ ];
-        type = types.listOf types.path;
-        description = "List of packages for which gsettings are overridden.";
-      };
-
-      debug = mkEnableOption "pkgs.gnome-session debug messages";
-
-      flashback = {
-        enableMetacity = mkEnableOption "the standard GNOME Flashback session with Metacity";
-
-        customSessions = mkOption {
-          type = types.listOf (
-            types.submodule {
-              options = {
-                wmName = mkOption {
-                  type = types.strMatching "[a-zA-Z0-9_-]+";
-                  description = "A unique identifier for the window manager.";
-                  example = "xmonad";
-                };
-
-                wmLabel = mkOption {
-                  type = types.str;
-                  description = "The name of the window manager to show in the session chooser.";
-                  example = "XMonad";
-                };
-
-                wmCommand = mkOption {
-                  type = types.str;
-                  description = "The executable of the window manager to use.";
-                  example = literalExpression ''"''${pkgs.haskellPackages.xmonad}/bin/xmonad"'';
-                };
-
-                enableGnomePanel = mkOption {
-                  type = types.bool;
-                  default = true;
-                  example = false;
-                  description = "Whether to enable the GNOME panel in this session.";
-                };
-              };
-            }
-          );
-          default = [ ];
-          description = "Other GNOME Flashback sessions to enable.";
-        };
-
-        panelModulePackages = mkOption {
-          default = [ pkgs.gnome-applets ];
-          defaultText = literalExpression "[ pkgs.gnome-applets ]";
-          type = types.listOf types.package;
-          description = ''
-            Packages containing modules that should be made available to `pkgs.gnome-panel` (usually for applets).
-
-            If you're packaging something to use here, please install the modules in `$out/lib/gnome-panel/modules`.
-          '';
-        };
-      };
-    };
-
-    environment.gnome.excludePackages = mkOption {
-      default = [ ];
-      example = literalExpression "[ pkgs.totem ]";
-      type = types.listOf types.package;
-      description = "Which packages gnome should exclude from the default environment";
-    };
-
-  };
-
-  config = lib.mkMerge [
-    (lib.mkIf (cfg.enable || flashbackEnabled) {
-      # Seed our configuration into nixos-generate-config
-      system.nixos-generate-config.desktopConfiguration = [
-        ''
-          # Enable the GNOME Desktop Environment.
-          services.xserver.displayManager.gdm.enable = true;
-          services.xserver.desktopManager.gnome.enable = true;
-        ''
-      ];
-
-      services.gnome.core-os-services.enable = true;
-      services.gnome.core-shell.enable = true;
-      services.gnome.core-apps.enable = mkDefault true;
-
-      services.displayManager.sessionPackages = [ pkgs.gnome-session.sessions ];
-
-      environment.extraInit = ''
-        ${lib.concatMapStrings (p: ''
-          if [ -d "${p}/share/gsettings-schemas/${p.name}" ]; then
-            export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${p}/share/gsettings-schemas/${p.name}
-          fi
-
-          if [ -d "${p}/lib/girepository-1.0" ]; then
-            export GI_TYPELIB_PATH=$GI_TYPELIB_PATH''${GI_TYPELIB_PATH:+:}${p}/lib/girepository-1.0
-            export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}${p}/lib
-          fi
-        '') cfg.sessionPath}
-      '';
-
-      environment.systemPackages = cfg.sessionPath;
-
-      environment.sessionVariables.GNOME_SESSION_DEBUG = lib.mkIf cfg.debug "1";
-
-      # Override GSettings schemas
-      environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-desktop-schemas}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
-    })
-
-    (lib.mkIf flashbackEnabled {
-      services.displayManager.sessionPackages =
-        let
-          wmNames = map (wm: wm.wmName) flashbackWms;
-          namesAreUnique = lib.unique wmNames == wmNames;
-        in
-        assert (lib.assertMsg namesAreUnique "Flashback WM names must be unique.");
-        map (
-          wm:
-          pkgs.gnome-flashback.mkSessionForWm {
-            inherit (wm) wmName wmLabel wmCommand;
-          }
-        ) flashbackWms;
-
-      security.pam.services.gnome-flashback = {
-        enableGnomeKeyring = true;
-      };
-
-      systemd.packages = [
-        pkgs.gnome-flashback
-      ] ++ map pkgs.gnome-flashback.mkSystemdTargetForWm flashbackWms;
-
-      environment.systemPackages =
-        [
-          pkgs.gnome-flashback
-          (pkgs.gnome-panel-with-modules.override {
-            panelModulePackages = cfg.flashback.panelModulePackages;
-          })
-        ]
-        # For /share/applications/${wmName}.desktop
-        ++ (map (
-          wm: pkgs.gnome-flashback.mkWmApplication { inherit (wm) wmName wmLabel wmCommand; }
-        ) flashbackWms)
-        # For /share/pkgs.gnome-session/sessions/gnome-flashback-${wmName}.session
-        ++ (map (
-          wm: pkgs.gnome-flashback.mkGnomeSession { inherit (wm) wmName wmLabel enableGnomePanel; }
-        ) flashbackWms);
-    })
-
-    (lib.mkIf serviceCfg.core-os-services.enable {
-      hardware.bluetooth.enable = mkDefault true;
-      programs.dconf.enable = true;
-      security.polkit.enable = true;
-      security.rtkit.enable = mkDefault true;
-      services.accounts-daemon.enable = true;
-      services.dleyna.enable = mkDefault true;
-      services.power-profiles-daemon.enable = mkDefault true;
-      services.gnome.at-spi2-core.enable = true;
-      services.gnome.evolution-data-server.enable = true;
-      services.gnome.gnome-keyring.enable = true;
-      services.gnome.gnome-online-accounts.enable = mkDefault true;
-      services.gnome.localsearch.enable = mkDefault true;
-      services.gnome.tinysparql.enable = mkDefault true;
-      services.hardware.bolt.enable = mkDefault true;
-      # TODO: Enable once #177946 is resolved
-      # services.packagekit.enable = mkDefault true;
-      services.udisks2.enable = true;
-      services.upower.enable = config.powerManagement.enable;
-      services.libinput.enable = mkDefault true; # for controlling touchpad settings via gnome control center
-
-      # Explicitly enabled since GNOME will be severely broken without these.
-      xdg.mime.enable = true;
-      xdg.icons.enable = true;
-
-      xdg.portal.enable = true;
-      xdg.portal.extraPortals = [
-        pkgs.xdg-desktop-portal-gnome
-        pkgs.xdg-desktop-portal-gtk
-      ];
-      xdg.portal.configPackages = mkDefault [ pkgs.gnome-session ];
-
-      networking.networkmanager.enable = mkDefault true;
-
-      services.xserver.updateDbusEnvironment = true;
-
-      # gnome has a custom alert theme but it still
-      # inherits from the freedesktop theme.
-      environment.systemPackages = with pkgs; [
-        sound-theme-freedesktop
-      ];
-
-      # Needed for themes and backgrounds
-      environment.pathsToLink = [
-        "/share" # TODO: https://github.com/NixOS/nixpkgs/issues/47173
-      ];
-    })
-
-    (lib.mkIf serviceCfg.core-shell.enable {
-      services.xserver.desktopManager.gnome.sessionPath = [
-        pkgs.gnome-shell
-      ];
-
-      services.colord.enable = mkDefault true;
-      services.gnome.glib-networking.enable = true;
-      services.gnome.gnome-browser-connector.enable = mkDefault true;
-      services.gnome.gnome-initial-setup.enable = mkDefault true;
-      services.gnome.gnome-remote-desktop.enable = mkDefault true;
-      services.gnome.gnome-settings-daemon.enable = true;
-      services.gnome.gnome-user-share.enable = mkDefault true;
-      services.gnome.rygel.enable = mkDefault true;
-      services.gvfs.enable = true;
-      services.system-config-printer.enable = (lib.mkIf config.services.printing.enable (mkDefault true));
-
-      systemd.packages = [
-        pkgs.gnome-session
-        pkgs.gnome-shell
-      ];
-
-      services.udev.packages = [
-        # Force enable KMS modifiers for devices that require them.
-        # https://gitlab.gnome.org/GNOME/pkgs.mutter/-/merge_requests/1443
-        pkgs.mutter
-      ];
-
-      services.avahi.enable = mkDefault true;
-
-      services.geoclue2.enable = mkDefault true;
-      services.geoclue2.enableDemoAgent = false; # GNOME has its own geoclue agent
-
-      services.geoclue2.appConfig.gnome-datetime-panel = {
-        isAllowed = true;
-        isSystem = true;
-      };
-      services.geoclue2.appConfig.gnome-color-panel = {
-        isAllowed = true;
-        isSystem = true;
-      };
-      services.geoclue2.appConfig."org.gnome.Shell" = {
-        isAllowed = true;
-        isSystem = true;
-      };
-
-      services.orca.enable = notExcluded pkgs.orca;
-
-      fonts.packages = utils.removePackagesByName [
-        pkgs.adwaita-fonts
-      ] config.environment.gnome.excludePackages;
-
-      # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/blob/gnome-48/elements/core/meta-gnome-core-shell.bst
-      environment.systemPackages =
-        let
-          mandatoryPackages = [
-            pkgs.gnome-shell
-          ];
-          optionalPackages = [
-            pkgs.adwaita-icon-theme
-            nixos-background-info
-            pkgs.gnome-backgrounds
-            pkgs.gnome-bluetooth
-            pkgs.gnome-color-manager
-            pkgs.gnome-control-center
-            pkgs.gnome-tour # GNOME Shell detects the .desktop file on first log-in.
-            pkgs.gnome-user-docs
-            pkgs.glib # for gsettings program
-            pkgs.gnome-menus
-            pkgs.gtk3.out # for gtk-launch program
-            pkgs.xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
-            pkgs.xdg-user-dirs-gtk # Used to create the default bookmarks
-          ];
-        in
-        mandatoryPackages
-        ++ utils.removePackagesByName optionalPackages config.environment.gnome.excludePackages;
-    })
-
-    # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/gnome-48/elements/core/meta-gnome-core-apps.bst
-    (lib.mkIf serviceCfg.core-apps.enable {
-      environment.systemPackages = utils.removePackagesByName (
-        [
-          pkgs.baobab
-          pkgs.decibels
-          pkgs.epiphany
-          pkgs.gnome-text-editor
-          pkgs.gnome-calculator
-          pkgs.gnome-calendar
-          pkgs.gnome-characters
-          pkgs.gnome-clocks
-          pkgs.gnome-console
-          pkgs.gnome-contacts
-          pkgs.gnome-font-viewer
-          pkgs.gnome-logs
-          pkgs.gnome-maps
-          pkgs.gnome-music
-          pkgs.gnome-system-monitor
-          pkgs.gnome-weather
-          pkgs.loupe
-          pkgs.nautilus
-          pkgs.gnome-connections
-          pkgs.simple-scan
-          pkgs.snapshot
-          pkgs.totem
-          pkgs.yelp
-        ]
-        ++ lib.optionals config.services.flatpak.enable [
-          # Since PackageKit Nix support is not there yet,
-          # only install gnome-software if flatpak is enabled.
-          pkgs.gnome-software
-        ]
-      ) config.environment.gnome.excludePackages;
-
-      # Enable default program modules
-      # Since some of these have a corresponding package, we only
-      # enable that program module if the package hasn't been excluded
-      # through `environment.gnome.excludePackages`
-      programs.evince.enable = notExcluded pkgs.evince;
-      programs.file-roller.enable = notExcluded pkgs.file-roller;
-      programs.geary.enable = notExcluded pkgs.geary;
-      programs.gnome-disks.enable = notExcluded pkgs.gnome-disk-utility;
-      programs.seahorse.enable = notExcluded pkgs.seahorse;
-      services.gnome.sushi.enable = notExcluded pkgs.sushi;
-
-      # VTE shell integration for gnome-console
-      programs.bash.vteIntegration = mkDefault true;
-      programs.zsh.vteIntegration = mkDefault true;
-
-      # Let nautilus find extensions
-      # TODO: Create nautilus-with-extensions package
-      environment.sessionVariables.NAUTILUS_4_EXTENSION_DIR = "${config.system.path}/lib/nautilus/extensions-4";
-
-      # Override default mimeapps for nautilus
-      environment.sessionVariables.XDG_DATA_DIRS = [ "${mimeAppsList}/share" ];
-
-      environment.pathsToLink = [
-        "/share/nautilus-python/extensions"
-      ];
-    })
-
-    (lib.mkIf serviceCfg.games.enable {
-      environment.systemPackages = utils.removePackagesByName [
-        pkgs.aisleriot
-        pkgs.atomix
-        pkgs.five-or-more
-        pkgs.four-in-a-row
-        pkgs.gnome-2048
-        pkgs.gnome-chess
-        pkgs.gnome-klotski
-        pkgs.gnome-mahjongg
-        pkgs.gnome-mines
-        pkgs.gnome-nibbles
-        pkgs.gnome-robots
-        pkgs.gnome-sudoku
-        pkgs.gnome-taquin
-        pkgs.gnome-tetravex
-        pkgs.hitori
-        pkgs.iagno
-        pkgs.lightsoff
-        pkgs.quadrapassel
-        pkgs.swell-foop
-        pkgs.tali
-      ] config.environment.gnome.excludePackages;
-    })
-
-    # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/gnome-48/elements/core/meta-gnome-core-developer-tools.bst
-    (lib.mkIf serviceCfg.core-developer-tools.enable {
-      environment.systemPackages = utils.removePackagesByName [
-        pkgs.dconf-editor
-        pkgs.devhelp
-        pkgs.d-spy
-        pkgs.gnome-builder
-        # boxes would make sense in this option, however
-        # it doesn't function well enough to be included
-        # in default configurations.
-        # https://github.com/NixOS/nixpkgs/issues/60908
-        # pkgs.gnome-boxes
-        pkgs.sysprof
-      ] config.environment.gnome.excludePackages;
-
-      services.sysprof.enable = notExcluded pkgs.sysprof;
-    })
-  ];
-
-}
diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
deleted file mode 100644
index 5973191d6c7c..000000000000
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ /dev/null
@@ -1,390 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-
-  cfg = config.services.xserver.displayManager;
-  gdm = pkgs.gdm;
-  pamLogin = config.security.pam.services.login;
-  settingsFormat = pkgs.formats.ini { };
-  configFile = settingsFormat.generate "custom.conf" cfg.gdm.settings;
-
-  xSessionWrapper =
-    if (cfg.setupCommands == "") then
-      null
-    else
-      pkgs.writeScript "gdm-x-session-wrapper" ''
-        #!${pkgs.bash}/bin/bash
-        ${cfg.setupCommands}
-        exec "$@"
-      '';
-
-  # Solves problems like:
-  # https://wiki.archlinux.org/index.php/Talk:Bluetooth_headset#GDMs_pulseaudio_instance_captures_bluetooth_headset
-  # Instead of blacklisting plugins, we use Fedora's PulseAudio configuration for GDM:
-  # https://src.fedoraproject.org/rpms/gdm/blob/master/f/default.pa-for-gdm
-  pulseConfig = pkgs.writeText "default.pa" ''
-    load-module module-device-restore
-    load-module module-card-restore
-    load-module module-udev-detect
-    load-module module-native-protocol-unix
-    load-module module-default-device-restore
-    load-module module-always-sink
-    load-module module-intended-roles
-    load-module module-suspend-on-idle
-    load-module module-position-event-sounds
-  '';
-
-  defaultSessionName = config.services.displayManager.defaultSession;
-
-  setSessionScript = pkgs.callPackage ./account-service-util.nix { };
-in
-
-{
-  imports = [
-    (lib.mkRenamedOptionModule
-      [ "services" "xserver" "displayManager" "gdm" "autoLogin" "enable" ]
-      [
-        "services"
-        "displayManager"
-        "autoLogin"
-        "enable"
-      ]
-    )
-    (lib.mkRenamedOptionModule
-      [ "services" "xserver" "displayManager" "gdm" "autoLogin" "user" ]
-      [
-        "services"
-        "displayManager"
-        "autoLogin"
-        "user"
-      ]
-    )
-
-    (lib.mkRemovedOptionModule [
-      "services"
-      "xserver"
-      "displayManager"
-      "gdm"
-      "nvidiaWayland"
-    ] "We defer to GDM whether Wayland should be enabled.")
-  ];
-
-  meta = {
-    maintainers = lib.teams.gnome.members;
-  };
-
-  ###### interface
-
-  options = {
-
-    services.xserver.displayManager.gdm = {
-
-      enable = lib.mkEnableOption "GDM, the GNOME Display Manager";
-
-      debug = lib.mkEnableOption "debugging messages in GDM";
-
-      # Auto login options specific to GDM
-      autoLogin.delay = lib.mkOption {
-        type = lib.types.int;
-        default = 0;
-        description = ''
-          Seconds of inactivity after which the autologin will be performed.
-        '';
-      };
-
-      wayland = lib.mkOption {
-        type = lib.types.bool;
-        default = true;
-        description = ''
-          Allow GDM to run on Wayland instead of Xserver.
-        '';
-      };
-
-      autoSuspend = lib.mkOption {
-        default = true;
-        description = ''
-          On the GNOME Display Manager login screen, suspend the machine after inactivity.
-          (Does not affect automatic suspend while logged in, or at lock screen.)
-        '';
-        type = lib.types.bool;
-      };
-
-      banner = lib.mkOption {
-        type = lib.types.nullOr lib.types.lines;
-        default = null;
-        example = ''
-          foo
-          bar
-          baz
-        '';
-        description = ''
-          Optional message to display on the login screen.
-        '';
-      };
-
-      settings = lib.mkOption {
-        type = settingsFormat.type;
-        default = { };
-        example = {
-          debug.enable = true;
-        };
-        description = ''
-          Options passed to the gdm daemon.
-          See [here](https://help.gnome.org/admin/gdm/stable/configuration.html.en#daemonconfig) for supported options.
-        '';
-      };
-
-    };
-
-  };
-
-  ###### implementation
-
-  config = lib.mkIf cfg.gdm.enable {
-
-    services.xserver.displayManager.lightdm.enable = false;
-
-    users.users.gdm = {
-      name = "gdm";
-      uid = config.ids.uids.gdm;
-      group = "gdm";
-      home = "/run/gdm";
-      description = "GDM user";
-    };
-
-    users.groups.gdm.gid = config.ids.gids.gdm;
-
-    # GDM needs different xserverArgs, presumable because using wayland by default.
-    services.xserver.tty = null;
-    services.xserver.display = null;
-    services.xserver.verbose = null;
-
-    services.displayManager = {
-      # Enable desktop session data
-      enable = true;
-
-      environment =
-        {
-          GDM_X_SERVER_EXTRA_ARGS = toString (lib.filter (arg: arg != "-terminate") cfg.xserverArgs);
-          XDG_DATA_DIRS = lib.makeSearchPath "share" [
-            gdm # for gnome-login.session
-            config.services.displayManager.sessionData.desktops
-            pkgs.gnome-control-center # for accessibility icon
-            pkgs.adwaita-icon-theme
-            pkgs.hicolor-icon-theme # empty icon theme as a base
-          ];
-        }
-        // lib.optionalAttrs (xSessionWrapper != null) {
-          # Make GDM use this wrapper before running the session, which runs the
-          # configured setupCommands. This relies on a patched GDM which supports
-          # this environment variable.
-          GDM_X_SESSION_WRAPPER = "${xSessionWrapper}";
-        };
-      execCmd = "exec ${gdm}/bin/gdm";
-      preStart = lib.optionalString (defaultSessionName != null) ''
-        # Set default session in session chooser to a specified values – basically ignore session history.
-        ${setSessionScript}/bin/set-session ${config.services.displayManager.sessionData.autologinSession}
-      '';
-    };
-
-    systemd.tmpfiles.rules =
-      [
-        "d /run/gdm/.config 0711 gdm gdm"
-      ]
-      ++ lib.optionals config.services.pulseaudio.enable [
-        "d /run/gdm/.config/pulse 0711 gdm gdm"
-        "L+ /run/gdm/.config/pulse/${pulseConfig.name} - - - - ${pulseConfig}"
-      ]
-      ++ lib.optionals config.services.gnome.gnome-initial-setup.enable [
-        # Create stamp file for gnome-initial-setup to prevent it starting in GDM.
-        "f /run/gdm/.config/gnome-initial-setup-done 0711 gdm gdm - yes"
-      ];
-
-    # Otherwise GDM will not be able to start correctly and display Wayland sessions
-    systemd.packages = [
-      gdm
-      pkgs.gnome-session
-      pkgs.gnome-shell
-    ];
-    environment.systemPackages = [
-      pkgs.adwaita-icon-theme
-      pkgs.gdm # For polkit rules
-    ];
-
-    # We dont use the upstream gdm service
-    # it has to be disabled since the gdm package has it
-    # https://github.com/NixOS/nixpkgs/issues/108672
-    systemd.services.gdm.enable = false;
-
-    systemd.services.display-manager.wants = [
-      # Because sd_login_monitor_new requires /run/systemd/machines
-      "systemd-machined.service"
-      # setSessionScript wants AccountsService
-      "accounts-daemon.service"
-    ];
-
-    systemd.services.display-manager.after = [
-      "rc-local.service"
-      "systemd-machined.service"
-      "systemd-user-sessions.service"
-      "getty@tty${gdm.initialVT}.service"
-      "plymouth-quit.service"
-      "plymouth-start.service"
-    ];
-    systemd.services.display-manager.conflicts = [
-      "getty@tty${gdm.initialVT}.service"
-      "plymouth-quit.service"
-    ];
-    systemd.services.display-manager.onFailure = [
-      "plymouth-quit.service"
-    ];
-
-    # Prevent nixos-rebuild switch from bringing down the graphical
-    # session. (If multi-user.target wants plymouth-quit.service which
-    # conflicts display-manager.service, then when nixos-rebuild
-    # switch starts multi-user.target, display-manager.service is
-    # stopped so plymouth-quit.service can be started.)
-    systemd.services.plymouth-quit = lib.mkIf config.boot.plymouth.enable {
-      wantedBy = lib.mkForce [ ];
-    };
-
-    systemd.services.display-manager.serviceConfig = {
-      # Restart = "always"; - already defined in xserver.nix
-      KillMode = "mixed";
-      IgnoreSIGPIPE = "no";
-      BusName = "org.gnome.DisplayManager";
-      StandardError = "inherit";
-      ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
-      KeyringMode = "shared";
-      EnvironmentFile = "-/etc/locale.conf";
-    };
-
-    systemd.services.display-manager.path = [ pkgs.gnome-session ];
-
-    # Allow choosing an user account
-    services.accounts-daemon.enable = true;
-
-    services.dbus.packages = [ gdm ];
-
-    systemd.user.services.dbus.wantedBy = [ "default.target" ];
-
-    programs.dconf.profiles.gdm.databases =
-      lib.optionals (!cfg.gdm.autoSuspend) [
-        {
-          settings."org/gnome/settings-daemon/plugins/power" = {
-            sleep-inactive-ac-type = "nothing";
-            sleep-inactive-battery-type = "nothing";
-            sleep-inactive-ac-timeout = lib.gvariant.mkInt32 0;
-            sleep-inactive-battery-timeout = lib.gvariant.mkInt32 0;
-          };
-        }
-      ]
-      ++ lib.optionals (cfg.gdm.banner != null) [
-        {
-          settings."org/gnome/login-screen" = {
-            banner-message-enable = true;
-            banner-message-text = cfg.gdm.banner;
-          };
-        }
-      ]
-      ++ [ "${gdm}/share/gdm/greeter-dconf-defaults" ];
-
-    # Use AutomaticLogin if delay is zero, because it's immediate.
-    # Otherwise with TimedLogin with zero seconds the prompt is still
-    # presented and there's a little delay.
-    services.xserver.displayManager.gdm.settings = {
-      daemon = lib.mkMerge [
-        { WaylandEnable = cfg.gdm.wayland; }
-        # nested if else didn't work
-        (lib.mkIf (config.services.displayManager.autoLogin.enable && cfg.gdm.autoLogin.delay != 0) {
-          TimedLoginEnable = true;
-          TimedLogin = config.services.displayManager.autoLogin.user;
-          TimedLoginDelay = cfg.gdm.autoLogin.delay;
-        })
-        (lib.mkIf (config.services.displayManager.autoLogin.enable && cfg.gdm.autoLogin.delay == 0) {
-          AutomaticLoginEnable = true;
-          AutomaticLogin = config.services.displayManager.autoLogin.user;
-        })
-      ];
-      debug = lib.mkIf cfg.gdm.debug {
-        Enable = true;
-      };
-    };
-
-    environment.etc."gdm/custom.conf".source = configFile;
-
-    environment.etc."gdm/Xsession".source = config.services.displayManager.sessionData.wrapper;
-
-    # GDM LFS PAM modules, adapted somehow to NixOS
-    security.pam.services = {
-      gdm-launch-environment.text = ''
-        auth     required       pam_succeed_if.so audit quiet_success user = gdm
-        auth     optional       pam_permit.so
-
-        account  required       pam_succeed_if.so audit quiet_success user = gdm
-        account  sufficient     pam_unix.so
-
-        password required       pam_deny.so
-
-        session  required       pam_succeed_if.so audit quiet_success user = gdm
-        session  required       pam_env.so conffile=/etc/pam/environment readenv=0
-        session  optional       ${config.systemd.package}/lib/security/pam_systemd.so
-        session  optional       pam_keyinit.so force revoke
-        session  optional       pam_permit.so
-      '';
-
-      gdm-password.text = ''
-        auth      substack      login
-        account   include       login
-        password  substack      login
-        session   include       login
-      '';
-
-      gdm-autologin.text = ''
-        auth      requisite     pam_nologin.so
-        auth      required      pam_succeed_if.so uid >= 1000 quiet
-        ${lib.optionalString (pamLogin.enable && pamLogin.enableGnomeKeyring) ''
-          auth       [success=ok default=1]      ${gdm}/lib/security/pam_gdm.so
-          auth       optional                    ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so
-        ''}
-        auth      required      pam_permit.so
-
-        account   sufficient    pam_unix.so
-
-        password  requisite     pam_unix.so nullok yescrypt
-
-        session   optional      pam_keyinit.so revoke
-        session   include       login
-      '';
-
-      # This would block password prompt when included by gdm-password.
-      # GDM will instead run gdm-fingerprint in parallel.
-      login.fprintAuth = lib.mkIf config.services.fprintd.enable false;
-
-      gdm-fingerprint.text = lib.mkIf config.services.fprintd.enable ''
-        auth       required                    pam_shells.so
-        auth       requisite                   pam_nologin.so
-        auth       requisite                   pam_faillock.so      preauth
-        auth       required                    ${pkgs.fprintd}/lib/security/pam_fprintd.so
-        auth       required                    pam_env.so
-        ${lib.optionalString (pamLogin.enable && pamLogin.enableGnomeKeyring) ''
-          auth       [success=ok default=1]      ${gdm}/lib/security/pam_gdm.so
-          auth       optional                    ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so
-        ''}
-
-        account    include                     login
-
-        password   required                    pam_deny.so
-
-        session    include                     login
-      '';
-    };
-
-  };
-
-}
diff --git a/nixos/modules/services/x11/terminal-server.nix b/nixos/modules/services/x11/terminal-server.nix
index 165cbea6574a..c8fa744d8869 100644
--- a/nixos/modules/services/x11/terminal-server.nix
+++ b/nixos/modules/services/x11/terminal-server.nix
@@ -17,7 +17,7 @@ with lib;
     services.xserver.videoDrivers = [ ];
 
     # Enable GDM.  Any display manager will do as long as it supports XDMCP.
-    services.xserver.displayManager.gdm.enable = true;
+    services.displayManager.gdm.enable = true;
 
     systemd.sockets.terminal-server = {
       description = "Terminal Server Socket";
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 7c0de46a8cd2..206e25355d34 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -761,7 +761,7 @@ in
         dmConf = cfg.displayManager;
         default =
           !(
-            dmConf.gdm.enable
+            config.services.displayManager.gdm.enable
             || config.services.displayManager.sddm.enable
             || dmConf.xpra.enable
             || dmConf.sx.enable
diff --git a/nixos/release.nix b/nixos/release.nix
index b7b550fb4721..3bcacf1e471c 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -610,8 +610,8 @@ rec {
       { ... }:
       {
         services.xserver.enable = true;
-        services.xserver.displayManager.gdm.enable = true;
-        services.xserver.desktopManager.gnome.enable = true;
+        services.displayManager.gdm.enable = true;
+        services.desktopManager.gnome.enable = true;
       }
     );
 
diff --git a/nixos/tests/gnome-extensions.nix b/nixos/tests/gnome-extensions.nix
index fa20d5e7e840..7836b92b8d7f 100644
--- a/nixos/tests/gnome-extensions.nix
+++ b/nixos/tests/gnome-extensions.nix
@@ -34,8 +34,8 @@
       };
 
       # Configure Gnome
-      services.xserver.desktopManager.gnome.enable = true;
-      services.xserver.desktopManager.gnome.debug = true;
+      services.desktopManager.gnome.enable = true;
+      services.desktopManager.gnome.debug = true;
 
       systemd.user.services = {
         "org.gnome.Shell@wayland" = {
diff --git a/nixos/tests/gnome-flashback.nix b/nixos/tests/gnome-flashback.nix
index ceb420adaa54..6df6e621995e 100644
--- a/nixos/tests/gnome-flashback.nix
+++ b/nixos/tests/gnome-flashback.nix
@@ -14,9 +14,9 @@
 
       services.xserver.enable = true;
 
-      services.xserver.displayManager = {
-        gdm.enable = true;
-        gdm.debug = true;
+      services.displayManager.gdm = {
+        enable = true;
+        debug = true;
       };
 
       services.displayManager.autoLogin = {
@@ -24,9 +24,9 @@
         user = user.name;
       };
 
-      services.xserver.desktopManager.gnome.enable = true;
-      services.xserver.desktopManager.gnome.debug = true;
-      services.xserver.desktopManager.gnome.flashback.enableMetacity = true;
+      services.desktopManager.gnome.enable = true;
+      services.desktopManager.gnome.debug = true;
+      services.desktopManager.gnome.flashback.enableMetacity = true;
       services.displayManager.defaultSession = "gnome-flashback-metacity";
     };
 
diff --git a/nixos/tests/gnome-xorg.nix b/nixos/tests/gnome-xorg.nix
index 318d206d07ac..82d3bf3e08ce 100644
--- a/nixos/tests/gnome-xorg.nix
+++ b/nixos/tests/gnome-xorg.nix
@@ -16,9 +16,9 @@
 
       services.xserver.enable = true;
 
-      services.xserver.displayManager = {
-        gdm.enable = true;
-        gdm.debug = true;
+      services.displayManager.gdm = {
+        enable = true;
+        debug = true;
       };
 
       services.displayManager.autoLogin = {
@@ -26,8 +26,8 @@
         user = user.name;
       };
 
-      services.xserver.desktopManager.gnome.enable = true;
-      services.xserver.desktopManager.gnome.debug = true;
+      services.desktopManager.gnome.enable = true;
+      services.desktopManager.gnome.debug = true;
       services.displayManager.defaultSession = "gnome-xorg";
 
       systemd.user.services = {
diff --git a/nixos/tests/gnome.nix b/nixos/tests/gnome.nix
index 17fdcf550ca3..4d1b4c71ecd2 100644
--- a/nixos/tests/gnome.nix
+++ b/nixos/tests/gnome.nix
@@ -11,9 +11,9 @@
 
       services.xserver.enable = true;
 
-      services.xserver.displayManager = {
-        gdm.enable = true;
-        gdm.debug = true;
+      services.displayManager.gdm = {
+        enable = true;
+        debug = true;
       };
 
       services.displayManager.autoLogin = {
@@ -21,8 +21,8 @@
         user = "alice";
       };
 
-      services.xserver.desktopManager.gnome.enable = true;
-      services.xserver.desktopManager.gnome.debug = true;
+      services.desktopManager.gnome.enable = true;
+      services.desktopManager.gnome.debug = true;
 
       systemd.user.services = {
         "org.gnome.Shell@wayland" = {
diff --git a/nixos/tests/nixos-generate-config.nix b/nixos/tests/nixos-generate-config.nix
index 6579b3646e21..c887403bbda3 100644
--- a/nixos/tests/nixos-generate-config.nix
+++ b/nixos/tests/nixos-generate-config.nix
@@ -15,8 +15,8 @@
     system.nixos-generate-config.desktopConfiguration = [
       ''
         # DESKTOP
-        services.xserver.displayManager.gdm.enable = true;
-        services.xserver.desktopManager.gnome.enable = true;
+        services.displayManager.gdm.enable = true;
+        services.desktopManager.gnome.enable = true;
       ''
     ];
   };
@@ -40,7 +40,7 @@
 
     # Test if the Perl variable $desktopConfiguration is spliced correctly
     machine.succeed(
-        "grep 'services\\.xserver\\.desktopManager\\.gnome\\.enable = true;' /etc/nixos/configuration.nix"
+        "grep 'services\\.desktopManager\\.gnome\\.enable = true;' /etc/nixos/configuration.nix"
     )
 
     machine.succeed("rm -rf /etc/nixos")
diff --git a/pkgs/by-name/gd/gdm/package.nix b/pkgs/by-name/gd/gdm/package.nix
index 99967c83fd4d..e8ec15980c3e 100644
--- a/pkgs/by-name/gd/gdm/package.nix
+++ b/pkgs/by-name/gd/gdm/package.nix
@@ -115,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
     })
 
     # The following patches implement certain environment variables in GDM which are set by
-    # the gdm configuration module (nixos/modules/services/x11/display-managers/gdm.nix).
+    # the gdm configuration module (gdm.nix).
 
     ./gdm-x-session_extra_args.patch
 
diff --git a/pkgs/by-name/ne/nemo-seahorse/package.nix b/pkgs/by-name/ne/nemo-seahorse/package.nix
index 8c8bd4396d72..6c829fadc151 100644
--- a/pkgs/by-name/ne/nemo-seahorse/package.nix
+++ b/pkgs/by-name/ne/nemo-seahorse/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
           libcryptui
         ];
 
-        services.xserver.desktopManager.gnome.extraGSettingsOverridePackages = with pkgs; [
+        services.desktopManager.gnome.extraGSettingsOverridePackages = with pkgs; [
           nemo
           gcr
           libcryptui
