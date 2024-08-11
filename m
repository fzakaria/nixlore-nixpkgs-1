From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/93] polari: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:13:57 +0000
Message-ID: <333917.patch.1e2a2205f011@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/1e2a2205f01123ca13d16ca8c7ac2b9a6bc20ebe
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../polari/make-thumbnailer-wrappable.patch   | 25 +++++
 pkgs/by-name/po/polari/package.nix            | 93 ++++++++++++++++++
 pkgs/desktops/gnome/apps/polari/default.nix   | 96 -------------------
 .../polari/make-thumbnailer-wrappable.patch   | 25 -----
 pkgs/desktops/gnome/default.nix               |  3 +-
 5 files changed, 119 insertions(+), 123 deletions(-)
 create mode 100644 pkgs/by-name/po/polari/make-thumbnailer-wrappable.patch
 create mode 100644 pkgs/by-name/po/polari/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/polari/default.nix
 delete mode 100644 pkgs/desktops/gnome/apps/polari/make-thumbnailer-wrappable.patch

diff --git a/pkgs/by-name/po/polari/make-thumbnailer-wrappable.patch b/pkgs/by-name/po/polari/make-thumbnailer-wrappable.patch
new file mode 100644
index 000000000000..2ab64d7fed31
--- /dev/null
+++ b/pkgs/by-name/po/polari/make-thumbnailer-wrappable.patch
@@ -0,0 +1,25 @@
+diff --git a/src/thumbnailer.js b/src/thumbnailer.js
+old mode 100644
+new mode 100755
+index 4f7a2840..55c20199
+--- a/src/thumbnailer.js
++++ b/src/thumbnailer.js
+@@ -1,3 +1,5 @@
++#!/usr/bin/env gjs --module
++
+ // SPDX-FileCopyrightText: 2019 daronion <stefanosdimos.98@gmail.com>
+ // SPDX-FileCopyrightText: 2019 Florian Müllner <fmuellner@gnome.org>
+ //
+diff --git a/src/urlPreview.js b/src/urlPreview.js
+index 5f7931e4..d2282900 100644
+--- a/src/urlPreview.js
++++ b/src/urlPreview.js
+@@ -69,7 +69,7 @@ class Thumbnailer {
+     async _generateThumbnail(data) {
+         let { filename, uri } = data;
+         this._subProc = Gio.Subprocess.new(
+-            ['gjs', '--module', `${pkg.pkgdatadir}/thumbnailer.js`, uri, filename],
++            [`${pkg.pkgdatadir}/thumbnailer.js`, uri, filename],
+             Gio.SubprocessFlags.NONE);
+         try {
+             await this._subProc.wait_async(null);
diff --git a/pkgs/by-name/po/polari/package.nix b/pkgs/by-name/po/polari/package.nix
new file mode 100644
index 000000000000..69cee89770dd
--- /dev/null
+++ b/pkgs/by-name/po/polari/package.nix
@@ -0,0 +1,93 @@
+{
+  stdenv,
+  lib,
+  itstool,
+  fetchurl,
+  gdk-pixbuf,
+  telepathy-glib,
+  gjs,
+  meson,
+  ninja,
+  gettext,
+  telepathy-idle,
+  libxml2,
+  desktop-file-utils,
+  pkg-config,
+  gtk4,
+  tracker,
+  libadwaita,
+  gtk3,
+  glib,
+  libsecret,
+  libsoup_3,
+  webkitgtk_4_1,
+  gobject-introspection,
+  gnome,
+  wrapGAppsHook4,
+  gspell,
+  gsettings-desktop-schemas,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "polari";
+  version = "46.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/polari/${lib.versions.major version}/polari-${version}.tar.xz";
+    hash = "sha256-0rFwnjeRiSlPU9TvFfA/i8u76MUvD0FeYvfV8Aw2CjE=";
+  };
+
+  patches = [
+    # Upstream runs the thumbnailer by passing it to gjs.
+    # If we wrap it in a shell script, gjs can no longer run it.
+    # Let’s change the code to run the script directly by making it executable and having gjs in shebang.
+    ./make-thumbnailer-wrappable.patch
+  ];
+
+  propagatedUserEnvPkgs = [ telepathy-idle ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    itstool
+    gettext
+    wrapGAppsHook4
+    libxml2
+    desktop-file-utils
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk4
+    tracker
+    libadwaita
+    gtk3 # for thumbnailer
+    glib
+    gsettings-desktop-schemas
+    telepathy-glib
+    gjs
+    gspell
+    gdk-pixbuf
+    libsecret
+    libsoup_3
+    webkitgtk_4_1 # for thumbnailer
+  ];
+
+  postFixup = ''
+    wrapGApp "$out/share/polari/thumbnailer.js"
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "polari"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://apps.gnome.org/Polari/";
+    description = "IRC chat client designed to integrate with the GNOME desktop";
+    mainProgram = "polari";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/apps/polari/default.nix b/pkgs/desktops/gnome/apps/polari/default.nix
deleted file mode 100644
index bf4fe474121e..000000000000
--- a/pkgs/desktops/gnome/apps/polari/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  stdenv,
-  lib,
-  itstool,
-  fetchurl,
-  gdk-pixbuf,
-  telepathy-glib,
-  gjs,
-  meson,
-  ninja,
-  gettext,
-  telepathy-idle,
-  libxml2,
-  desktop-file-utils,
-  pkg-config,
-  gtk4,
-  tracker,
-  libadwaita,
-  gtk3,
-  glib,
-  libsecret,
-  libsoup_3,
-  webkitgtk_4_1,
-  gobject-introspection,
-  gnome,
-  wrapGAppsHook4,
-  gspell,
-  gsettings-desktop-schemas,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "polari";
-  version = "46.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/polari/${lib.versions.major version}/polari-${version}.tar.xz";
-    hash = "sha256-0rFwnjeRiSlPU9TvFfA/i8u76MUvD0FeYvfV8Aw2CjE=";
-  };
-
-  patches = [
-    # Upstream runs the thumbnailer by passing it to gjs.
-    # If we wrap it in a shell script, gjs can no longer run it.
-    # Let’s change the code to run the script directly by making it executable and having gjs in shebang.
-    ./make-thumbnailer-wrappable.patch
-  ];
-
-  propagatedUserEnvPkgs = [ telepathy-idle ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    itstool
-    gettext
-    wrapGAppsHook4
-    libxml2
-    desktop-file-utils
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    gtk4
-    tracker
-    libadwaita
-    gtk3 # for thumbnailer
-    glib
-    gsettings-desktop-schemas
-    telepathy-glib
-    gjs
-    gspell
-    gdk-pixbuf
-    libsecret
-    libsoup_3
-    webkitgtk_4_1 # for thumbnailer
-  ];
-
-  postFixup = ''
-    wrapGApp "$out/share/polari/thumbnailer.js"
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "polari";
-      attrPath = "gnome.polari";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://apps.gnome.org/Polari/";
-    description = "IRC chat client designed to integrate with the GNOME desktop";
-    mainProgram = "polari";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/apps/polari/make-thumbnailer-wrappable.patch b/pkgs/desktops/gnome/apps/polari/make-thumbnailer-wrappable.patch
deleted file mode 100644
index 2ab64d7fed31..000000000000
--- a/pkgs/desktops/gnome/apps/polari/make-thumbnailer-wrappable.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/src/thumbnailer.js b/src/thumbnailer.js
-old mode 100644
-new mode 100755
-index 4f7a2840..55c20199
---- a/src/thumbnailer.js
-+++ b/src/thumbnailer.js
-@@ -1,3 +1,5 @@
-+#!/usr/bin/env gjs --module
-+
- // SPDX-FileCopyrightText: 2019 daronion <stefanosdimos.98@gmail.com>
- // SPDX-FileCopyrightText: 2019 Florian Müllner <fmuellner@gnome.org>
- //
-diff --git a/src/urlPreview.js b/src/urlPreview.js
-index 5f7931e4..d2282900 100644
---- a/src/urlPreview.js
-+++ b/src/urlPreview.js
-@@ -69,7 +69,7 @@ class Thumbnailer {
-     async _generateThumbnail(data) {
-         let { filename, uri } = data;
-         this._subProc = Gio.Subprocess.new(
--            ['gjs', '--module', `${pkg.pkgdatadir}/thumbnailer.js`, uri, filename],
-+            [`${pkg.pkgdatadir}/thumbnailer.js`, uri, filename],
-             Gio.SubprocessFlags.NONE);
-         try {
-             await this._subProc.wait_async(null);
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 16ef1a07b115..f87f6b1c9443 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -90,8 +90,6 @@ in
 
 #### Apps (http://ftp.acc.umu.se/pub/GNOME/apps/)
 
-  polari = callPackage ./apps/polari { };
-
   vinagre = callPackage ./apps/vinagre { };
 
 #### Games
@@ -199,6 +197,7 @@ in
   gucharmap = lib.warn "The ‘gnome.gucharmap’ was moved to top-level. Please use ‘pkgs.gucharmap’ directly." pkgs.gucharmap; # Added on 2024-06-22.
   nautilus = lib.warn "The ‘gnome.nautilus’ was moved to top-level. Please use ‘pkgs.nautilus’ directly." pkgs.nautilus; # Added on 2024-06-13.
   nautilus-python = lib.warn "The ‘gnome.nautilus-python’ was moved to top-level. Please use ‘pkgs.nautilus-python’ directly." pkgs.nautilus-python; # Added on 2024-06-13.
+  polari = lib.warn "The ‘gnome.polari’ was moved to top-level. Please use ‘pkgs.polari’ directly." pkgs.polari; # Added on 2024-08-11.
   pomodoro = lib.warn "The ‘gnome.pomodoro’ was moved to top-level. Please use ‘pkgs.gnome-pomodoro’ directly." pkgs.gnome-pomodoro; # Added on 2024-06-22.
   rygel = lib.warn "The ‘gnome.rygel’ was moved to top-level. Please use ‘pkgs.rygel’ directly." pkgs.rygel; # Added on 2024-06-22.
   seahorse = lib.warn "The ‘gnome.seahorse’ was moved to top-level. Please use ‘pkgs.seahorse’ directly." pkgs.seahorse; # Added on 2024-06-22.
