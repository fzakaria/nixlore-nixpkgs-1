From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] deepin.deepin-image-viewer: remove
Date: Fri, 17 Jan 2025 01:55:42 +0000
Message-ID: <374427.patch.6019cb8c61e0@nixpkgs.nixlore.dev>
In-Reply-To: <374427@nixpkgs.nixlore.dev>
References: <374427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374427/commits/6019cb8c61e077f2487b40b4ed4a35c02c48f7f5
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libraw/package.nix            |  2 -
 .../apps/deepin-image-viewer/default.nix      | 63 -------------------
 pkgs/desktops/deepin/default.nix              |  2 +-
 3 files changed, 1 insertion(+), 66 deletions(-)
 delete mode 100644 pkgs/desktops/deepin/apps/deepin-image-viewer/default.nix

diff --git a/pkgs/by-name/li/libraw/package.nix b/pkgs/by-name/li/libraw/package.nix
index 7b63fb45435e..700092119a7e 100644
--- a/pkgs/by-name/li/libraw/package.nix
+++ b/pkgs/by-name/li/libraw/package.nix
@@ -7,7 +7,6 @@
   pkg-config,
 
   # for passthru.tests
-  deepin,
   freeimage,
   hdrmerge,
   imagemagick,
@@ -43,7 +42,6 @@ stdenv.mkDerivation rec {
 
   passthru.tests = {
     inherit imagemagick hdrmerge freeimage;
-    inherit (deepin) deepin-image-viewer;
     inherit (python3.pkgs) rawkit;
   };
 
diff --git a/pkgs/desktops/deepin/apps/deepin-image-viewer/default.nix b/pkgs/desktops/deepin/apps/deepin-image-viewer/default.nix
deleted file mode 100644
index 8f15c0895182..000000000000
--- a/pkgs/desktops/deepin/apps/deepin-image-viewer/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  libsForQt5,
-  qt5platform-plugins,
-  dtkwidget,
-  dtkdeclarative,
-  deepin-ocr-plugin-manager,
-  libraw,
-  freeimage,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "deepin-image-viewer";
-  version = "6.0.2";
-
-  src = fetchFromGitHub {
-    owner = "linuxdeepin";
-    repo = pname;
-    rev = version;
-    hash = "sha256-YT3wK+ELXjgtsXbkiCjQF0zczQi89tF1kyIQtl9/mMA=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "fix-build-with-libraw-0_21.patch";
-      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/2ff11979704dd7156a7e7c3bae9b30f08894063d/trunk/libraw-0.21.patch";
-      hash = "sha256-I/w4uiANT8Z8ud/F9WCd3iRHOfplu3fpqnu8ZIs4C+w=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    libsForQt5.qttools
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qt5platform-plugins
-    dtkwidget
-    dtkdeclarative
-    deepin-ocr-plugin-manager
-    libraw
-    freeimage
-  ];
-
-  strictDeps = true;
-
-  cmakeFlags = [ "-DVERSION=${version}" ];
-
-  meta = with lib; {
-    description = "Image viewing tool with fashion interface and smooth performance";
-    homepage = "https://github.com/linuxdeepin/deepin-image-viewer";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = teams.deepin.members;
-  };
-}
diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index b80a0353b20b..a83335c7a08e 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -69,7 +69,6 @@ let
       deepin-compressor = callPackage ./apps/deepin-compressor { };
       deepin-draw = callPackage ./apps/deepin-draw { };
       deepin-editor = callPackage ./apps/deepin-editor { };
-      deepin-image-viewer = callPackage ./apps/deepin-image-viewer { };
       deepin-music = callPackage ./apps/deepin-music { };
       deepin-picker = callPackage ./apps/deepin-picker { };
       deepin-shortcut-viewer = callPackage ./apps/deepin-shortcut-viewer { };
@@ -116,6 +115,7 @@ let
       deepin-screen-recorder = throw "'deepin.deepin-screen-recorder' has been removed as it was broken and unmaintained in nixpkgs, Please use 'flameshot' or 'simplescreenrecorder' instead"; # added 2025-01-16
       deepin-ocr-plugin-manager = throw "'deepin.deepin-ocr-plugin-manager' has been removed as it was outdated"; # added 2025-01-16
       deepin-camera = throw "'deepin.deepin-camera' has been removed as it was unmaintained in nixpkgs, Please use 'snapshot' instead"; # added 2025-01-16
+      deepin-image-viewer = throw "'deepin.deepin-image-viewer' has been removed as it was broken and unmaintained in nixpkgs, Please use 'kdePackages.gwenview' instead"; # added 2025-01-16
     };
 in
 lib.makeScope pkgs.newScope packages
