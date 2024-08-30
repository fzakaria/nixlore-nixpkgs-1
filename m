From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] deepin.dde-tray-loader: 0.0.5 -> 0.0.11
Date: Fri, 30 Aug 2024 13:13:12 +0000
Message-ID: <338402.patch.b24f36864244@nixpkgs.nixlore.dev>
In-Reply-To: <338402@nixpkgs.nixlore.dev>
References: <338402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338402/commits/b24f36864244145b65dd8e7d7643e0a5ce82e181
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/core/dde-tray-loader/default.nix   | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/deepin/core/dde-tray-loader/default.nix b/pkgs/desktops/deepin/core/dde-tray-loader/default.nix
index d5e7c1779ce6..c1e2fde90e85 100644
--- a/pkgs/desktops/deepin/core/dde-tray-loader/default.nix
+++ b/pkgs/desktops/deepin/core/dde-tray-loader/default.nix
@@ -2,11 +2,14 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   extra-cmake-modules,
   pkg-config,
   dtkwidget,
   dde-qt-dbus-factory,
+  qt5integration,
+  qt5platform-plugins,
   wayland,
   wayland-scanner,
   xorg,
@@ -15,19 +18,22 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dde-tray-loader";
-  version = "0.0.5";
+  version = "0.0.11";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = "dde-tray-loader";
-    rev = "${finalAttrs.version}";
-    hash = "sha256-ssgDLBzDFDs8FgtMHwa2k+3E3wOc8i0sVvYiYkb7lyE=";
+    rev = finalAttrs.version;
+    hash = "sha256-kz8+essf6O3ckeY5/5a/Z6539qNcfOnGbGTqSo5swhc=";
   };
 
-  postPatch = ''
-    substituteInPlace plugins/dde-dock/CMakeLists.txt \
-      --replace 'add_subdirectory("eye-comfort-mode")' " "
-  '';
+  patches = [
+    (fetchpatch {
+      name = "set-version-for-dde-dock_pc.patch";
+      url = "https://github.com/linuxdeepin/dde-tray-loader/commit/0f9b90a9aa8096a92c21c8f01d29b4785aaf04e5.patch";
+      hash = "sha256-A6k8XjyIDbA+XuUxYWd5yxFJ8yOWMOtUH5Vg10o//YM=";
+    })
+  ];
 
   nativeBuildInputs = [
     cmake
@@ -41,7 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     dtkwidget
     dde-qt-dbus-factory
+    qt5integration
+    qt5platform-plugins
     libsForQt5.qtbase
+    libsForQt5.qtsvg
     libsForQt5.qtwayland
     libsForQt5.networkmanager-qt
     libsForQt5.libdbusmenu
