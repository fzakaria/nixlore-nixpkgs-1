From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 83/93] gnome-shell-extensions: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:53 +0000
Message-ID: <333917.patch.64438363f5c4@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/64438363f5c45363759b6c298249643aedbca5bf
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  4 +-
 .../gn/gnome-shell-extensions/fix_gmenu.patch | 22 +++++
 .../gn/gnome-shell-extensions/fix_gtop.patch  | 25 ++++++
 .../gn/gnome-shell-extensions/package.nix     | 79 ++++++++++++++++++
 pkgs/by-name/gn/gnome-tweaks/package.nix      |  3 +-
 .../core/gnome-shell-extensions/default.nix   | 82 -------------------
 .../gnome-shell-extensions/fix_gmenu.patch    | 22 -----
 .../gnome-shell-extensions/fix_gtop.patch     | 25 ------
 pkgs/desktops/gnome/default.nix               |  3 +-
 9 files changed, 131 insertions(+), 134 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-shell-extensions/fix_gmenu.patch
 create mode 100644 pkgs/by-name/gn/gnome-shell-extensions/fix_gtop.patch
 create mode 100644 pkgs/by-name/gn/gnome-shell-extensions/package.nix
 delete mode 100644 pkgs/desktops/gnome/core/gnome-shell-extensions/default.nix
 delete mode 100644 pkgs/desktops/gnome/core/gnome-shell-extensions/fix_gmenu.patch
 delete mode 100644 pkgs/desktops/gnome/core/gnome-shell-extensions/fix_gtop.patch

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 043c7e1fdfbc..49c94760780e 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -312,7 +312,7 @@ in
             pkgs.gnome.gnome-shell
           ];
           optionalPackages = [
-            pkgs.gnome.gnome-shell-extensions
+            pkgs.gnome-shell-extensions
           ];
         in
         mandatoryPackages
@@ -378,7 +378,7 @@ in
             gnome-bluetooth
             pkgs.gnome-color-manager
             gnome-control-center
-            gnome-shell-extensions
+            pkgs.gnome-shell-extensions
             pkgs.gnome-tour # GNOME Shell detects the .desktop file on first log-in.
             pkgs.gnome-user-docs
             pkgs.orca
