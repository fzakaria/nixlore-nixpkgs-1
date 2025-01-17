From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] deepin.deepin-album: remove
Date: Fri, 17 Jan 2025 01:55:37 +0000
Message-ID: <374427.patch.855c7aa6176a@nixpkgs.nixlore.dev>
In-Reply-To: <374427@nixpkgs.nixlore.dev>
References: <374427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374427/commits/855c7aa6176a3f5c43da8c8a5261df3caaeb7c1a
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/apps/deepin-album/default.nix      | 62 -------------------
 pkgs/desktops/deepin/default.nix              |  4 +-
 2 files changed, 2 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/desktops/deepin/apps/deepin-album/default.nix

diff --git a/pkgs/desktops/deepin/apps/deepin-album/default.nix b/pkgs/desktops/deepin/apps/deepin-album/default.nix
deleted file mode 100644
index 5e4cbf659bc2..000000000000
--- a/pkgs/desktops/deepin/apps/deepin-album/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  libsForQt5,
-  dtkwidget,
-  dtkdeclarative,
-  qt5integration,
-  qt5platform-plugins,
-  udisks2-qt5,
-  gio-qt,
-  freeimage,
-  ffmpeg_6,
-  ffmpegthumbnailer,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "deepin-album";
-  version = "6.0.4";
-
-  src = fetchFromGitHub {
-    owner = "linuxdeepin";
-    repo = pname;
-    rev = version;
-    hash = "sha256-kTcVmROsqLH8GwJzAf3zMq/wGYWNvhFBiHODaROt7Do=";
-  };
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
-    dtkdeclarative
-    qt5integration
-    qt5platform-plugins
-    libsForQt5.qtbase
-    libsForQt5.qtsvg
-    udisks2-qt5
-    gio-qt
-    freeimage
-    ffmpeg_6
-    ffmpegthumbnailer
-  ];
-
-  strictDeps = true;
-
-  cmakeFlags = [ "-DVERSION=${version}" ];
-
-  meta = with lib; {
-    description = "Fashion photo manager for viewing and organizing pictures";
-    homepage = "https://github.com/linuxdeepin/deepin-album";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = teams.deepin.members;
-  };
-}
diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index 19a3eeb9967b..9b442f50d282 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -66,7 +66,6 @@ let
       dde-api-proxy = callPackage ./core/dde-api-proxy { };
 
       #### Dtk Application
-      deepin-album = callPackage ./apps/deepin-album { };
       deepin-calculator = callPackage ./apps/deepin-calculator { };
       deepin-camera = callPackage ./apps/deepin-camera { };
       deepin-compressor = callPackage ./apps/deepin-compressor { };
@@ -115,7 +114,8 @@ let
       go-lib = throw "Then 'deepin.go-lib' package was removed, use 'go mod' to manage it"; # added 2024-05-31
       go-gir-generator = throw "Then 'deepin.go-gir-generator' package was removed, use 'go mod' to manage it"; # added 2024-05-31
       go-dbus-factory = throw "Then 'deepin.go-dbus-factory' package was removed, use 'go mod' to manage it"; # added 2024-05-31
-      deepin-movie-reborn = throw "'deepin.deepin-movie-reborn' has been removed as it was broken and unmaintained in nixpkgs"; # added 2025-01-16;
+      deepin-movie-reborn = throw "'deepin.deepin-movie-reborn' has been removed as it was broken and unmaintained in nixpkgs, Please use 'vlc' instead"; # added 2025-01-16;
+      deepin-album = throw "'deepin.deepin-album' has been removed as it was broken and unmaintained in nixpkgs, Please use 'kdePackages.gwenview' instead"; # added 2025-01-16
     };
 in
 lib.makeScope pkgs.newScope packages
