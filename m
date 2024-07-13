From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/37] budgie-desktop{,with-plugins}: move from budgie scope to top-level
Date: Sat, 13 Jul 2024 01:08:29 +0000
Message-ID: <326687.patch.417179abbdfe@nixpkgs.nixlore.dev>
In-Reply-To: <326687@nixpkgs.nixlore.dev>
References: <326687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326687/commits/417179abbdfec986f31b712d64988818bc91176e
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/budgie.nix  |   6 +-
 nixos/tests/budgie.nix                        |   2 +-
 .../bu/budgie-control-center/package.nix      |   6 +-
 .../budgie-desktop-with-plugins/package.nix   |  52 +++++
 pkgs/by-name/bu/budgie-desktop/package.nix    | 111 ++++++++++
 pkgs/by-name/bu/budgie-desktop/plugins.patch  | 198 ++++++++++++++++++
 .../budgie/budgie-desktop/default.nix         | 112 ----------
 .../budgie/budgie-desktop/plugins.patch       | 198 ------------------
 .../budgie/budgie-desktop/wrapper.nix         |  52 -----
 pkgs/desktops/budgie/default.nix              |   2 -
 .../budgie-analogue-clock-applet/default.nix  |   4 +-
 .../budgie-user-indicator-redux/default.nix   |   4 +-
 12 files changed, 372 insertions(+), 375 deletions(-)
 create mode 100644 pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
 create mode 100644 pkgs/by-name/bu/budgie-desktop/package.nix
 create mode 100644 pkgs/by-name/bu/budgie-desktop/plugins.patch
 delete mode 100644 pkgs/desktops/budgie/budgie-desktop/default.nix
 delete mode 100644 pkgs/desktops/budgie/budgie-desktop/plugins.patch
 delete mode 100644 pkgs/desktops/budgie/budgie-desktop/wrapper.nix

