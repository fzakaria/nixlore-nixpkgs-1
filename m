From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.deepin-calculator: 6.5.4 -> 6.5.7
Date: Thu, 20 Feb 2025 05:44:25 +0000
Message-ID: <383563.patch.a4a850b07c2e@nixpkgs.nixlore.dev>
In-Reply-To: <383563@nixpkgs.nixlore.dev>
References: <383563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383563/commits/a4a850b07c2e697dbbee26d3c387d0d3f9bb49cb
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/linuxdeepin/deepin-calculator/compare/6.5.4...6.5.7
---
 .../deepin/apps/deepin-calculator/default.nix | 29 ++++++++++---------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/desktops/deepin/apps/deepin-calculator/default.nix b/pkgs/desktops/deepin/apps/deepin-calculator/default.nix
index 128fd3b88ee0..a45e219bc59b 100644
--- a/pkgs/desktops/deepin/apps/deepin-calculator/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-calculator/default.nix
@@ -2,10 +2,10 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  dtkwidget,
-  qt5integration,
-  qt5platform-plugins,
-  libsForQt5,
+  dtk6widget,
+  qt6integration,
+  qt6platform-plugins,
+  qt6Packages,
   cmake,
   pkg-config,
   gtest,
@@ -13,32 +13,33 @@
 
 stdenv.mkDerivation rec {
   pname = "deepin-calculator";
-  version = "6.5.4";
+  version = "6.5.7";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    hash = "sha256-yLLdQCnEfcKm0su9gIMRDwOxOjLRjrOqf7AkC7PvAwM=";
+    hash = "sha256-p3tEUIM7rxYUVLl7ZaEm20IZWRMNi12AIj9mQe6iB5I=";
   };
 
   nativeBuildInputs = [
     cmake
-    libsForQt5.qttools
+    qt6Packages.qttools
     pkg-config
-    libsForQt5.wrapQtAppsHook
+    qt6Packages.wrapQtAppsHook
   ];
 
   buildInputs = [
-    dtkwidget
-    qt5integration
-    qt5platform-plugins
-    libsForQt5.qtbase
-    libsForQt5.qtsvg
+    dtk6widget
+    qt6integration
+    qt6platform-plugins
+    qt6Packages.qtbase
+    qt6Packages.qtsvg
     gtest
   ];
 
-  strictDeps = true;
+  # qtsvg can't not be found with strictDeps
+  strictDeps = false;
 
   cmakeFlags = [ "-DVERSION=${version}" ];
 
