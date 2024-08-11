From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/93] iagno: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:40 +0000
Message-ID: <333917.patch.31a54e038cd8@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/31a54e038cd86ea779e9fb094f5462f10ffb4172
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/ia/iagno/package.nix             | 78 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 pkgs/desktops/gnome/games/iagno/default.nix   | 81 -------------------
 4 files changed, 80 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/ia/iagno/package.nix
 delete mode 100644 pkgs/desktops/gnome/games/iagno/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index dd0afa2b42c3..211ebd5fd7d1 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -470,7 +470,7 @@ in
         pkgs.gnome-taquin
         pkgs.gnome-tetravex
         pkgs.hitori
-        iagno
+        pkgs.iagno
         lightsoff
         quadrapassel
         swell-foop
diff --git a/pkgs/by-name/ia/iagno/package.nix b/pkgs/by-name/ia/iagno/package.nix
new file mode 100644
index 000000000000..f5fa71b094b9
--- /dev/null
+++ b/pkgs/by-name/ia/iagno/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  pkg-config,
+  gtk3,
+  gnome,
+  adwaita-icon-theme,
+  gdk-pixbuf,
+  librsvg,
+  wrapGAppsHook3,
+  itstool,
+  gsound,
+  libxml2,
+  meson,
+  ninja,
+  python3,
+  vala,
+  desktop-file-utils,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "iagno";
+  version = "3.38.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/iagno/${lib.versions.majorMinor version}/iagno-${version}.tar.xz";
+    sha256 = "097dw1l92l73xah9l56ka5mi3dvx48ffpiv33ni5i5rqw0ng7fc4";
+  };
+
+  patches = [
+    # Fix build with recent Vala.
+    # https://gitlab.gnome.org/GNOME/dconf-editor/-/merge_requests/15
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/iagno/-/commit/e8a0aeec350ea80349582142c0e8e3cd3f1bce38.patch";
+      sha256 = "OO1x0Yx56UFzHTBsPAMYAjnJHlnTjdO1Vk7q6XU8wKQ=";
+    })
+    # https://gitlab.gnome.org/GNOME/dconf-editor/-/merge_requests/13
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/iagno/-/commit/508c0f94e5f182e50ff61be6e04f72574dee97cb.patch";
+      sha256 = "U7djuMhb1XJaKAPyogQjaunOkbBK24r25YD7BgH05P4=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    python3
+    vala
+    desktop-file-utils
+    pkg-config
+    wrapGAppsHook3
+    itstool
+    libxml2
+  ];
+
+  buildInputs = [
+    gtk3
+    adwaita-icon-theme
+    gdk-pixbuf
+    librsvg
+    gsound
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "iagno"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/iagno";
+    description = "Computer version of the game Reversi, more popularly called Othello";
+    mainProgram = "iagno";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 0202864a1683..7c8c0e8a4d95 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -80,8 +80,6 @@ in
 
 #### Games
 
-  iagno = callPackage ./games/iagno { };
-
   lightsoff = callPackage ./games/lightsoff { };
 
   swell-foop = callPackage ./games/swell-foop { };
@@ -172,6 +170,7 @@ in
   gpaste = lib.warn "The ‘gnome.gpaste’ was moved to top-level. Please use ‘pkgs.gpaste’ directly." pkgs.gpaste; # Added on 2024-06-22.
   gucharmap = lib.warn "The ‘gnome.gucharmap’ was moved to top-level. Please use ‘pkgs.gucharmap’ directly." pkgs.gucharmap; # Added on 2024-06-22.
   hitori = lib.warn "The ‘gnome.hitori’ was moved to top-level. Please use ‘pkgs.hitori’ directly." pkgs.hitori; # Added on 2024-08-11.
+  iagno = lib.warn "The ‘gnome.iagno’ was moved to top-level. Please use ‘pkgs.iagno’ directly." pkgs.iagno; # Added on 2024-08-11.
   nautilus = lib.warn "The ‘gnome.nautilus’ was moved to top-level. Please use ‘pkgs.nautilus’ directly." pkgs.nautilus; # Added on 2024-06-13.
   nautilus-python = lib.warn "The ‘gnome.nautilus-python’ was moved to top-level. Please use ‘pkgs.nautilus-python’ directly." pkgs.nautilus-python; # Added on 2024-06-13.
   polari = lib.warn "The ‘gnome.polari’ was moved to top-level. Please use ‘pkgs.polari’ directly." pkgs.polari; # Added on 2024-08-11.
diff --git a/pkgs/desktops/gnome/games/iagno/default.nix b/pkgs/desktops/gnome/games/iagno/default.nix
deleted file mode 100644
index 6e2b7064dda0..000000000000
--- a/pkgs/desktops/gnome/games/iagno/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  gtk3,
-  gnome,
-  adwaita-icon-theme,
-  gdk-pixbuf,
-  librsvg,
-  wrapGAppsHook3,
-  itstool,
-  gsound,
-  libxml2,
-  meson,
-  ninja,
-  python3,
-  vala,
-  desktop-file-utils,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "iagno";
-  version = "3.38.1";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/iagno/${lib.versions.majorMinor version}/iagno-${version}.tar.xz";
-    sha256 = "097dw1l92l73xah9l56ka5mi3dvx48ffpiv33ni5i5rqw0ng7fc4";
-  };
-
-  patches = [
-    # Fix build with recent Vala.
-    # https://gitlab.gnome.org/GNOME/dconf-editor/-/merge_requests/15
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/iagno/-/commit/e8a0aeec350ea80349582142c0e8e3cd3f1bce38.patch";
-      sha256 = "OO1x0Yx56UFzHTBsPAMYAjnJHlnTjdO1Vk7q6XU8wKQ=";
-    })
-    # https://gitlab.gnome.org/GNOME/dconf-editor/-/merge_requests/13
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/iagno/-/commit/508c0f94e5f182e50ff61be6e04f72574dee97cb.patch";
-      sha256 = "U7djuMhb1XJaKAPyogQjaunOkbBK24r25YD7BgH05P4=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    python3
-    vala
-    desktop-file-utils
-    pkg-config
-    wrapGAppsHook3
-    itstool
-    libxml2
-  ];
-
-  buildInputs = [
-    gtk3
-    adwaita-icon-theme
-    gdk-pixbuf
-    librsvg
-    gsound
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "iagno";
-      attrPath = "gnome.iagno";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/iagno";
-    description = "Computer version of the game Reversi, more popularly called Othello";
-    mainProgram = "iagno";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-  };
-}
