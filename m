From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/93] gnome-chess: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:20 +0000
Message-ID: <333917.patch.fa58a27b3532@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/fa58a27b35321608a576260953fd4750f53ba376
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/gn/gnome-chess/package.nix       | 65 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 .../gnome/games/gnome-chess/default.nix       | 68 -------------------
 4 files changed, 67 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-chess/package.nix
 delete mode 100644 pkgs/desktops/gnome/games/gnome-chess/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 775244cd6e9a..e30ee1257148 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -460,7 +460,7 @@ in
         pkgs.five-or-more
         pkgs.four-in-a-row
         pkgs.gnome-2048
-        gnome-chess
+        pkgs.gnome-chess
         gnome-klotski
         gnome-mahjongg
         gnome-mines
diff --git a/pkgs/by-name/gn/gnome-chess/package.nix b/pkgs/by-name/gn/gnome-chess/package.nix
new file mode 100644
index 000000000000..99acc2afb326
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-chess/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  vala,
+  pkg-config,
+  desktop-file-utils,
+  wrapGAppsHook4,
+  gobject-introspection,
+  gettext,
+  itstool,
+  libxml2,
+  gnome,
+  glib,
+  gtk4,
+  libadwaita,
+  librsvg,
+  pango,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-chess";
+  version = "46.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-chess/${lib.versions.major version}/gnome-chess-${version}.tar.xz";
+    hash = "sha256-oryQ4KdUMSxXibkZi0knMDd1tiWDqOlnbSxqlztG/ec=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    vala
+    pkg-config
+    gettext
+    itstool
+    libxml2
+    desktop-file-utils
+    wrapGAppsHook4
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    librsvg
+    pango
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-chess"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-chess";
+    description = "Play the classic two-player boardgame of chess";
+    mainProgram = "gnome-chess";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index efe5c465a459..a53b64279b97 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -80,8 +80,6 @@ in
 
 #### Games
 
-  gnome-chess = callPackage ./games/gnome-chess { };
-
   gnome-klotski = callPackage ./games/gnome-klotski { };
 
   gnome-mahjongg = callPackage ./games/gnome-mahjongg { };
@@ -153,6 +151,7 @@ in
   gnome-backgrounds = lib.warn "The ‘gnome.gnome-backgrounds’ was moved to top-level. Please use ‘pkgs.gnome-backgrounds’ directly." pkgs.gnome-backgrounds; # Added on 2024-08-11.
   gnome-boxes = lib.warn "The ‘gnome.gnome-boxes’ was moved to top-level. Please use ‘pkgs.gnome-boxes’ directly." pkgs.gnome-boxes; # Added on 2024-08-11.
   gnome-characters = lib.warn "The ‘gnome.gnome-characters’ was moved to top-level. Please use ‘pkgs.gnome-characters’ directly." pkgs.gnome-characters; # Added on 2024-08-11.
+  gnome-chess = lib.warn "The ‘gnome.gnome-chess’ was moved to top-level. Please use ‘pkgs.gnome-chess’ directly." pkgs.gnome-chess; # Added on 2024-08-11.
   gnome-clocks = lib.warn "The ‘gnome.gnome-clocks’ was moved to top-level. Please use ‘pkgs.gnome-clocks’ directly." pkgs.gnome-clocks; # Added on 2024-08-11.
   gnome-color-manager = lib.warn "The ‘gnome.gnome-color-manager’ was moved to top-level. Please use ‘pkgs.gnome-color-manager’ directly." pkgs.gnome-color-manager; # Added on 2024-08-11.
   gnome-common = lib.warn "The ‘gnome.gnome-common’ was moved to top-level. Please use ‘pkgs.gnome-common’ directly." pkgs.gnome-common; # Added on 2024-06-22.
diff --git a/pkgs/desktops/gnome/games/gnome-chess/default.nix b/pkgs/desktops/gnome/games/gnome-chess/default.nix
deleted file mode 100644
index 8ed5426d9e77..000000000000
--- a/pkgs/desktops/gnome/games/gnome-chess/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  vala,
-  pkg-config,
-  desktop-file-utils,
-  wrapGAppsHook4,
-  gobject-introspection,
-  gettext,
-  itstool,
-  libxml2,
-  gnome,
-  glib,
-  gtk4,
-  libadwaita,
-  librsvg,
-  pango,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-chess";
-  version = "46.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-chess/${lib.versions.major version}/gnome-chess-${version}.tar.xz";
-    hash = "sha256-oryQ4KdUMSxXibkZi0knMDd1tiWDqOlnbSxqlztG/ec=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    vala
-    pkg-config
-    gettext
-    itstool
-    libxml2
-    desktop-file-utils
-    wrapGAppsHook4
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    glib
-    gtk4
-    libadwaita
-    librsvg
-    pango
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-chess";
-      attrPath = "gnome.gnome-chess";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-chess";
-    description = "Play the classic two-player boardgame of chess";
-    mainProgram = "gnome-chess";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-  };
-}
