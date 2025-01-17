From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] deepin.deepin-ocr-plugin-manager: remove
Date: Fri, 17 Jan 2025 01:55:40 +0000
Message-ID: <374427.patch.f4d612494eb1@nixpkgs.nixlore.dev>
In-Reply-To: <374427@nixpkgs.nixlore.dev>
References: <374427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374427/commits/f4d612494eb194df22c4c11757dc16d1770324d7
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/default.nix              |  2 +-
 .../deepin-ocr-plugin-manager/default.nix     | 59 -------------------
 2 files changed, 1 insertion(+), 60 deletions(-)
 delete mode 100644 pkgs/desktops/deepin/library/deepin-ocr-plugin-manager/default.nix

diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index 918bc842c50b..1b25f3d2d7bc 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -21,7 +21,6 @@ let
       qt5platform-plugins = callPackage ./library/qt5platform-plugins { };
       qt5integration = callPackage ./library/qt5integration { };
       deepin-wayland-protocols = callPackage ./library/deepin-wayland-protocols { };
-      deepin-ocr-plugin-manager = callPackage ./library/deepin-ocr-plugin-manager { };
       dwayland = callPackage ./library/dwayland { };
       dde-qt-dbus-factory = callPackage ./library/dde-qt-dbus-factory { };
       disomaster = callPackage ./library/disomaster { };
@@ -116,6 +115,7 @@ let
       deepin-album = throw "'deepin.deepin-album' has been removed as it was broken and unmaintained in nixpkgs, Please use 'kdePackages.gwenview' instead"; # added 2025-01-16
       deepin-voice-note = throw "'deepin.deepin-voice-note' has been removed as it depending on deepin-movie-reborn which was broken"; # added 2025-01-16
       deepin-screen-recorder = throw "'deepin.deepin-screen-recorder' has been removed as it was broken and unmaintained in nixpkgs, Please use 'flameshot' or 'simplescreenrecorder' instead"; # added 2025-01-16
+      deepin-ocr-plugin-manager = throw "'deepin.deepin-ocr-plugin-manager' has been removed as it was outdated"; # added 2025-01-16
     };
 in
 lib.makeScope pkgs.newScope packages
diff --git a/pkgs/desktops/deepin/library/deepin-ocr-plugin-manager/default.nix b/pkgs/desktops/deepin/library/deepin-ocr-plugin-manager/default.nix
deleted file mode 100644
index 26549922bd8d..000000000000
--- a/pkgs/desktops/deepin/library/deepin-ocr-plugin-manager/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  libsForQt5,
-  ncnn,
-  opencv,
-  vulkan-headers,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "deepin-ocr-plugin-manager";
-  version = "unstable-2023-07-10";
-
-  src = fetchFromGitHub {
-    owner = "linuxdeepin";
-    repo = pname;
-    rev = "9b5c9e57c83b5adde383ed404b73f9dcbf5e6a48";
-    hash = "sha256-U5lxAKTaQvvlqbqRezPIcBGg+DpF1hZ204Y1+8dt14U=";
-  };
-
-  # don't use vendored opencv
-  postPatch = ''
-    substituteInPlace src/CMakeLists.txt \
-      --replace "opencv_mobile" "opencv4"
-    substituteInPlace src/paddleocr-ncnn/paddleocr.cpp \
-      --replace "/usr" "$out"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    libsForQt5.qttools
-    pkg-config
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    ncnn
-    opencv
-    vulkan-headers
-  ];
-
-  strictDeps = true;
-
-  cmakeFlags = [
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-  ];
-
-  meta = with lib; {
-    description = "Plugin manager of optical character recognition for DDE";
-    homepage = "https://github.com/linuxdeepin/deepin-ocr-plugin-manager";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = teams.deepin.members;
-  };
-}
