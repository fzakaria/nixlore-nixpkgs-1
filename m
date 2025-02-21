From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.deepin-picker: 6.0.3 -> 6.0.4
Date: Fri, 21 Feb 2025 01:51:11 +0000
Message-ID: <383816.patch.6c01aca06373@nixpkgs.nixlore.dev>
In-Reply-To: <383816@nixpkgs.nixlore.dev>
References: <383816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383816/commits/6c01aca06373f287b59577a1b1926f543ab3bbb7
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/linuxdeepin/deepin-picker/compare/6.0.3...6.0.4
---
 .../deepin/apps/deepin-picker/default.nix     | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/desktops/deepin/apps/deepin-picker/default.nix b/pkgs/desktops/deepin/apps/deepin-picker/default.nix
index d70c24b38883..480320dfa886 100644
--- a/pkgs/desktops/deepin/apps/deepin-picker/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-picker/default.nix
@@ -3,33 +3,33 @@
   lib,
   fetchFromGitHub,
   pkg-config,
-  libsForQt5,
-  dtkwidget,
+  qt6Packages,
+  dtk6widget,
   xorg,
 }:
 
 stdenv.mkDerivation rec {
   pname = "deepin-picker";
-  version = "6.0.3";
+  version = "6.0.4";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    hash = "sha256-FCFRBhInmqKap1pms8TJrUJmbF8RgiXSTCUy8G1IlAg=";
+    hash = "sha256-TeUhDEldte5PJJe1l0q4wUTnnaXY052YP1JAhpLz/sA=";
   };
 
   nativeBuildInputs = [
-    libsForQt5.qmake
-    libsForQt5.qttools
+    qt6Packages.qmake
+    qt6Packages.qttools
     pkg-config
-    libsForQt5.wrapQtAppsHook
+    qt6Packages.wrapQtAppsHook
   ];
 
   buildInputs = [
-    libsForQt5.qtbase
-    dtkwidget
-    libsForQt5.qtsvg
+    qt6Packages.qtbase
+    dtk6widget
+    qt6Packages.qtsvg
     xorg.libXtst
   ];
 