diff --git a/nixos/modules/services/x11/desktop-managers/budgie.nix b/nixos/modules/services/x11/desktop-managers/budgie.nix
index c4fcf1612846..777ae096fc81 100644
--- a/nixos/modules/services/x11/desktop-managers/budgie.nix
+++ b/nixos/modules/services/x11/desktop-managers/budgie.nix
@@ -94,7 +94,7 @@ in {
 
   config = mkIf cfg.enable {
     services.displayManager.sessionPackages = with pkgs; [
-      budgie.budgie-desktop
+      budgie-desktop
     ];
 
     services.xserver.displayManager.lightdm.greeters.slick = {
@@ -123,7 +123,7 @@ in {
         # Budgie Desktop.
         budgie-backgrounds
         budgie-control-center'
-        (budgie.budgie-desktop-with-plugins.override { plugins = cfg.extraPlugins; })
+        (budgie-desktop-with-plugins.override { plugins = cfg.extraPlugins; })
         budgie.budgie-desktop-view
         budgie.budgie-screensaver
         budgie.budgie-session
@@ -210,7 +210,7 @@ in {
     xdg.portal.extraPortals = with pkgs; [
       xdg-desktop-portal-gtk # provides a XDG Portals implementation.
     ];
-    xdg.portal.configPackages = mkDefault [ pkgs.budgie.budgie-desktop ];
+    xdg.portal.configPackages = mkDefault [ pkgs.budgie-desktop ];
 
     services.geoclue2.enable = mkDefault true; # for BCC's Privacy > Location Services panel.
     services.upower.enable = config.powerManagement.enable; # for Budgie's Status Indicator and BCC's Power panel.
diff --git a/nixos/tests/budgie.nix b/nixos/tests/budgie.nix
index 203e718c8c6d..f9d873af95e3 100644
--- a/nixos/tests/budgie.nix
+++ b/nixos/tests/budgie.nix
@@ -63,7 +63,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       with subtest("Check if various environment variables are set"):
           cmd = "xargs --null --max-args=1 echo < /proc/$(pgrep -xf /run/current-system/sw/bin/budgie-wm)/environ"
           machine.succeed(f"{cmd} | grep 'XDG_CURRENT_DESKTOP' | grep 'Budgie:GNOME'")
-          machine.succeed(f"{cmd} | grep 'BUDGIE_PLUGIN_DATADIR' | grep '${pkgs.budgie.budgie-desktop-with-plugins.pname}'")
+          machine.succeed(f"{cmd} | grep 'BUDGIE_PLUGIN_DATADIR' | grep '${pkgs.budgie-desktop-with-plugins.pname}'")
 
       with subtest("Open run dialog"):
           machine.send_key("alt-f2")
diff --git a/pkgs/by-name/bu/budgie-control-center/package.nix b/pkgs/by-name/bu/budgie-control-center/package.nix
index 10d29b162731..65feaa196b9b 100644
--- a/pkgs/by-name/bu/budgie-control-center/package.nix
+++ b/pkgs/by-name/bu/budgie-control-center/package.nix
@@ -5,7 +5,7 @@
   substituteAll,
   accountsservice,
   adwaita-icon-theme,
-  budgie,
+  budgie-desktop,
   cheese,
   clutter,
   clutter-gtk,
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     (substituteAll {
       src = ./paths.patch;
-      budgie_desktop = budgie.budgie-desktop;
+      budgie_desktop = budgie-desktop;
       gcm = gnome.gnome-color-manager;
       inherit
         cups
@@ -167,7 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
   preFixup = ''
     gappsWrapperArgs+=(
       # Sound theme
-      --prefix XDG_DATA_DIRS : "${budgie.budgie-desktop}/share"
+      --prefix XDG_DATA_DIRS : "${budgie-desktop}/share"
       # Thumbnailers (for setting user profile pictures)
       --prefix XDG_DATA_DIRS : "${gdk-pixbuf}/share"
       --prefix XDG_DATA_DIRS : "${librsvg}/share"
diff --git a/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix b/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
new file mode 100644
index 000000000000..409884134434
--- /dev/null
+++ b/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  glib,
+  xorg,
+  wrapGAppsHook3,
+  budgie-desktop,
+  plugins ? [ ],
+}:
+
+stdenv.mkDerivation {
+  pname = "${budgie-desktop.pname}-with-plugins";
+  inherit (budgie-desktop) version;
+
+  src = null;
+
+  paths = [ budgie-desktop ] ++ plugins;
+
+  passAsFile = [ "paths" ];
+
+  nativeBuildInputs = [
+    glib
+    wrapGAppsHook3
+  ];
+
+  buildInputs = lib.forEach plugins (plugin: plugin.buildInputs) ++ plugins;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  preferLocalBuild = true;
+  allowSubstitutes = false;
+
+  installPhase = ''
+    mkdir -p $out
+    for i in $(cat $pathsPath); do
+      ${xorg.lndir}/bin/lndir -silent $i $out
+    done
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --set BUDGIE_PLUGIN_LIBDIR "$out/lib/budgie-desktop/plugins"
+      --set BUDGIE_PLUGIN_DATADIR "$out/share/budgie-desktop/plugins"
+      --set RAVEN_PLUGIN_LIBDIR "$out/lib/budgie-desktop/raven-plugins"
+      --set RAVEN_PLUGIN_DATADIR "$out/share/budgie-desktop/raven-plugins"
+    )
+  '';
+
+  inherit (budgie-desktop) meta;
+}
diff --git a/pkgs/by-name/bu/budgie-desktop/package.nix b/pkgs/by-name/bu/budgie-desktop/package.nix
new file mode 100644
index 000000000000..34253793db2c
--- /dev/null
+++ b/pkgs/by-name/bu/budgie-desktop/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  accountsservice,
+  alsa-lib,
+  budgie,
+  docbook-xsl-nons,
+  glib,
+  gnome,
+  gnome-desktop,
+  graphene,
+  gst_all_1,
+  gtk-doc,
+  gtk3,
+  ibus,
+  intltool,
+  libcanberra-gtk3,
+  libgee,
+  libGL,
+  libnotify,
+  libpeas,
+  libpulseaudio,
+  libuuid,
+  libwnck,
+  mesa,
+  meson,
+  ninja,
+  pkg-config,
+  polkit,
+  sassc,
+  upower,
+  vala,
+  xfce,
+  wrapGAppsHook3,
+  zenity,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "budgie-desktop";
+  version = "10.9.2";
+
+  src = fetchFromGitHub {
+    owner = "BuddiesOfBudgie";
+    repo = "budgie-desktop";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-lDsQlUAa79gnM8wC5pwyquvFyEiayH4W4gD/uyC5Koo=";
+  };
+
+  patches = [ ./plugins.patch ];
+
+  nativeBuildInputs = [
+    docbook-xsl-nons
+    gtk-doc
+    intltool
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    accountsservice
+    alsa-lib
+    budgie.budgie-screensaver
+    glib
+    gnome-desktop
+    gnome.gnome-settings-daemon
+    gnome.mutter
+    zenity
+    graphene
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gtk3
+    ibus
+    libcanberra-gtk3
+    libgee
+    libGL
+    libnotify
+    libpulseaudio
+    libuuid
+    libwnck
+    budgie.magpie
+    mesa
+    polkit
+    sassc
+    upower
+    xfce.libxfce4windowing
+  ];
+
+  propagatedBuildInputs = [
+    # budgie-1.0.pc, budgie-raven-plugin-1.0.pc
+    libpeas
+  ];
+
+  passthru.providedSessions = [ "budgie-desktop" ];
+
+  meta = {
+    description = "Feature-rich, modern desktop designed to keep out the way of the user";
+    homepage = "https://github.com/BuddiesOfBudgie/budgie-desktop";
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl21Plus
+      cc-by-sa-30
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = lib.teams.budgie.members;
+  };
+})
diff --git a/pkgs/by-name/bu/budgie-desktop/plugins.patch b/pkgs/by-name/bu/budgie-desktop/plugins.patch
new file mode 100644
index 000000000000..9fa40adaa5dc
--- /dev/null
+++ b/pkgs/by-name/bu/budgie-desktop/plugins.patch
@@ -0,0 +1,198 @@
+diff --git a/meson.build b/meson.build
+index 6c6e473e..9b8fb73a 100644
+--- a/meson.build
++++ b/meson.build
+@@ -88,11 +88,6 @@ datadir = join_paths(prefix, get_option('datadir'))
+ localedir = join_paths(prefix, get_option('localedir'))
+ podir = join_paths(meson.source_root(), 'po')
+ 
+-cdata.set_quoted('DATADIR', datadir)
+-cdata.set_quoted('SYSCONFDIR', confdir)
+-cdata.set_quoted('LOCALEDIR', localedir)
+-cdata.set_quoted('PACKAGE_URL', 'https://buddiesofbudgie.org')
+-
+ # Handle i18n on the .desktop file
+ # Originally stolem from TingPing:
+ # https://github.com/vinszent/gnome-twitch/blob/master/data/meson.build
+@@ -111,23 +106,10 @@ cdata.set_quoted('MODULEDIR', plugin_libdir)
+ cdata.set_quoted('MODULE_DATA_DIR', plugin_datadir)
+ cdata.set_quoted('RAVEN_PLUGIN_LIBDIR', raven_plugin_libdir)
+ cdata.set_quoted('RAVEN_PLUGIN_DATADIR', raven_plugin_datadir)
+-
+-if prefix == '/usr' or prefix == '/usr/local'
+-    cdata.set('HAS_SECONDARY_PLUGIN_DIRS', true)
+-
+-    if prefix == '/usr'
+-        secondary_libdir_root = join_paths(prefix, 'local', get_option('libdir'), meson.project_name())
+-        secondary_datadir_root = join_paths(prefix, 'local', get_option('datadir'), meson.project_name())
+-    else
+-        secondary_libdir_root = join_paths('/usr', get_option('libdir'), meson.project_name())
+-        secondary_datadir_root = join_paths('/usr', get_option('datadir'), meson.project_name())
+-    endif
+-
+-    cdata.set_quoted('MODULEDIR_SECONDARY', join_paths(secondary_libdir_root, 'plugins'))
+-    cdata.set_quoted('MODULE_DATA_DIR_SECONDARY', join_paths(secondary_datadir_root, 'plugins'))
+-    cdata.set_quoted('RAVEN_PLUGIN_LIBDIR_SECONDARY', join_paths(secondary_libdir_root, 'raven-plugins'))
+-    cdata.set_quoted('RAVEN_PLUGIN_DATADIR_SECONDARY', join_paths(secondary_datadir_root, 'raven-plugins'))
+-endif
++cdata.set_quoted('DATADIR', datadir)
++cdata.set_quoted('SYSCONFDIR', confdir)
++cdata.set_quoted('LOCALEDIR', localedir)
++cdata.set_quoted('PACKAGE_URL', 'https://buddiesofbudgie.org')
+ 
+ with_bluetooth = get_option('with-bluetooth')
+ if with_bluetooth == true
+diff --git a/src/config/budgie-config.c b/src/config/budgie-config.c
+index 3ffe3632..da53e054 100644
+--- a/src/config/budgie-config.c
++++ b/src/config/budgie-config.c
+@@ -11,7 +11,6 @@
+ 
+ #ifndef CONFIG_H_INCLUDED
+ #include "config.h"
+-#include <stdbool.h>
+ #include <stddef.h>
+ 
+ /**
+@@ -22,20 +21,6 @@ const char* BUDGIE_MODULE_DATA_DIRECTORY = MODULE_DATA_DIR;
+ const char* BUDGIE_RAVEN_PLUGIN_LIBDIR = RAVEN_PLUGIN_LIBDIR;
+ const char* BUDGIE_RAVEN_PLUGIN_DATADIR = RAVEN_PLUGIN_DATADIR;
+ 
+-#ifdef HAS_SECONDARY_PLUGIN_DIRS
+-const bool BUDGIE_HAS_SECONDARY_PLUGIN_DIRS = true;
+-const char* BUDGIE_MODULE_DIRECTORY_SECONDARY = MODULEDIR_SECONDARY;
+-const char* BUDGIE_MODULE_DATA_DIRECTORY_SECONDARY = MODULE_DATA_DIR_SECONDARY;
+-const char* BUDGIE_RAVEN_PLUGIN_LIBDIR_SECONDARY = RAVEN_PLUGIN_LIBDIR_SECONDARY;
+-const char* BUDGIE_RAVEN_PLUGIN_DATADIR_SECONDARY = RAVEN_PLUGIN_DATADIR_SECONDARY;
+-#else
+-const bool BUDGIE_HAS_SECONDARY_PLUGIN_DIRS = false;
+-const char* BUDGIE_MODULE_DIRECTORY_SECONDARY = NULL;
+-const char* BUDGIE_MODULE_DATA_DIRECTORY_SECONDARY = NULL;
+-const char* BUDGIE_RAVEN_PLUGIN_LIBDIR_SECONDARY = NULL;
+-const char* BUDGIE_RAVEN_PLUGIN_DATADIR_SECONDARY = NULL;
+-#endif
+-
+ const char* BUDGIE_DATADIR = DATADIR;
+ const char* BUDGIE_VERSION = PACKAGE_VERSION;
+ const char* BUDGIE_WEBSITE = PACKAGE_URL;
+diff --git a/src/config/budgie-config.h b/src/config/budgie-config.h
+index b7581203..11df4347 100644
+--- a/src/config/budgie-config.h
++++ b/src/config/budgie-config.h
+@@ -12,7 +12,6 @@
+ #ifndef _BUDGIE_CONFIG_H_
+ #define _BUDGIE_CONFIG_H_
+ 
+-#include <stdbool.h>
+ #include <stddef.h>
+ 
+ /* i.e. /usr/lib/budgie-desktop */
+@@ -27,12 +26,6 @@ extern const char* BUDGIE_RAVEN_PLUGIN_LIBDIR;
+ /* i.e. /usr/share/budgie-desktop/raven-plugins */
+ extern const char* BUDGIE_RAVEN_PLUGIN_DATADIR;
+ 
+-extern const bool BUDGIE_HAS_SECONDARY_PLUGIN_DIRS;
+-extern const char* BUDGIE_MODULE_DIRECTORY_SECONDARY;
+-extern const char* BUDGIE_MODULE_DATA_DIRECTORY_SECONDARY;
+-extern const char* BUDGIE_RAVEN_PLUGIN_LIBDIR_SECONDARY;
+-extern const char* BUDGIE_RAVEN_PLUGIN_DATADIR_SECONDARY;
+-
+ /* i.e. /usr/share/ */
+ extern const char* BUDGIE_DATADIR;
+ 
+diff --git a/src/config/budgie-config.vapi b/src/config/budgie-config.vapi
+index 5eb445d1..7d27e348 100644
+--- a/src/config/budgie-config.vapi
++++ b/src/config/budgie-config.vapi
+@@ -22,21 +22,6 @@ namespace Budgie {
+ 	[CCode (cheader_filename="budgie-config.h")]
+ 	public extern const string RAVEN_PLUGIN_DATADIR;
+ 
+-	[CCode (cheader_filename="budgie-config.h")]
+-	public extern const bool HAS_SECONDARY_PLUGIN_DIRS;
+-
+-	[CCode (cheader_filename="budgie-config.h")]
+-	public extern const string? MODULE_DIRECTORY_SECONDARY;
+-
+-	[CCode (cheader_filename="budgie-config.h")]
+-    public extern const string? MODULE_DATA_DIRECTORY_SECONDARY;
+-
+-	[CCode (cheader_filename="budgie-config.h")]
+-	public extern const string? RAVEN_PLUGIN_LIBDIR_SECONDARY;
+-
+-	[CCode (cheader_filename="budgie-config.h")]
+-	public extern const string? RAVEN_PLUGIN_DATADIR_SECONDARY;
+-
+     [CCode (cheader_filename="budgie-config.h")]
+     public extern const string DATADIR;
+ 
+diff --git a/src/panel/plugin_manager.vala b/src/panel/plugin_manager.vala
+index f4f2e4da..3dfee49a 100644
+--- a/src/panel/plugin_manager.vala
++++ b/src/panel/plugin_manager.vala
+@@ -40,13 +40,26 @@ namespace Budgie {
+ 			}
+ 
+ 			/* System path */
+-			var dir = Environment.get_user_data_dir();
+-			engine.add_search_path(Budgie.MODULE_DIRECTORY, Budgie.MODULE_DATA_DIRECTORY);
+-			if (Budgie.HAS_SECONDARY_PLUGIN_DIRS) {
+-				engine.add_search_path(Budgie.MODULE_DIRECTORY_SECONDARY, Budgie.MODULE_DATA_DIRECTORY_SECONDARY);
++			var libdir = Environment.get_variable("BUDGIE_PLUGIN_LIBDIR");
++			if (libdir != null) {
++				debug("BUDGIE_PLUGIN_LIBDIR is set to %s", libdir);
++			} else {
++				debug("BUDGIE_PLUGIN_LIBDIR is unset, defaulting to %s", Budgie.MODULE_DIRECTORY);
++				libdir = Budgie.MODULE_DIRECTORY;
++ 			}
++
++			var datadir = Environment.get_variable("BUDGIE_PLUGIN_DATADIR");
++			if (datadir != null) {
++				debug("BUDGIE_PLUGIN_DATADIR is set to %s", datadir);
++			} else {
++				debug("BUDGIE_PLUGIN_DATADIR is unset, defaulting to %s", Budgie.MODULE_DATA_DIRECTORY);
++				datadir = Budgie.MODULE_DATA_DIRECTORY;
+ 			}
+ 
++			engine.add_search_path(libdir, datadir);
++
+ 			/* User path */
++			var dir = Environment.get_user_data_dir();
+ 			var user_mod = Path.build_path(Path.DIR_SEPARATOR_S, dir, "budgie-desktop", "plugins");
+ 			var hdata = Path.build_path(Path.DIR_SEPARATOR_S, dir, "budgie-desktop", "data");
+ 			engine.add_search_path(user_mod, hdata);
+diff --git a/src/raven/plugin_manager.vala b/src/raven/plugin_manager.vala
+index 01f32553..2826b7e5 100644
+--- a/src/raven/plugin_manager.vala
++++ b/src/raven/plugin_manager.vala
+@@ -51,13 +51,26 @@ namespace Budgie {
+ 			}
+ 
+ 			/* System path */
+-			var dir = Environment.get_user_data_dir();
+-			engine.add_search_path(Budgie.RAVEN_PLUGIN_LIBDIR, Budgie.RAVEN_PLUGIN_DATADIR);
+-			if (Budgie.HAS_SECONDARY_PLUGIN_DIRS) {
+-				engine.add_search_path(Budgie.RAVEN_PLUGIN_LIBDIR_SECONDARY, Budgie.RAVEN_PLUGIN_DATADIR_SECONDARY);
++			var libdir = Environment.get_variable("RAVEN_PLUGIN_LIBDIR");
++			if (libdir != null) {
++				debug("RAVEN_PLUGIN_LIBDIR is set to %s", libdir);
++			} else {
++				debug("RAVEN_PLUGIN_LIBDIR is unset, defaulting to %s", Budgie.RAVEN_PLUGIN_LIBDIR);
++				libdir = Budgie.RAVEN_PLUGIN_LIBDIR;
+ 			}
+ 
++			var datadir = Environment.get_variable("RAVEN_PLUGIN_DATADIR");
++			if (datadir != null) {
++				debug("RAVEN_PLUGIN_DATADIR is set to %s", datadir);
++			} else {
++				debug("RAVEN_PLUGIN_DATADIR is unset, defaulting to %s", Budgie.RAVEN_PLUGIN_DATADIR);
++				datadir = Budgie.RAVEN_PLUGIN_DATADIR;
++ 			}
++
++			engine.add_search_path(libdir, datadir);
++
+ 			/* User path */
++			var dir = Environment.get_user_data_dir();
+ 			var user_mod = Path.build_path(Path.DIR_SEPARATOR_S, dir, "budgie-desktop", "raven-plugins");
+ 			var hdata = Path.build_path(Path.DIR_SEPARATOR_S, dir, "budgie-desktop", "raven-data");
+ 			engine.add_search_path(user_mod, hdata);
diff --git a/pkgs/desktops/budgie/budgie-desktop/default.nix b/pkgs/desktops/budgie/budgie-desktop/default.nix
deleted file mode 100644
index 4687c52e4f9b..000000000000
--- a/pkgs/desktops/budgie/budgie-desktop/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  accountsservice,
-  alsa-lib,
-  budgie-screensaver,
-  docbook-xsl-nons,
-  glib,
-  gnome,
-  gnome-desktop,
-  graphene,
-  gst_all_1,
-  gtk-doc,
-  gtk3,
-  ibus,
-  intltool,
-  libcanberra-gtk3,
-  libgee,
-  libGL,
-  libnotify,
-  libpeas,
-  libpulseaudio,
-  libuuid,
-  libwnck,
-  magpie,
-  mesa,
-  meson,
-  ninja,
-  pkg-config,
-  polkit,
-  sassc,
-  upower,
-  vala,
-  xfce,
-  wrapGAppsHook3,
-  zenity,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "budgie-desktop";
-  version = "10.9.2";
-
-  src = fetchFromGitHub {
-    owner = "BuddiesOfBudgie";
-    repo = "budgie-desktop";
-    rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-lDsQlUAa79gnM8wC5pwyquvFyEiayH4W4gD/uyC5Koo=";
-  };
-
-  patches = [ ./plugins.patch ];
-
-  nativeBuildInputs = [
-    docbook-xsl-nons
-    gtk-doc
-    intltool
-    meson
-    ninja
-    pkg-config
-    vala
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    accountsservice
-    alsa-lib
-    budgie-screensaver
-    glib
-    gnome-desktop
-    gnome.gnome-settings-daemon
-    gnome.mutter
-    zenity
-    graphene
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gtk3
-    ibus
-    libcanberra-gtk3
-    libgee
-    libGL
-    libnotify
-    libpulseaudio
-    libuuid
-    libwnck
-    magpie
-    mesa
-    polkit
-    sassc
-    upower
-    xfce.libxfce4windowing
-  ];
-
-  propagatedBuildInputs = [
-    # budgie-1.0.pc, budgie-raven-plugin-1.0.pc
-    libpeas
-  ];
-
-  passthru.providedSessions = [ "budgie-desktop" ];
-
-  meta = {
-    description = "Feature-rich, modern desktop designed to keep out the way of the user";
-    homepage = "https://github.com/BuddiesOfBudgie/budgie-desktop";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl21Plus
-      cc-by-sa-30
-    ];
-    platforms = lib.platforms.linux;
-    maintainers = lib.teams.budgie.members;
-  };
-})
diff --git a/pkgs/desktops/budgie/budgie-desktop/plugins.patch b/pkgs/desktops/budgie/budgie-desktop/plugins.patch
deleted file mode 100644
index 9fa40adaa5dc..000000000000
--- a/pkgs/desktops/budgie/budgie-desktop/plugins.patch
+++ /dev/null
@@ -1,198 +0,0 @@
-diff --git a/meson.build b/meson.build
-index 6c6e473e..9b8fb73a 100644
---- a/meson.build
-+++ b/meson.build
-@@ -88,11 +88,6 @@ datadir = join_paths(prefix, get_option('datadir'))
- localedir = join_paths(prefix, get_option('localedir'))
- podir = join_paths(meson.source_root(), 'po')
- 
--cdata.set_quoted('DATADIR', datadir)
--cdata.set_quoted('SYSCONFDIR', confdir)
--cdata.set_quoted('LOCALEDIR', localedir)
--cdata.set_quoted('PACKAGE_URL', 'https://buddiesofbudgie.org')
--
- # Handle i18n on the .desktop file
- # Originally stolem from TingPing:
- # https://github.com/vinszent/gnome-twitch/blob/master/data/meson.build
-@@ -111,23 +106,10 @@ cdata.set_quoted('MODULEDIR', plugin_libdir)
- cdata.set_quoted('MODULE_DATA_DIR', plugin_datadir)
- cdata.set_quoted('RAVEN_PLUGIN_LIBDIR', raven_plugin_libdir)
- cdata.set_quoted('RAVEN_PLUGIN_DATADIR', raven_plugin_datadir)
--
--if prefix == '/usr' or prefix == '/usr/local'
--    cdata.set('HAS_SECONDARY_PLUGIN_DIRS', true)
--
--    if prefix == '/usr'
--        secondary_libdir_root = join_paths(prefix, 'local', get_option('libdir'), meson.project_name())
--        secondary_datadir_root = join_paths(prefix, 'local', get_option('datadir'), meson.project_name())
--    else
--        secondary_libdir_root = join_paths('/usr', get_option('libdir'), meson.project_name())
--        secondary_datadir_root = join_paths('/usr', get_option('datadir'), meson.project_name())
--    endif
--
--    cdata.set_quoted('MODULEDIR_SECONDARY', join_paths(secondary_libdir_root, 'plugins'))
--    cdata.set_quoted('MODULE_DATA_DIR_SECONDARY', join_paths(secondary_datadir_root, 'plugins'))
--    cdata.set_quoted('RAVEN_PLUGIN_LIBDIR_SECONDARY', join_paths(secondary_libdir_root, 'raven-plugins'))
--    cdata.set_quoted('RAVEN_PLUGIN_DATADIR_SECONDARY', join_paths(secondary_datadir_root, 'raven-plugins'))
--endif
-+cdata.set_quoted('DATADIR', datadir)
-+cdata.set_quoted('SYSCONFDIR', confdir)
-+cdata.set_quoted('LOCALEDIR', localedir)
-+cdata.set_quoted('PACKAGE_URL', 'https://buddiesofbudgie.org')
- 
- with_bluetooth = get_option('with-bluetooth')
- if with_bluetooth == true
-diff --git a/src/config/budgie-config.c b/src/config/budgie-config.c
-index 3ffe3632..da53e054 100644
---- a/src/config/budgie-config.c
-+++ b/src/config/budgie-config.c
-@@ -11,7 +11,6 @@
- 
- #ifndef CONFIG_H_INCLUDED
- #include "config.h"
--#include <stdbool.h>
- #include <stddef.h>
- 
- /**
-@@ -22,20 +21,6 @@ const char* BUDGIE_MODULE_DATA_DIRECTORY = MODULE_DATA_DIR;
- const char* BUDGIE_RAVEN_PLUGIN_LIBDIR = RAVEN_PLUGIN_LIBDIR;
- const char* BUDGIE_RAVEN_PLUGIN_DATADIR = RAVEN_PLUGIN_DATADIR;
- 
--#ifdef HAS_SECONDARY_PLUGIN_DIRS
--const bool BUDGIE_HAS_SECONDARY_PLUGIN_DIRS = true;
--const char* BUDGIE_MODULE_DIRECTORY_SECONDARY = MODULEDIR_SECONDARY;
--const char* BUDGIE_MODULE_DATA_DIRECTORY_SECONDARY = MODULE_DATA_DIR_SECONDARY;
--const char* BUDGIE_RAVEN_PLUGIN_LIBDIR_SECONDARY = RAVEN_PLUGIN_LIBDIR_SECONDARY;
--const char* BUDGIE_RAVEN_PLUGIN_DATADIR_SECONDARY = RAVEN_PLUGIN_DATADIR_SECONDARY;
--#else
--const bool BUDGIE_HAS_SECONDARY_PLUGIN_DIRS = false;
--const char* BUDGIE_MODULE_DIRECTORY_SECONDARY = NULL;
--const char* BUDGIE_MODULE_DATA_DIRECTORY_SECONDARY = NULL;
--const char* BUDGIE_RAVEN_PLUGIN_LIBDIR_SECONDARY = NULL;
--const char* BUDGIE_RAVEN_PLUGIN_DATADIR_SECONDARY = NULL;
--#endif
--
- const char* BUDGIE_DATADIR = DATADIR;
- const char* BUDGIE_VERSION = PACKAGE_VERSION;
- const char* BUDGIE_WEBSITE = PACKAGE_URL;
-diff --git a/src/config/budgie-config.h b/src/config/budgie-config.h
-index b7581203..11df4347 100644
---- a/src/config/budgie-config.h
-+++ b/src/config/budgie-config.h
-@@ -12,7 +12,6 @@
- #ifndef _BUDGIE_CONFIG_H_
- #define _BUDGIE_CONFIG_H_
- 
--#include <stdbool.h>
- #include <stddef.h>
- 
- /* i.e. /usr/lib/budgie-desktop */
-@@ -27,12 +26,6 @@ extern const char* BUDGIE_RAVEN_PLUGIN_LIBDIR;
- /* i.e. /usr/share/budgie-desktop/raven-plugins */
- extern const char* BUDGIE_RAVEN_PLUGIN_DATADIR;
- 
--extern const bool BUDGIE_HAS_SECONDARY_PLUGIN_DIRS;
--extern const char* BUDGIE_MODULE_DIRECTORY_SECONDARY;
--extern const char* BUDGIE_MODULE_DATA_DIRECTORY_SECONDARY;
--extern const char* BUDGIE_RAVEN_PLUGIN_LIBDIR_SECONDARY;
--extern const char* BUDGIE_RAVEN_PLUGIN_DATADIR_SECONDARY;
--
- /* i.e. /usr/share/ */
- extern const char* BUDGIE_DATADIR;
- 
-diff --git a/src/config/budgie-config.vapi b/src/config/budgie-config.vapi
-index 5eb445d1..7d27e348 100644
---- a/src/config/budgie-config.vapi
-+++ b/src/config/budgie-config.vapi
-@@ -22,21 +22,6 @@ namespace Budgie {
- 	[CCode (cheader_filename="budgie-config.h")]
- 	public extern const string RAVEN_PLUGIN_DATADIR;
- 
--	[CCode (cheader_filename="budgie-config.h")]
--	public extern const bool HAS_SECONDARY_PLUGIN_DIRS;
--
--	[CCode (cheader_filename="budgie-config.h")]
--	public extern const string? MODULE_DIRECTORY_SECONDARY;
--
--	[CCode (cheader_filename="budgie-config.h")]
--    public extern const string? MODULE_DATA_DIRECTORY_SECONDARY;
--
--	[CCode (cheader_filename="budgie-config.h")]
--	public extern const string? RAVEN_PLUGIN_LIBDIR_SECONDARY;
--
--	[CCode (cheader_filename="budgie-config.h")]
--	public extern const string? RAVEN_PLUGIN_DATADIR_SECONDARY;
--
-     [CCode (cheader_filename="budgie-config.h")]
-     public extern const string DATADIR;
- 
-diff --git a/src/panel/plugin_manager.vala b/src/panel/plugin_manager.vala
-index f4f2e4da..3dfee49a 100644
---- a/src/panel/plugin_manager.vala
-+++ b/src/panel/plugin_manager.vala
-@@ -40,13 +40,26 @@ namespace Budgie {
- 			}
- 
- 			/* System path */
--			var dir = Environment.get_user_data_dir();
--			engine.add_search_path(Budgie.MODULE_DIRECTORY, Budgie.MODULE_DATA_DIRECTORY);
--			if (Budgie.HAS_SECONDARY_PLUGIN_DIRS) {
--				engine.add_search_path(Budgie.MODULE_DIRECTORY_SECONDARY, Budgie.MODULE_DATA_DIRECTORY_SECONDARY);
-+			var libdir = Environment.get_variable("BUDGIE_PLUGIN_LIBDIR");
-+			if (libdir != null) {
-+				debug("BUDGIE_PLUGIN_LIBDIR is set to %s", libdir);
-+			} else {
-+				debug("BUDGIE_PLUGIN_LIBDIR is unset, defaulting to %s", Budgie.MODULE_DIRECTORY);
-+				libdir = Budgie.MODULE_DIRECTORY;
-+ 			}
-+
-+			var datadir = Environment.get_variable("BUDGIE_PLUGIN_DATADIR");
-+			if (datadir != null) {
-+				debug("BUDGIE_PLUGIN_DATADIR is set to %s", datadir);
-+			} else {
-+				debug("BUDGIE_PLUGIN_DATADIR is unset, defaulting to %s", Budgie.MODULE_DATA_DIRECTORY);
-+				datadir = Budgie.MODULE_DATA_DIRECTORY;
- 			}
- 
-+			engine.add_search_path(libdir, datadir);
-+
- 			/* User path */
-+			var dir = Environment.get_user_data_dir();
- 			var user_mod = Path.build_path(Path.DIR_SEPARATOR_S, dir, "budgie-desktop", "plugins");
- 			var hdata = Path.build_path(Path.DIR_SEPARATOR_S, dir, "budgie-desktop", "data");
- 			engine.add_search_path(user_mod, hdata);
-diff --git a/src/raven/plugin_manager.vala b/src/raven/plugin_manager.vala
-index 01f32553..2826b7e5 100644
---- a/src/raven/plugin_manager.vala
-+++ b/src/raven/plugin_manager.vala
-@@ -51,13 +51,26 @@ namespace Budgie {
- 			}
- 
- 			/* System path */
--			var dir = Environment.get_user_data_dir();
--			engine.add_search_path(Budgie.RAVEN_PLUGIN_LIBDIR, Budgie.RAVEN_PLUGIN_DATADIR);
--			if (Budgie.HAS_SECONDARY_PLUGIN_DIRS) {
--				engine.add_search_path(Budgie.RAVEN_PLUGIN_LIBDIR_SECONDARY, Budgie.RAVEN_PLUGIN_DATADIR_SECONDARY);
-+			var libdir = Environment.get_variable("RAVEN_PLUGIN_LIBDIR");
-+			if (libdir != null) {
-+				debug("RAVEN_PLUGIN_LIBDIR is set to %s", libdir);
-+			} else {
-+				debug("RAVEN_PLUGIN_LIBDIR is unset, defaulting to %s", Budgie.RAVEN_PLUGIN_LIBDIR);
-+				libdir = Budgie.RAVEN_PLUGIN_LIBDIR;
- 			}
- 
-+			var datadir = Environment.get_variable("RAVEN_PLUGIN_DATADIR");
-+			if (datadir != null) {
-+				debug("RAVEN_PLUGIN_DATADIR is set to %s", datadir);
-+			} else {
-+				debug("RAVEN_PLUGIN_DATADIR is unset, defaulting to %s", Budgie.RAVEN_PLUGIN_DATADIR);
-+				datadir = Budgie.RAVEN_PLUGIN_DATADIR;
-+ 			}
-+
-+			engine.add_search_path(libdir, datadir);
-+
- 			/* User path */
-+			var dir = Environment.get_user_data_dir();
- 			var user_mod = Path.build_path(Path.DIR_SEPARATOR_S, dir, "budgie-desktop", "raven-plugins");
- 			var hdata = Path.build_path(Path.DIR_SEPARATOR_S, dir, "budgie-desktop", "raven-data");
- 			engine.add_search_path(user_mod, hdata);
diff --git a/pkgs/desktops/budgie/budgie-desktop/wrapper.nix b/pkgs/desktops/budgie/budgie-desktop/wrapper.nix
deleted file mode 100644
index 409884134434..000000000000
--- a/pkgs/desktops/budgie/budgie-desktop/wrapper.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  glib,
-  xorg,
-  wrapGAppsHook3,
-  budgie-desktop,
-  plugins ? [ ],
-}:
-
-stdenv.mkDerivation {
-  pname = "${budgie-desktop.pname}-with-plugins";
-  inherit (budgie-desktop) version;
-
-  src = null;
-
-  paths = [ budgie-desktop ] ++ plugins;
-
-  passAsFile = [ "paths" ];
-
-  nativeBuildInputs = [
-    glib
-    wrapGAppsHook3
-  ];
-
-  buildInputs = lib.forEach plugins (plugin: plugin.buildInputs) ++ plugins;
-
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  preferLocalBuild = true;
-  allowSubstitutes = false;
-
-  installPhase = ''
-    mkdir -p $out
-    for i in $(cat $pathsPath); do
-      ${xorg.lndir}/bin/lndir -silent $i $out
-    done
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --set BUDGIE_PLUGIN_LIBDIR "$out/lib/budgie-desktop/plugins"
-      --set BUDGIE_PLUGIN_DATADIR "$out/share/budgie-desktop/plugins"
-      --set RAVEN_PLUGIN_LIBDIR "$out/lib/budgie-desktop/raven-plugins"
-      --set RAVEN_PLUGIN_DATADIR "$out/share/budgie-desktop/raven-plugins"
-    )
-  '';
-
-  inherit (budgie-desktop) meta;
-}
diff --git a/pkgs/desktops/budgie/default.nix b/pkgs/desktops/budgie/default.nix
index 09f4564bec5d..033db368e653 100644
--- a/pkgs/desktops/budgie/default.nix
+++ b/pkgs/desktops/budgie/default.nix
@@ -6,9 +6,7 @@ lib.makeScope newScope (
     inherit (self) callPackage;
   in
   {
-    budgie-desktop = callPackage ./budgie-desktop { };
     budgie-desktop-view = callPackage ./budgie-desktop-view { };
-    budgie-desktop-with-plugins = callPackage ./budgie-desktop/wrapper.nix { };
     budgie-gsettings-overrides = callPackage ./budgie-gsettings-overrides { };
     budgie-screensaver = callPackage ./budgie-screensaver { };
     budgie-session = callPackage ./budgie-session { };
diff --git a/pkgs/desktops/budgie/plugins/budgie-analogue-clock-applet/default.nix b/pkgs/desktops/budgie/plugins/budgie-analogue-clock-applet/default.nix
index 501a009700ee..873ee28d4e86 100644
--- a/pkgs/desktops/budgie/plugins/budgie-analogue-clock-applet/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-analogue-clock-applet/default.nix
@@ -6,7 +6,7 @@
   ninja,
   pkg-config,
   vala,
-  budgie,
+  budgie-desktop,
   gtk3,
   libpeas,
 }:
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    budgie.budgie-desktop
+    budgie-desktop
     gtk3
     libpeas
   ];
diff --git a/pkgs/desktops/budgie/plugins/budgie-user-indicator-redux/default.nix b/pkgs/desktops/budgie/plugins/budgie-user-indicator-redux/default.nix
index 5839f511e9b6..ddd0f45a34b5 100644
--- a/pkgs/desktops/budgie/plugins/budgie-user-indicator-redux/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-user-indicator-redux/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   accountsservice,
-  budgie,
+  budgie-desktop,
   gtk3,
   intltool,
   libgee,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     accountsservice
-    budgie.budgie-desktop
+    budgie-desktop
     gtk3
     libgee
     libpeas
