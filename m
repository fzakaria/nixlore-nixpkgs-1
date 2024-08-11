From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/93] gnome-nibbles: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:28 +0000
Message-ID: <333917.patch.b76db173dfcc@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/b76db173dfccbe78f82bf2c242e1aef83a916254
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/gn/gnome-nibbles/package.nix     | 63 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 .../gnome/games/gnome-nibbles/default.nix     | 66 -------------------
 4 files changed, 65 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-nibbles/package.nix
 delete mode 100644 pkgs/desktops/gnome/games/gnome-nibbles/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index c3acb9b1d5e6..a8da8a507f08 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -464,7 +464,7 @@ in
         pkgs.gnome-klotski
         pkgs.gnome-mahjongg
         pkgs.gnome-mines
-        gnome-nibbles
+        pkgs.gnome-nibbles
         gnome-robots
         gnome-sudoku
         gnome-taquin
diff --git a/pkgs/by-name/gn/gnome-nibbles/package.nix b/pkgs/by-name/gn/gnome-nibbles/package.nix
new file mode 100644
index 000000000000..aba0819d9621
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-nibbles/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gnome,
+  gtk4,
+  wrapGAppsHook4,
+  librsvg,
+  gsound,
+  gettext,
+  itstool,
+  vala,
+  libxml2,
+  libgee,
+  libgnome-games-support_2_0,
+  meson,
+  ninja,
+  desktop-file-utils,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-nibbles";
+  version = "4.0.4";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-nibbles/${lib.versions.majorMinor finalAttrs.version}/gnome-nibbles-${finalAttrs.version}.tar.xz";
+    hash = "sha256-1xKkxpQ78ylWrfuSIvHxQ2mRHlTs67DNYffCWr16Wdo=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    vala
+    pkg-config
+    wrapGAppsHook4
+    gettext
+    itstool
+    libxml2
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    gtk4
+    librsvg
+    gsound
+    libgee
+    libgnome-games-support_2_0
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-nibbles"; };
+  };
+
+  meta = with lib; {
+    description = "Guide a worm around a maze";
+    mainProgram = "gnome-nibbles";
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-nibbles";
+    license = licenses.gpl2Plus;
+    maintainers = teams.gnome.members;
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 3ab409f1e3fb..140d88a490eb 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -80,8 +80,6 @@ in
 
 #### Games
 
-  gnome-nibbles = callPackage ./games/gnome-nibbles { };
-
   gnome-robots = callPackage ./games/gnome-robots { };
 
   gnome-sudoku = callPackage ./games/gnome-sudoku { };
@@ -163,6 +161,7 @@ in
   gnome-mines = lib.warn "The ‘gnome.gnome-mines’ was moved to top-level. Please use ‘pkgs.gnome-mines’ directly." pkgs.gnome-mines; # Added on 2024-08-11.
   gnome-music = lib.warn "The ‘gnome.gnome-music’ was moved to top-level. Please use ‘pkgs.gnome-music’ directly." pkgs.gnome-music; # Added on 2024-08-11.
   gnome-nettool = lib.warn "The ‘gnome.gnome-nettool’ was moved to top-level. Please use ‘pkgs.gnome-nettool’ directly." pkgs.gnome-nettool; # Added on 2024-08-11.
+  gnome-nibbles = lib.warn "The ‘gnome.gnome-nibbles’ was moved to top-level. Please use ‘pkgs.gnome-nibbles’ directly." pkgs.gnome-nibbles; # Added on 2024-08-11.
   gnome-notes = lib.warn "The ‘gnome.gnome-notes’ was moved to top-level. Please use ‘pkgs.gnome-notes’ directly." pkgs.gnome-notes; # Added on 2024-08-11.
   gnome-packagekit = lib.warn "The ‘gnome.gnome-packagekit’ was moved to top-level. Please use ‘pkgs.gnome-packagekit’ directly." pkgs.gnome-packagekit; # Added on 2024-06-22.
   gnome-power-manager = lib.warn "The ‘gnome.gnome-power-manager’ was moved to top-level. Please use ‘pkgs.gnome-power-manager’ directly." pkgs.gnome-power-manager; # Added on 2024-08-11.
diff --git a/pkgs/desktops/gnome/games/gnome-nibbles/default.nix b/pkgs/desktops/gnome/games/gnome-nibbles/default.nix
deleted file mode 100644
index ea33e299a6fd..000000000000
--- a/pkgs/desktops/gnome/games/gnome-nibbles/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gnome,
-  gtk4,
-  wrapGAppsHook4,
-  librsvg,
-  gsound,
-  gettext,
-  itstool,
-  vala,
-  libxml2,
-  libgee,
-  libgnome-games-support_2_0,
-  meson,
-  ninja,
-  desktop-file-utils,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnome-nibbles";
-  version = "4.0.4";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-nibbles/${lib.versions.majorMinor finalAttrs.version}/gnome-nibbles-${finalAttrs.version}.tar.xz";
-    hash = "sha256-1xKkxpQ78ylWrfuSIvHxQ2mRHlTs67DNYffCWr16Wdo=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    vala
-    pkg-config
-    wrapGAppsHook4
-    gettext
-    itstool
-    libxml2
-    desktop-file-utils
-  ];
-
-  buildInputs = [
-    gtk4
-    librsvg
-    gsound
-    libgee
-    libgnome-games-support_2_0
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-nibbles";
-      attrPath = "gnome.gnome-nibbles";
-    };
-  };
-
-  meta = with lib; {
-    description = "Guide a worm around a maze";
-    mainProgram = "gnome-nibbles";
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-nibbles";
-    license = licenses.gpl2Plus;
-    maintainers = teams.gnome.members;
-    platforms = platforms.linux;
-  };
-})
