From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/30] deepin.qt5integration: 5.6.29 -> 5.6.32
Date: Fri, 26 Jul 2024 14:23:36 +0000
Message-ID: <330182.patch.90a6b45fdd72@nixpkgs.nixlore.dev>
In-Reply-To: <330182@nixpkgs.nixlore.dev>
References: <330182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330182/commits/90a6b45fdd7270b9c05f45efd02dd20d2563a9d5
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/library/qt5integration/default.nix    | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/desktops/deepin/library/qt5integration/default.nix b/pkgs/desktops/deepin/library/qt5integration/default.nix
index 5fa19075cfaa..41b4c7f9b03d 100644
--- a/pkgs/desktops/deepin/library/qt5integration/default.nix
+++ b/pkgs/desktops/deepin/library/qt5integration/default.nix
@@ -4,9 +4,7 @@
 , dtkwidget
 , cmake
 , pkg-config
-, qtbase
-, qtsvg
-, qtx11extras
+, libsForQt5
 , lxqt
 , mtdev
 , xorg
@@ -15,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "qt5integration";
-  version = "5.6.29";
+  version = "5.6.32";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    hash = "sha256-yFY+bsvmVo92u6eLw9VYGAz5nehVrFob4AkdyG0nvjM=";
+    hash = "sha256-WRMeH66X21Z6TBKPEabnWqzC95+OR9M5azxvAp6K7T4=";
   };
 
   nativeBuildInputs = [
@@ -31,9 +29,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     dtkwidget
-    qtbase
-    qtsvg
-    qtx11extras
+    libsForQt5.qtbase
+    libsForQt5.qtsvg
+    libsForQt5.qtx11extras
     mtdev
     lxqt.libqtxdg_3_12
     xorg.xcbutilrenderutil
@@ -41,7 +39,7 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DPLUGIN_INSTALL_BASE_DIR=${placeholder "out"}/${qtbase.qtPluginPrefix}"
+    "-DPLUGIN_INSTALL_BASE_DIR=${placeholder "out"}/${libsForQt5.qtbase.qtPluginPrefix}"
   ];
 
   dontWrapQtApps = true;