diff --git a/pkgs/by-name/gn/gnome-shell-extensions/fix_gmenu.patch b/pkgs/by-name/gn/gnome-shell-extensions/fix_gmenu.patch
new file mode 100644
index 000000000000..1254f532d611
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-shell-extensions/fix_gmenu.patch
@@ -0,0 +1,22 @@
+diff --git a/extensions/apps-menu/extension.js b/extensions/apps-menu/extension.js
+index 6eb58f1..28e1195 100644
+--- a/extensions/apps-menu/extension.js
++++ b/extensions/apps-menu/extension.js
+@@ -10,7 +10,7 @@ import Atk from 'gi://Atk';
+ import Clutter from 'gi://Clutter';
+ import Gio from 'gi://Gio';
+ import GLib from 'gi://GLib';
+-import GMenu from 'gi://GMenu';
++import GIRepository from 'gi://GIRepository';
+ import GObject from 'gi://GObject';
+ import Gtk from 'gi://Gtk';
+ import Meta from 'gi://Meta';
+@@ -25,6 +25,8 @@ import * as Main from 'resource:///org/gnome/shell/ui/main.js';
+ import * as PanelMenu from 'resource:///org/gnome/shell/ui/panelMenu.js';
+ import * as PopupMenu from 'resource:///org/gnome/shell/ui/popupMenu.js';
+ 
++GIRepository.Repository.prepend_search_path('@gmenu_path@');
++const {default: GMenu} = await import('gi://GMenu');
+ const appSys = Shell.AppSystem.get_default();
+ 
+ const APPLICATION_ICON_SIZE = 32;
diff --git a/pkgs/by-name/gn/gnome-shell-extensions/fix_gtop.patch b/pkgs/by-name/gn/gnome-shell-extensions/fix_gtop.patch
new file mode 100644
index 000000000000..61c90f184d1e
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-shell-extensions/fix_gtop.patch
@@ -0,0 +1,25 @@
+diff --git a/extensions/system-monitor/extension.js b/extensions/system-monitor/extension.js
+index 37d2eb1..232d0d5 100644
+--- a/extensions/system-monitor/extension.js
++++ b/extensions/system-monitor/extension.js
+@@ -6,9 +6,9 @@
+ 
+ import Clutter from 'gi://Clutter';
+ import Gio from 'gi://Gio';
++import GIRepository from "gi://GIRepository";
+ import GLib from 'gi://GLib';
+ import GObject from 'gi://GObject';
+-import GTop from 'gi://GTop';
+ import Pango from 'gi://Pango';
+ import Shell from 'gi://Shell';
+ import St from 'gi://St';
+@@ -19,6 +19,9 @@ import * as PopupMenu from 'resource:///org/gnome/shell/ui/popupMenu.js';
+ 
+ import * as Main from 'resource:///org/gnome/shell/ui/main.js';
+ 
++GIRepository.Repository.prepend_search_path('@gtop_path@');
++const GTop = (await import("gi://GTop")).default;
++
+ const THRESHOLD_HIGH = 0.80;
+ 
+ // adapted from load-graph.cpp in gnome-system-monitor
diff --git a/pkgs/by-name/gn/gnome-shell-extensions/package.nix b/pkgs/by-name/gn/gnome-shell-extensions/package.nix
new file mode 100644
index 000000000000..dbcf91b5bc49
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-shell-extensions/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  gettext,
+  pkg-config,
+  libgtop,
+  glib,
+  gnome,
+  gnome-menus,
+  substituteAll,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-shell-extensions";
+  version = "46.2";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-shell-extensions/${lib.versions.major finalAttrs.version}/gnome-shell-extensions-${finalAttrs.version}.tar.xz";
+    hash = "sha256-1ELp0mklEl/yFaXBNCkElWVTgHQdqvuzejqZ1vDH2G8=";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./fix_gmenu.patch;
+      gmenu_path = "${gnome-menus}/lib/girepository-1.0";
+    })
+    (substituteAll {
+      src = ./fix_gtop.patch;
+      gtop_path = "${libgtop}/lib/girepository-1.0";
+    })
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gettext
+    glib
+  ];
+
+  mesonFlags = [ "-Dextension_set=all" ];
+
+  preFixup = ''
+    # Since we do not install the schemas to central location,
+    # let’s link them to where extensions installed
+    # through the extension portal would look for them.
+    # Adapted from export-zips.sh in the source.
+
+    extensiondir=$out/share/gnome-shell/extensions
+    schemadir=${glib.makeSchemaPath "$out" "$name"}
+
+    for f in $extensiondir/*; do
+      name=$(basename "''${f%%@*}")
+      schema=$schemadir/org.gnome.shell.extensions.$name.gschema.xml
+      schemas_compiled=$schemadir/gschemas.compiled
+
+      if [[ -f $schema ]]; then
+        mkdir "$f/schemas"
+        ln -s "$schema" "$f/schemas"
+        ln -s "$schemas_compiled" "$f/schemas"
+      fi
+    done
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-shell-extensions"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-shell-extensions";
+    description = "Modify and extend GNOME Shell functionality and behavior";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/gn/gnome-tweaks/package.nix b/pkgs/by-name/gn/gnome-tweaks/package.nix
index 3bbe91007b6d..0e3e44f345d5 100644
--- a/pkgs/by-name/gn/gnome-tweaks/package.nix
+++ b/pkgs/by-name/gn/gnome-tweaks/package.nix
@@ -8,6 +8,7 @@
 , glib
 , gnome
 , gnome-desktop
+, gnome-shell-extensions
 , gobject-introspection
 , gsettings-desktop-schemas
 , gtk4
@@ -50,7 +51,7 @@ python3Packages.buildPythonApplication rec {
     gnome.gnome-settings-daemon
     gnome.gnome-shell
     # Makes it possible to select user themes through the `user-theme` extension
-    gnome.gnome-shell-extensions
+    gnome-shell-extensions
     gnome.mutter
     gsettings-desktop-schemas
     gtk4
diff --git a/pkgs/desktops/gnome/core/gnome-shell-extensions/default.nix b/pkgs/desktops/gnome/core/gnome-shell-extensions/default.nix
deleted file mode 100644
index cb5feb26e408..000000000000
--- a/pkgs/desktops/gnome/core/gnome-shell-extensions/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  gettext,
-  pkg-config,
-  libgtop,
-  glib,
-  gnome,
-  gnome-menus,
-  substituteAll,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnome-shell-extensions";
-  version = "46.2";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-shell-extensions/${lib.versions.major finalAttrs.version}/gnome-shell-extensions-${finalAttrs.version}.tar.xz";
-    hash = "sha256-1ELp0mklEl/yFaXBNCkElWVTgHQdqvuzejqZ1vDH2G8=";
-  };
-
-  patches = [
-    (substituteAll {
-      src = ./fix_gmenu.patch;
-      gmenu_path = "${gnome-menus}/lib/girepository-1.0";
-    })
-    (substituteAll {
-      src = ./fix_gtop.patch;
-      gtop_path = "${libgtop}/lib/girepository-1.0";
-    })
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gettext
-    glib
-  ];
-
-  mesonFlags = [ "-Dextension_set=all" ];
-
-  preFixup = ''
-    # Since we do not install the schemas to central location,
-    # let’s link them to where extensions installed
-    # through the extension portal would look for them.
-    # Adapted from export-zips.sh in the source.
-
-    extensiondir=$out/share/gnome-shell/extensions
-    schemadir=${glib.makeSchemaPath "$out" "$name"}
-
-    for f in $extensiondir/*; do
-      name=$(basename "''${f%%@*}")
-      schema=$schemadir/org.gnome.shell.extensions.$name.gschema.xml
-      schemas_compiled=$schemadir/gschemas.compiled
-
-      if [[ -f $schema ]]; then
-        mkdir "$f/schemas"
-        ln -s "$schema" "$f/schemas"
-        ln -s "$schemas_compiled" "$f/schemas"
-      fi
-    done
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-shell-extensions";
-      attrPath = "gnome.gnome-shell-extensions";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-shell-extensions";
-    description = "Modify and extend GNOME Shell functionality and behavior";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/gnome/core/gnome-shell-extensions/fix_gmenu.patch b/pkgs/desktops/gnome/core/gnome-shell-extensions/fix_gmenu.patch
deleted file mode 100644
index 1254f532d611..000000000000
--- a/pkgs/desktops/gnome/core/gnome-shell-extensions/fix_gmenu.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/extensions/apps-menu/extension.js b/extensions/apps-menu/extension.js
-index 6eb58f1..28e1195 100644
---- a/extensions/apps-menu/extension.js
-+++ b/extensions/apps-menu/extension.js
-@@ -10,7 +10,7 @@ import Atk from 'gi://Atk';
- import Clutter from 'gi://Clutter';
- import Gio from 'gi://Gio';
- import GLib from 'gi://GLib';
--import GMenu from 'gi://GMenu';
-+import GIRepository from 'gi://GIRepository';
- import GObject from 'gi://GObject';
- import Gtk from 'gi://Gtk';
- import Meta from 'gi://Meta';
-@@ -25,6 +25,8 @@ import * as Main from 'resource:///org/gnome/shell/ui/main.js';
- import * as PanelMenu from 'resource:///org/gnome/shell/ui/panelMenu.js';
- import * as PopupMenu from 'resource:///org/gnome/shell/ui/popupMenu.js';
- 
-+GIRepository.Repository.prepend_search_path('@gmenu_path@');
-+const {default: GMenu} = await import('gi://GMenu');
- const appSys = Shell.AppSystem.get_default();
- 
- const APPLICATION_ICON_SIZE = 32;
diff --git a/pkgs/desktops/gnome/core/gnome-shell-extensions/fix_gtop.patch b/pkgs/desktops/gnome/core/gnome-shell-extensions/fix_gtop.patch
deleted file mode 100644
index 61c90f184d1e..000000000000
--- a/pkgs/desktops/gnome/core/gnome-shell-extensions/fix_gtop.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/extensions/system-monitor/extension.js b/extensions/system-monitor/extension.js
-index 37d2eb1..232d0d5 100644
---- a/extensions/system-monitor/extension.js
-+++ b/extensions/system-monitor/extension.js
-@@ -6,9 +6,9 @@
- 
- import Clutter from 'gi://Clutter';
- import Gio from 'gi://Gio';
-+import GIRepository from "gi://GIRepository";
- import GLib from 'gi://GLib';
- import GObject from 'gi://GObject';
--import GTop from 'gi://GTop';
- import Pango from 'gi://Pango';
- import Shell from 'gi://Shell';
- import St from 'gi://St';
-@@ -19,6 +19,9 @@ import * as PopupMenu from 'resource:///org/gnome/shell/ui/popupMenu.js';
- 
- import * as Main from 'resource:///org/gnome/shell/ui/main.js';
- 
-+GIRepository.Repository.prepend_search_path('@gtop_path@');
-+const GTop = (await import("gi://GTop")).default;
-+
- const THRESHOLD_HIGH = 0.80;
- 
- // adapted from load-graph.cpp in gnome-system-monitor
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index b0c36527ca80..a1aad906e97c 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -34,8 +34,6 @@ in
 
   gnome-shell = callPackage ./core/gnome-shell { };
 
-  gnome-shell-extensions = callPackage ./core/gnome-shell-extensions { };
-
   gnome-settings-daemon = callPackage ./core/gnome-settings-daemon { };
 
   # Using 43 to match Mutter used in Pantheon
@@ -144,6 +142,7 @@ in
   gnome-remote-desktop = lib.warn "The ‘gnome.gnome-remote-desktop’ was moved to top-level. Please use ‘pkgs.gnome-remote-desktop’ directly." pkgs.gnome-remote-desktop; # Added on 2024-08-11.
   gnome-robots = lib.warn "The ‘gnome.gnome-robots’ was moved to top-level. Please use ‘pkgs.gnome-robots’ directly." pkgs.gnome-robots; # Added on 2024-08-11.
   gnome-screenshot = lib.warn "The ‘gnome.gnome-screenshot’ was moved to top-level. Please use ‘pkgs.gnome-screenshot’ directly." pkgs.gnome-screenshot; # Added on 2024-06-22.
+  gnome-shell-extensions = lib.warn "The ‘gnome.gnome-shell-extensions’ was moved to top-level. Please use ‘pkgs.gnome-shell-extensions’ directly." pkgs.gnome-shell-extensions; # Added on 2024-08-11.
   gnome-software = lib.warn "The ‘gnome.gnome-software’ was moved to top-level. Please use ‘pkgs.gnome-software’ directly." pkgs.gnome-software; # Added on 2024-08-11.
   gnome-sound-recorder = lib.warn "The ‘gnome.gnome-sound-recorder’ was moved to top-level. Please use ‘pkgs.gnome-sound-recorder’ directly." pkgs.gnome-sound-recorder; # Added on 2024-08-11.
   gnome-sudoku = lib.warn "The ‘gnome.gnome-sudoku’ was moved to top-level. Please use ‘pkgs.gnome-sudoku’ directly." pkgs.gnome-sudoku; # Added on 2024-08-11.
