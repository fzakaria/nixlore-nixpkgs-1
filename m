From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/93] gnome-sudoku: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:32 +0000
Message-ID: <333917.patch.d988332cd44c@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/d988332cd44ca1cdb0914204dbff26188d880b04
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/gn/gnome-sudoku/package.nix      | 65 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 .../gnome/games/gnome-sudoku/default.nix      | 68 -------------------
 4 files changed, 67 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-sudoku/package.nix
 delete mode 100644 pkgs/desktops/gnome/games/gnome-sudoku/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index e5db04ea9aac..5375fe0eda8e 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -466,7 +466,7 @@ in
         pkgs.gnome-mines
         pkgs.gnome-nibbles
         pkgs.gnome-robots
-        gnome-sudoku
+        pkgs.gnome-sudoku
         gnome-taquin
         gnome-tetravex
         hitori
diff --git a/pkgs/by-name/gn/gnome-sudoku/package.nix b/pkgs/by-name/gn/gnome-sudoku/package.nix
new file mode 100644
index 000000000000..8e45b5e155ff
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-sudoku/package.nix
@@ -0,0 +1,65 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  ninja,
+  vala,
+  pkg-config,
+  gobject-introspection,
+  gettext,
+  gtk4,
+  gnome,
+  wrapGAppsHook4,
+  libadwaita,
+  libgee,
+  json-glib,
+  qqwing,
+  itstool,
+  libxml2,
+  desktop-file-utils,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-sudoku";
+  version = "46.4";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-sudoku/${lib.versions.major version}/gnome-sudoku-${version}.tar.xz";
+    hash = "sha256-SmsMRQbolRIlOxyZO3P2QOjv2awfHrUqAkgZCHYjpKI=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    vala
+    pkg-config
+    gobject-introspection
+    gettext
+    itstool
+    libxml2
+    desktop-file-utils
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    libgee
+    json-glib
+    qqwing
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-sudoku"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-sudoku";
+    description = "Test your logic skills in this number grid puzzle";
+    mainProgram = "gnome-sudoku";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 86d8c41a723d..d27834cc2183 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -80,8 +80,6 @@ in
 
 #### Games
 
-  gnome-sudoku = callPackage ./games/gnome-sudoku { };
-
   gnome-taquin = callPackage ./games/gnome-taquin { };
 
   gnome-tetravex = callPackage ./games/gnome-tetravex { };
@@ -168,6 +166,7 @@ in
   gnome-screenshot = lib.warn "The ‘gnome.gnome-screenshot’ was moved to top-level. Please use ‘pkgs.gnome-screenshot’ directly." pkgs.gnome-screenshot; # Added on 2024-06-22.
   gnome-software = lib.warn "The ‘gnome.gnome-software’ was moved to top-level. Please use ‘pkgs.gnome-software’ directly." pkgs.gnome-software; # Added on 2024-08-11.
   gnome-sound-recorder = lib.warn "The ‘gnome.gnome-sound-recorder’ was moved to top-level. Please use ‘pkgs.gnome-sound-recorder’ directly." pkgs.gnome-sound-recorder; # Added on 2024-08-11.
+  gnome-sudoku = lib.warn "The ‘gnome.gnome-sudoku’ was moved to top-level. Please use ‘pkgs.gnome-sudoku’ directly." pkgs.gnome-sudoku; # Added on 2024-08-11.
   gnome-system-monitor = lib.warn "The ‘gnome.gnome-system-monitor’ was moved to top-level. Please use ‘pkgs.gnome-system-monitor’ directly." pkgs.gnome-system-monitor; # Added on 2024-06-22.
   gnome-terminal = lib.warn "The ‘gnome.gnome-terminal’ was moved to top-level. Please use ‘pkgs.gnome-terminal’ directly." pkgs.gnome-terminal; # Added on 2024-06-13.
   gnome-themes-extra = lib.warn "The ‘gnome.gnome-themes-extra’ was moved to top-level. Please use ‘pkgs.gnome-themes-extra’ directly." pkgs.gnome-themes-extra; # Added on 2024-06-22.
diff --git a/pkgs/desktops/gnome/games/gnome-sudoku/default.nix b/pkgs/desktops/gnome/games/gnome-sudoku/default.nix
deleted file mode 100644
index 1dcb1f6d5733..000000000000
--- a/pkgs/desktops/gnome/games/gnome-sudoku/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  meson,
-  ninja,
-  vala,
-  pkg-config,
-  gobject-introspection,
-  gettext,
-  gtk4,
-  gnome,
-  wrapGAppsHook4,
-  libadwaita,
-  libgee,
-  json-glib,
-  qqwing,
-  itstool,
-  libxml2,
-  desktop-file-utils,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-sudoku";
-  version = "46.4";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-sudoku/${lib.versions.major version}/gnome-sudoku-${version}.tar.xz";
-    hash = "sha256-SmsMRQbolRIlOxyZO3P2QOjv2awfHrUqAkgZCHYjpKI=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    vala
-    pkg-config
-    gobject-introspection
-    gettext
-    itstool
-    libxml2
-    desktop-file-utils
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    gtk4
-    libadwaita
-    libgee
-    json-glib
-    qqwing
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-sudoku";
-      attrPath = "gnome.gnome-sudoku";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-sudoku";
-    description = "Test your logic skills in this number grid puzzle";
-    mainProgram = "gnome-sudoku";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-  };
-}
