From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] deepin.image-editor: remove
Date: Fri, 17 Jan 2025 01:55:43 +0000
Message-ID: <374427.patch.3021e6d66832@nixpkgs.nixlore.dev>
In-Reply-To: <374427@nixpkgs.nixlore.dev>
References: <374427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374427/commits/3021e6d66832a92704f7f24d060cf1e846ce9887
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/default.nix              |  2 +-
 .../deepin/library/image-editor/default.nix   | 57 -------------------
 pkgs/top-level/release-cuda.nix               |  1 -
 3 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 pkgs/desktops/deepin/library/image-editor/default.nix

diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index a83335c7a08e..a7e01c215d11 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -26,7 +26,6 @@ let
       disomaster = callPackage ./library/disomaster { };
       docparser = callPackage ./library/docparser { };
       gio-qt = callPackage ./library/gio-qt { };
-      image-editor = callPackage ./library/image-editor { };
       udisks2-qt5 = callPackage ./library/udisks2-qt5 { };
       util-dfm = callPackage ./library/util-dfm { };
       dtk6core = callPackage ./library/dtk6core { };
@@ -116,6 +115,7 @@ let
       deepin-ocr-plugin-manager = throw "'deepin.deepin-ocr-plugin-manager' has been removed as it was outdated"; # added 2025-01-16
       deepin-camera = throw "'deepin.deepin-camera' has been removed as it was unmaintained in nixpkgs, Please use 'snapshot' instead"; # added 2025-01-16
       deepin-image-viewer = throw "'deepin.deepin-image-viewer' has been removed as it was broken and unmaintained in nixpkgs, Please use 'kdePackages.gwenview' instead"; # added 2025-01-16
+      image-editor = throw "'deepin.image-editor' has been removed as it was unmaintained in nixpkgs"; # added 2025-01-16
     };
 in
 lib.makeScope pkgs.newScope packages
diff --git a/pkgs/desktops/deepin/library/image-editor/default.nix b/pkgs/desktops/deepin/library/image-editor/default.nix
deleted file mode 100644
index 1154b5e0e89c..000000000000
--- a/pkgs/desktops/deepin/library/image-editor/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  dtkwidget,
-  cmake,
-  libsForQt5,
-  pkg-config,
-  opencv,
-  freeimage,
-  libmediainfo,
-  ffmpegthumbnailer,
-  pcre,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "image-editor";
-  version = "1.0.41";
-
-  src = fetchFromGitHub {
-    owner = "linuxdeepin";
-    repo = pname;
-    rev = version;
-    hash = "sha256-9V9B0YSUTWv/4IbTRtKJSVrZx6j8jqJxIIR9TwUZ0U0=";
-  };
-
-  postPatch = ''
-    substituteInPlace libimageviewer/CMakeLists.txt --replace '/usr' '$out'
-    substituteInPlace libimagevisualresult/CMakeLists.txt --replace '/usr' '$out'
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    libsForQt5.qttools
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    dtkwidget
-    opencv
-    freeimage
-    libmediainfo
-    ffmpegthumbnailer
-    pcre
-  ];
-
-  cmakeFlags = [ "-DCMAKE_INSTALL_LIBDIR=lib" ];
-
-  meta = with lib; {
-    description = "Image editor lib for dtk";
-    homepage = "https://github.com/linuxdeepin/image-editor";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = teams.deepin.members;
-  };
-}
diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index 819f694fbd11..e04a1f4a2ab8 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -89,7 +89,6 @@ let
       cholmod-extra = linux;
       colmap = linux;
       ctranslate2 = linux;
-      deepin.image-editor = linux;
       ffmpeg-full = linux;
       gimp = linux;
       gpu-screen-recorder = linux;
