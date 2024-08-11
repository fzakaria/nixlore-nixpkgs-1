From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/93] lightsoff: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:42 +0000
Message-ID: <333917.patch.5db162af3a35@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/5db162af3a35a925231cc8bdf07014721e783a0a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/li/lightsoff/package.nix         | 72 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 .../gnome/games/lightsoff/default.nix         | 75 -------------------
 4 files changed, 74 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/li/lightsoff/package.nix
 delete mode 100644 pkgs/desktops/gnome/games/lightsoff/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 211ebd5fd7d1..9c37d774a031 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -471,7 +471,7 @@ in
         pkgs.gnome-tetravex
         pkgs.hitori
         pkgs.iagno
-        lightsoff
+        pkgs.lightsoff
         quadrapassel
         swell-foop
         tali
diff --git a/pkgs/by-name/li/lightsoff/package.nix b/pkgs/by-name/li/lightsoff/package.nix
new file mode 100644
index 000000000000..02030cb169cc
--- /dev/null
+++ b/pkgs/by-name/li/lightsoff/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  vala,
+  pkg-config,
+  gtk3,
+  gnome,
+  adwaita-icon-theme,
+  gdk-pixbuf,
+  librsvg,
+  wrapGAppsHook3,
+  gettext,
+  itstool,
+  clutter,
+  clutter-gtk,
+  libxml2,
+  appstream-glib,
+  meson,
+  ninja,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lightsoff";
+  version = "46.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/lightsoff/${lib.versions.major version}/lightsoff-${version}.tar.xz";
+    hash = "sha256-ZysVMuBkX64C8oN6ltU57c/Uw7pPcuWR3HP+R567i5I=";
+  };
+
+  nativeBuildInputs = [
+    vala
+    pkg-config
+    wrapGAppsHook3
+    itstool
+    gettext
+    appstream-glib
+    libxml2
+    meson
+    ninja
+    python3
+  ];
+
+  buildInputs = [
+    gtk3
+    adwaita-icon-theme
+    gdk-pixbuf
+    librsvg
+    clutter
+    clutter-gtk
+  ];
+
+  postPatch = ''
+    chmod +x build-aux/meson_post_install.py
+    patchShebangs build-aux/meson_post_install.py
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "lightsoff"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/lightsoff";
+    description = "Puzzle game, where the objective is to turn off all of the tiles on the board";
+    mainProgram = "lightsoff";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 7c8c0e8a4d95..5ac13f124396 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -80,8 +80,6 @@ in
 
 #### Games
 
-  lightsoff = callPackage ./games/lightsoff { };
-
   swell-foop = callPackage ./games/swell-foop { };
 
   tali = callPackage ./games/tali { };
@@ -171,6 +169,7 @@ in
   gucharmap = lib.warn "The ‘gnome.gucharmap’ was moved to top-level. Please use ‘pkgs.gucharmap’ directly." pkgs.gucharmap; # Added on 2024-06-22.
   hitori = lib.warn "The ‘gnome.hitori’ was moved to top-level. Please use ‘pkgs.hitori’ directly." pkgs.hitori; # Added on 2024-08-11.
   iagno = lib.warn "The ‘gnome.iagno’ was moved to top-level. Please use ‘pkgs.iagno’ directly." pkgs.iagno; # Added on 2024-08-11.
+  lightsoff = lib.warn "The ‘gnome.lightsoff’ was moved to top-level. Please use ‘pkgs.lightsoff’ directly." pkgs.lightsoff; # Added on 2024-08-11.
   nautilus = lib.warn "The ‘gnome.nautilus’ was moved to top-level. Please use ‘pkgs.nautilus’ directly." pkgs.nautilus; # Added on 2024-06-13.
   nautilus-python = lib.warn "The ‘gnome.nautilus-python’ was moved to top-level. Please use ‘pkgs.nautilus-python’ directly." pkgs.nautilus-python; # Added on 2024-06-13.
   polari = lib.warn "The ‘gnome.polari’ was moved to top-level. Please use ‘pkgs.polari’ directly." pkgs.polari; # Added on 2024-08-11.
diff --git a/pkgs/desktops/gnome/games/lightsoff/default.nix b/pkgs/desktops/gnome/games/lightsoff/default.nix
deleted file mode 100644
index 5ff76e1d7a1b..000000000000
--- a/pkgs/desktops/gnome/games/lightsoff/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  vala,
-  pkg-config,
-  gtk3,
-  gnome,
-  adwaita-icon-theme,
-  gdk-pixbuf,
-  librsvg,
-  wrapGAppsHook3,
-  gettext,
-  itstool,
-  clutter,
-  clutter-gtk,
-  libxml2,
-  appstream-glib,
-  meson,
-  ninja,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lightsoff";
-  version = "46.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/lightsoff/${lib.versions.major version}/lightsoff-${version}.tar.xz";
-    hash = "sha256-ZysVMuBkX64C8oN6ltU57c/Uw7pPcuWR3HP+R567i5I=";
-  };
-
-  nativeBuildInputs = [
-    vala
-    pkg-config
-    wrapGAppsHook3
-    itstool
-    gettext
-    appstream-glib
-    libxml2
-    meson
-    ninja
-    python3
-  ];
-
-  buildInputs = [
-    gtk3
-    adwaita-icon-theme
-    gdk-pixbuf
-    librsvg
-    clutter
-    clutter-gtk
-  ];
-
-  postPatch = ''
-    chmod +x build-aux/meson_post_install.py
-    patchShebangs build-aux/meson_post_install.py
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "lightsoff";
-      attrPath = "gnome.lightsoff";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/lightsoff";
-    description = "Puzzle game, where the objective is to turn off all of the tiles on the board";
-    mainProgram = "lightsoff";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2;
-    platforms = platforms.unix;
-  };
-}
