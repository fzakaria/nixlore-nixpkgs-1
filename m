From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/93] aisleriot: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:12 +0000
Message-ID: <333917.patch.659c2ac87ead@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/659c2ac87ead9e08cb2517f9e32b2b1b8b3c7a73
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/ai/aisleriot/package.nix         | 71 +++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 .../gnome/games/aisleriot/default.nix         | 71 -------------------
 4 files changed, 73 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/ai/aisleriot/package.nix
 delete mode 100644 pkgs/desktops/gnome/games/aisleriot/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index cf54adc1a24c..423f3bfe9f07 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -455,7 +455,7 @@ in
 
     (lib.mkIf serviceCfg.games.enable {
       environment.systemPackages = with pkgs.gnome; utils.removePackagesByName [
-        aisleriot
+        pkgs.aisleriot
         atomix
         five-or-more
         four-in-a-row
diff --git a/pkgs/by-name/ai/aisleriot/package.nix b/pkgs/by-name/ai/aisleriot/package.nix
new file mode 100644
index 000000000000..8f9d2bee5c92
--- /dev/null
+++ b/pkgs/by-name/ai/aisleriot/package.nix
@@ -0,0 +1,71 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gitUpdater,
+  pkg-config,
+  itstool,
+  gtk3,
+  wrapGAppsHook3,
+  meson,
+  librsvg,
+  libxml2,
+  desktop-file-utils,
+  guile,
+  libcanberra-gtk3,
+  ninja,
+  yelp-tools,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "aisleriot";
+  version = "3.22.33";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "aisleriot";
+    rev = finalAttrs.version;
+    sha256 = "sha256-HylhDBgkAJrrs/r42v3aDNR8mBJaqnJHyY7T3QW1eWg=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    meson
+    ninja
+    pkg-config
+    itstool
+    libxml2
+    desktop-file-utils
+    yelp-tools
+  ];
+
+  buildInputs = [
+    gtk3
+    librsvg
+    guile
+    libcanberra-gtk3
+  ];
+
+  prePatch = ''
+    patchShebangs cards/meson_svgz.sh
+    patchShebangs data/meson_desktopfile.py
+    patchShebangs data/icons/meson_updateiconcache.py
+    patchShebangs src/lib/meson_compileschemas.py
+  '';
+
+  mesonFlags = [ "-Dtheme_kde=false" ];
+
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/aisleriot";
+    description = "Collection of patience games written in guile scheme";
+    mainProgram = "sol";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 5f31400cd219..d6f9df10ef8d 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -80,8 +80,6 @@ in
 
 #### Games
 
-  aisleriot = callPackage ./games/aisleriot { };
-
   atomix = callPackage ./games/atomix { };
 
   five-or-more = callPackage ./games/five-or-more { };
@@ -141,6 +139,7 @@ in
 
   accerciser = lib.warn "The ‘gnome.accerciser’ was moved to top-level. Please use ‘pkgs.accerciser’ directly." pkgs.accerciser; # Added on 2024-06-22.
   adwaita-icon-theme = lib.warn "The ‘gnome.adwaita-icon-theme’ was moved to top-level. Please use ‘pkgs.adwaita-icon-theme’ directly." pkgs.adwaita-icon-theme; # Added on 2024-06-22.
+  aisleriot = lib.warn "The ‘gnome.aisleriot’ was moved to top-level. Please use ‘pkgs.aisleriot’ directly." pkgs.aisleriot; # Added on 2024-08-11.
   baobab = lib.warn "The ‘gnome.baobab’ was moved to top-level. Please use ‘pkgs.baobab’ directly." pkgs.baobab; # Added on 2024-06-22.
   cheese = lib.warn "The ‘gnome.cheese’ was moved to top-level. Please use ‘pkgs.cheese’ directly." pkgs.cheese; # Added on 2024-06-22.
   dconf-editor = lib.warn "The ‘gnome.dconf-editor’ was moved to top-level. Please use ‘pkgs.dconf-editor’ directly." pkgs.dconf-editor; # Added on 2024-06-22.
diff --git a/pkgs/desktops/gnome/games/aisleriot/default.nix b/pkgs/desktops/gnome/games/aisleriot/default.nix
deleted file mode 100644
index 8f9d2bee5c92..000000000000
--- a/pkgs/desktops/gnome/games/aisleriot/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gitUpdater,
-  pkg-config,
-  itstool,
-  gtk3,
-  wrapGAppsHook3,
-  meson,
-  librsvg,
-  libxml2,
-  desktop-file-utils,
-  guile,
-  libcanberra-gtk3,
-  ninja,
-  yelp-tools,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "aisleriot";
-  version = "3.22.33";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "aisleriot";
-    rev = finalAttrs.version;
-    sha256 = "sha256-HylhDBgkAJrrs/r42v3aDNR8mBJaqnJHyY7T3QW1eWg=";
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    meson
-    ninja
-    pkg-config
-    itstool
-    libxml2
-    desktop-file-utils
-    yelp-tools
-  ];
-
-  buildInputs = [
-    gtk3
-    librsvg
-    guile
-    libcanberra-gtk3
-  ];
-
-  prePatch = ''
-    patchShebangs cards/meson_svgz.sh
-    patchShebangs data/meson_desktopfile.py
-    patchShebangs data/icons/meson_updateiconcache.py
-    patchShebangs src/lib/meson_compileschemas.py
-  '';
-
-  mesonFlags = [ "-Dtheme_kde=false" ];
-
-  passthru = {
-    updateScript = gitUpdater { };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/aisleriot";
-    description = "Collection of patience games written in guile scheme";
-    mainProgram = "sol";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-  };
-})
