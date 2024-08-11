From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/93] swell-foop: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:44 +0000
Message-ID: <333917.patch.077dd2b94ca4@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/077dd2b94ca428c15cdbc9e1687748d183194618
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/sw/swell-foop/package.nix        | 65 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 .../gnome/games/swell-foop/default.nix        | 68 -------------------
 4 files changed, 67 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/sw/swell-foop/package.nix
 delete mode 100644 pkgs/desktops/gnome/games/swell-foop/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 9c37d774a031..ba5604106800 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -473,7 +473,7 @@ in
         pkgs.iagno
         pkgs.lightsoff
         quadrapassel
-        swell-foop
+        pkgs.swell-foop
         tali
       ] config.environment.gnome.excludePackages;
     })
diff --git a/pkgs/by-name/sw/swell-foop/package.nix b/pkgs/by-name/sw/swell-foop/package.nix
new file mode 100644
index 000000000000..85d6290e9354
--- /dev/null
+++ b/pkgs/by-name/sw/swell-foop/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  glib,
+  gtk4,
+  libgee,
+  libgnome-games-support_2_0,
+  pango,
+  gnome,
+  desktop-file-utils,
+  gettext,
+  itstool,
+  libxml2,
+  wrapGAppsHook4,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "swell-foop";
+  version = "46.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/swell-foop/${lib.versions.major version}/swell-foop-${version}.tar.xz";
+    hash = "sha256-BvireAfXHOyUi4aDcfR/ut7vzLXDV+E9HvPISBiR/KM=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    vala
+    pkg-config
+    wrapGAppsHook4
+    python3
+    itstool
+    gettext
+    libxml2
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libgee
+    libgnome-games-support_2_0
+    pango
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "swell-foop"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/swell-foop";
+    description = "Puzzle game, previously known as Same GNOME";
+    mainProgram = "swell-foop";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 5ac13f124396..eef9daa9cbf5 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -80,8 +80,6 @@ in
 
 #### Games
 
-  swell-foop = callPackage ./games/swell-foop { };
-
   tali = callPackage ./games/tali { };
 
   quadrapassel = callPackage ./games/quadrapassel { };
@@ -178,6 +176,7 @@ in
   seahorse = lib.warn "The ‘gnome.seahorse’ was moved to top-level. Please use ‘pkgs.seahorse’ directly." pkgs.seahorse; # Added on 2024-06-22.
   simple-scan = lib.warn "The ‘gnome.simple-scan’ was moved to top-level. Please use ‘pkgs.simple-scan’ directly." pkgs.simple-scan; # Added on 2024-06-22.
   sushi = lib.warn "The ‘gnome.sushi’ was moved to top-level. Please use ‘pkgs.sushi’ directly." pkgs.sushi; # Added on 2024-06-22.
+  swell-foop = lib.warn "The ‘gnome.swell-foop’ was moved to top-level. Please use ‘pkgs.swell-foop’ directly." pkgs.swell-foop; # Added on 2024-08-11.
   totem = lib.warn "The ‘gnome.totem’ was moved to top-level. Please use ‘pkgs.totem’ directly." pkgs.totem; # Added on 2024-06-22.
   vinagre = lib.warn "The ‘gnome.vinagre’ was moved to top-level. Please use ‘pkgs.vinagre’ directly." pkgs.vinagre; # Added on 2024-08-11.
   yelp = lib.warn "The ‘gnome.yelp’ was moved to top-level. Please use ‘pkgs.yelp’ directly." pkgs.yelp; # Added on 2024-06-22.
diff --git a/pkgs/desktops/gnome/games/swell-foop/default.nix b/pkgs/desktops/gnome/games/swell-foop/default.nix
deleted file mode 100644
index 97b2bc07b8a0..000000000000
--- a/pkgs/desktops/gnome/games/swell-foop/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  vala,
-  glib,
-  gtk4,
-  libgee,
-  libgnome-games-support_2_0,
-  pango,
-  gnome,
-  desktop-file-utils,
-  gettext,
-  itstool,
-  libxml2,
-  wrapGAppsHook4,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "swell-foop";
-  version = "46.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/swell-foop/${lib.versions.major version}/swell-foop-${version}.tar.xz";
-    hash = "sha256-BvireAfXHOyUi4aDcfR/ut7vzLXDV+E9HvPISBiR/KM=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    vala
-    pkg-config
-    wrapGAppsHook4
-    python3
-    itstool
-    gettext
-    libxml2
-    desktop-file-utils
-  ];
-
-  buildInputs = [
-    glib
-    gtk4
-    libgee
-    libgnome-games-support_2_0
-    pango
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "swell-foop";
-      attrPath = "gnome.swell-foop";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/swell-foop";
-    description = "Puzzle game, previously known as Same GNOME";
-    mainProgram = "swell-foop";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-}
