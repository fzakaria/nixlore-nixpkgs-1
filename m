From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/93] tali: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:46 +0000
Message-ID: <333917.patch.1f3f0c2e4b53@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/1f3f0c2e4b53593ca4d778d2b7d2a1fcfb560648
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/ta/tali/package.nix              | 68 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 pkgs/desktops/gnome/games/tali/default.nix    | 71 -------------------
 4 files changed, 70 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/ta/tali/package.nix
 delete mode 100644 pkgs/desktops/gnome/games/tali/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index ba5604106800..e2729d98fdd0 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -474,7 +474,7 @@ in
         pkgs.lightsoff
         quadrapassel
         pkgs.swell-foop
-        tali
+        pkgs.tali
       ] config.environment.gnome.excludePackages;
     })
 
diff --git a/pkgs/by-name/ta/tali/package.nix b/pkgs/by-name/ta/tali/package.nix
new file mode 100644
index 000000000000..8caab35e6c3c
--- /dev/null
+++ b/pkgs/by-name/ta/tali/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gtk3,
+  gnome,
+  adwaita-icon-theme,
+  gdk-pixbuf,
+  librsvg,
+  libgnome-games-support,
+  gettext,
+  itstool,
+  libxml2,
+  wrapGAppsHook3,
+  meson,
+  ninja,
+  python3,
+  desktop-file-utils,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tali";
+  version = "40.9";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/tali/${lib.versions.major version}/tali-${version}.tar.xz";
+    sha256 = "+p7eNm8KcuTKpSGJw6sLEMG1aoDHiFsBZgJVjETc59M=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    python3
+    desktop-file-utils
+    pkg-config
+    adwaita-icon-theme
+    libxml2
+    itstool
+    gettext
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    gdk-pixbuf
+    librsvg
+    libgnome-games-support
+  ];
+
+  postPatch = ''
+    chmod +x build-aux/meson_post_install.py
+    patchShebangs build-aux/meson_post_install.py
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "tali"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/tali";
+    description = "Sort of poker with dice and less money";
+    mainProgram = "tali";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index eef9daa9cbf5..9838e37a7d72 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -80,8 +80,6 @@ in
 
 #### Games
 
-  tali = callPackage ./games/tali { };
-
   quadrapassel = callPackage ./games/quadrapassel { };
 
 #### Misc -- other packages on http://ftp.gnome.org/pub/GNOME/sources/
@@ -177,6 +175,7 @@ in
   simple-scan = lib.warn "The ‘gnome.simple-scan’ was moved to top-level. Please use ‘pkgs.simple-scan’ directly." pkgs.simple-scan; # Added on 2024-06-22.
   sushi = lib.warn "The ‘gnome.sushi’ was moved to top-level. Please use ‘pkgs.sushi’ directly." pkgs.sushi; # Added on 2024-06-22.
   swell-foop = lib.warn "The ‘gnome.swell-foop’ was moved to top-level. Please use ‘pkgs.swell-foop’ directly." pkgs.swell-foop; # Added on 2024-08-11.
+  tali = lib.warn "The ‘gnome.tali’ was moved to top-level. Please use ‘pkgs.tali’ directly." pkgs.tali; # Added on 2024-08-11.
   totem = lib.warn "The ‘gnome.totem’ was moved to top-level. Please use ‘pkgs.totem’ directly." pkgs.totem; # Added on 2024-06-22.
   vinagre = lib.warn "The ‘gnome.vinagre’ was moved to top-level. Please use ‘pkgs.vinagre’ directly." pkgs.vinagre; # Added on 2024-08-11.
   yelp = lib.warn "The ‘gnome.yelp’ was moved to top-level. Please use ‘pkgs.yelp’ directly." pkgs.yelp; # Added on 2024-06-22.
diff --git a/pkgs/desktops/gnome/games/tali/default.nix b/pkgs/desktops/gnome/games/tali/default.nix
deleted file mode 100644
index 301e89482730..000000000000
--- a/pkgs/desktops/gnome/games/tali/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gtk3,
-  gnome,
-  adwaita-icon-theme,
-  gdk-pixbuf,
-  librsvg,
-  libgnome-games-support,
-  gettext,
-  itstool,
-  libxml2,
-  wrapGAppsHook3,
-  meson,
-  ninja,
-  python3,
-  desktop-file-utils,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tali";
-  version = "40.9";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/tali/${lib.versions.major version}/tali-${version}.tar.xz";
-    sha256 = "+p7eNm8KcuTKpSGJw6sLEMG1aoDHiFsBZgJVjETc59M=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    python3
-    desktop-file-utils
-    pkg-config
-    adwaita-icon-theme
-    libxml2
-    itstool
-    gettext
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    gdk-pixbuf
-    librsvg
-    libgnome-games-support
-  ];
-
-  postPatch = ''
-    chmod +x build-aux/meson_post_install.py
-    patchShebangs build-aux/meson_post_install.py
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "tali";
-      attrPath = "gnome.tali";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/tali";
-    description = "Sort of poker with dice and less money";
-    mainProgram = "tali";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-  };
-}
