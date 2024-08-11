From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/93] gnome-notes: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:13:49 +0000
Message-ID: <333917.patch.c809e050bb98@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/c809e050bb98793669896452b81c42752ab7fa32
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-notes/package.nix       | 96 ++++++++++++++++++
 .../gnome/apps/gnome-notes/default.nix        | 99 -------------------
 pkgs/desktops/gnome/default.nix               |  3 +-
 3 files changed, 97 insertions(+), 101 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-notes/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/gnome-notes/default.nix

diff --git a/pkgs/by-name/gn/gnome-notes/package.nix b/pkgs/by-name/gn/gnome-notes/package.nix
new file mode 100644
index 000000000000..278a84349abb
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-notes/package.nix
@@ -0,0 +1,96 @@
+{
+  stdenv,
+  lib,
+  meson,
+  ninja,
+  gettext,
+  fetchurl,
+  fetchpatch,
+  pkg-config,
+  wrapGAppsHook3,
+  itstool,
+  desktop-file-utils,
+  python3,
+  glib,
+  gtk3,
+  evolution-data-server,
+  gnome-online-accounts,
+  json-glib,
+  libuuid,
+  curl,
+  libhandy,
+  webkitgtk,
+  gnome,
+  adwaita-icon-theme,
+  libxml2,
+  gsettings-desktop-schemas,
+  tracker,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-notes";
+  version = "40.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/bijiben/${lib.versions.major version}/bijiben-${version}.tar.xz";
+    sha256 = "1gvvb2klkzbmyzwkjgmscdiqcl8lyz9b0rxb4igjz079csq6z805";
+  };
+
+  patches = [
+    # Fix build with meson 0.61
+    # data/appdata/meson.build:3:5: ERROR: Function does not take positional arguments.
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gnome-notes/-/commit/994af76ce5144062d55d141129bf6bf5fab002ee.patch";
+      sha256 = "sha256-z7dPOLZzaqvdqUIDy6+V3dKossRbG0EDjBu2oJCF6b4=";
+    })
+  ];
+
+  doCheck = true;
+
+  postPatch = ''
+    chmod +x build-aux/meson_post_install.py
+    patchShebangs build-aux/meson_post_install.py
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gettext
+    itstool
+    libxml2
+    desktop-file-utils
+    python3
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    json-glib
+    libuuid
+    curl
+    libhandy
+    webkitgtk
+    tracker
+    gnome-online-accounts
+    gsettings-desktop-schemas
+    evolution-data-server
+    adwaita-icon-theme
+  ];
+
+  mesonFlags = [ "-Dupdate_mimedb=false" ];
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "bijiben"; };
+  };
+
+  meta = with lib; {
+    description = "Note editor designed to remain simple to use";
+    mainProgram = "bijiben";
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-notes";
+    license = licenses.gpl3;
+    maintainers = teams.gnome.members;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/apps/gnome-notes/default.nix b/pkgs/desktops/gnome/apps/gnome-notes/default.nix
deleted file mode 100644
index 80c94c76afd3..000000000000
--- a/pkgs/desktops/gnome/apps/gnome-notes/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{
-  stdenv,
-  lib,
-  meson,
-  ninja,
-  gettext,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  wrapGAppsHook3,
-  itstool,
-  desktop-file-utils,
-  python3,
-  glib,
-  gtk3,
-  evolution-data-server,
-  gnome-online-accounts,
-  json-glib,
-  libuuid,
-  curl,
-  libhandy,
-  webkitgtk,
-  gnome,
-  adwaita-icon-theme,
-  libxml2,
-  gsettings-desktop-schemas,
-  tracker,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-notes";
-  version = "40.1";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/bijiben/${lib.versions.major version}/bijiben-${version}.tar.xz";
-    sha256 = "1gvvb2klkzbmyzwkjgmscdiqcl8lyz9b0rxb4igjz079csq6z805";
-  };
-
-  patches = [
-    # Fix build with meson 0.61
-    # data/appdata/meson.build:3:5: ERROR: Function does not take positional arguments.
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gnome-notes/-/commit/994af76ce5144062d55d141129bf6bf5fab002ee.patch";
-      sha256 = "sha256-z7dPOLZzaqvdqUIDy6+V3dKossRbG0EDjBu2oJCF6b4=";
-    })
-  ];
-
-  doCheck = true;
-
-  postPatch = ''
-    chmod +x build-aux/meson_post_install.py
-    patchShebangs build-aux/meson_post_install.py
-  '';
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gettext
-    itstool
-    libxml2
-    desktop-file-utils
-    python3
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    json-glib
-    libuuid
-    curl
-    libhandy
-    webkitgtk
-    tracker
-    gnome-online-accounts
-    gsettings-desktop-schemas
-    evolution-data-server
-    adwaita-icon-theme
-  ];
-
-  mesonFlags = [ "-Dupdate_mimedb=false" ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "bijiben";
-      attrPath = "gnome.gnome-notes";
-    };
-  };
-
-  meta = with lib; {
-    description = "Note editor designed to remain simple to use";
-    mainProgram = "bijiben";
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-notes";
-    license = licenses.gpl3;
-    maintainers = teams.gnome.members;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index d9b983e4fbe5..3064a8fd1663 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -90,8 +90,6 @@ in
 
 #### Apps (http://ftp.acc.umu.se/pub/GNOME/apps/)
 
-  gnome-notes = callPackage ./apps/gnome-notes { };
-
   gnome-power-manager = callPackage ./apps/gnome-power-manager { };
 
   gnome-sound-recorder = callPackage ./apps/gnome-sound-recorder { };
@@ -192,6 +190,7 @@ in
   gnome-maps = lib.warn "The ‘gnome.gnome-maps’ was moved to top-level. Please use ‘pkgs.gnome-maps’ directly." pkgs.gnome-maps; # Added on 2024-08-11.
   gnome-music = lib.warn "The ‘gnome.gnome-music’ was moved to top-level. Please use ‘pkgs.gnome-music’ directly." pkgs.gnome-music; # Added on 2024-08-11.
   gnome-nettool = lib.warn "The ‘gnome.gnome-nettool’ was moved to top-level. Please use ‘pkgs.gnome-nettool’ directly." pkgs.gnome-nettool; # Added on 2024-08-11.
+  gnome-notes = lib.warn "The ‘gnome.gnome-notes’ was moved to top-level. Please use ‘pkgs.gnome-notes’ directly." pkgs.gnome-notes; # Added on 2024-08-11.
   gnome-packagekit = lib.warn "The ‘gnome.gnome-packagekit’ was moved to top-level. Please use ‘pkgs.gnome-packagekit’ directly." pkgs.gnome-packagekit; # Added on 2024-06-22.
   gnome-screenshot = lib.warn "The ‘gnome.gnome-screenshot’ was moved to top-level. Please use ‘pkgs.gnome-screenshot’ directly." pkgs.gnome-screenshot; # Added on 2024-06-22.
   gnome-system-monitor = lib.warn "The ‘gnome.gnome-system-monitor’ was moved to top-level. Please use ‘pkgs.gnome-system-monitor’ directly." pkgs.gnome-system-monitor; # Added on 2024-06-22.
