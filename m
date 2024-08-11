From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/93] gnome-mines: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:26 +0000
Message-ID: <333917.patch.38115466395a@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/38115466395a739e39a57a15f7574947e18e284c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/gn/gnome-mines/package.nix       | 70 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 .../gnome/games/gnome-mines/default.nix       | 73 -------------------
 4 files changed, 72 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-mines/package.nix
 delete mode 100644 pkgs/desktops/gnome/games/gnome-mines/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 43d990068c73..c3acb9b1d5e6 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -463,7 +463,7 @@ in
         pkgs.gnome-chess
         pkgs.gnome-klotski
         pkgs.gnome-mahjongg
-        gnome-mines
+        pkgs.gnome-mines
         gnome-nibbles
         gnome-robots
         gnome-sudoku
diff --git a/pkgs/by-name/gn/gnome-mines/package.nix b/pkgs/by-name/gn/gnome-mines/package.nix
new file mode 100644
index 000000000000..a1b6bc46f32c
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-mines/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  vala,
+  pkg-config,
+  gnome,
+  adwaita-icon-theme,
+  gtk3,
+  wrapGAppsHook3,
+  librsvg,
+  gettext,
+  itstool,
+  python3,
+  libxml2,
+  libgnome-games-support,
+  libgee,
+  desktop-file-utils,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-mines";
+  version = "40.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-mines/${lib.versions.major version}/gnome-mines-${version}.tar.xz";
+    sha256 = "NQLps/ccs7LnEcDmAZGH/rzCvKh349RW3KtwD3vjEnI=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    vala
+    pkg-config
+    gettext
+    itstool
+    python3
+    libxml2
+    wrapGAppsHook3
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    gtk3
+    librsvg
+    adwaita-icon-theme
+    libgnome-games-support
+    libgee
+  ];
+
+  postPatch = ''
+    chmod +x build-aux/meson_post_install.py
+    patchShebangs build-aux/meson_post_install.py
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-mines"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-mines";
+    description = "Clear hidden mines from a minefield";
+    mainProgram = "gnome-mines";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl3;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 76bee393d770..3ab409f1e3fb 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -80,8 +80,6 @@ in
 
 #### Games
 
-  gnome-mines = callPackage ./games/gnome-mines { };
-
   gnome-nibbles = callPackage ./games/gnome-nibbles { };
 
   gnome-robots = callPackage ./games/gnome-robots { };
@@ -162,6 +160,7 @@ in
   gnome-logs = lib.warn "The ‘gnome.gnome-logs’ was moved to top-level. Please use ‘pkgs.gnome-logs’ directly." pkgs.gnome-logs; # Added on 2024-08-11.
   gnome-mahjongg = lib.warn "The ‘gnome.gnome-mahjongg’ was moved to top-level. Please use ‘pkgs.gnome-mahjongg’ directly." pkgs.gnome-mahjongg; # Added on 2024-08-11.
   gnome-maps = lib.warn "The ‘gnome.gnome-maps’ was moved to top-level. Please use ‘pkgs.gnome-maps’ directly." pkgs.gnome-maps; # Added on 2024-08-11.
+  gnome-mines = lib.warn "The ‘gnome.gnome-mines’ was moved to top-level. Please use ‘pkgs.gnome-mines’ directly." pkgs.gnome-mines; # Added on 2024-08-11.
   gnome-music = lib.warn "The ‘gnome.gnome-music’ was moved to top-level. Please use ‘pkgs.gnome-music’ directly." pkgs.gnome-music; # Added on 2024-08-11.
   gnome-nettool = lib.warn "The ‘gnome.gnome-nettool’ was moved to top-level. Please use ‘pkgs.gnome-nettool’ directly." pkgs.gnome-nettool; # Added on 2024-08-11.
   gnome-notes = lib.warn "The ‘gnome.gnome-notes’ was moved to top-level. Please use ‘pkgs.gnome-notes’ directly." pkgs.gnome-notes; # Added on 2024-08-11.
diff --git a/pkgs/desktops/gnome/games/gnome-mines/default.nix b/pkgs/desktops/gnome/games/gnome-mines/default.nix
deleted file mode 100644
index 30d418f64bf8..000000000000
--- a/pkgs/desktops/gnome/games/gnome-mines/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  vala,
-  pkg-config,
-  gnome,
-  adwaita-icon-theme,
-  gtk3,
-  wrapGAppsHook3,
-  librsvg,
-  gettext,
-  itstool,
-  python3,
-  libxml2,
-  libgnome-games-support,
-  libgee,
-  desktop-file-utils,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-mines";
-  version = "40.1";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-mines/${lib.versions.major version}/gnome-mines-${version}.tar.xz";
-    sha256 = "NQLps/ccs7LnEcDmAZGH/rzCvKh349RW3KtwD3vjEnI=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    vala
-    pkg-config
-    gettext
-    itstool
-    python3
-    libxml2
-    wrapGAppsHook3
-    desktop-file-utils
-  ];
-
-  buildInputs = [
-    gtk3
-    librsvg
-    adwaita-icon-theme
-    libgnome-games-support
-    libgee
-  ];
-
-  postPatch = ''
-    chmod +x build-aux/meson_post_install.py
-    patchShebangs build-aux/meson_post_install.py
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-mines";
-      attrPath = "gnome.gnome-mines";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-mines";
-    description = "Clear hidden mines from a minefield";
-    mainProgram = "gnome-mines";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl3;
-    platforms = platforms.unix;
-  };
-}
