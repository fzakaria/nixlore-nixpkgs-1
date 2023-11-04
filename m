From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] qt6.qtwayland: fix cross
Date: Sat, 04 Nov 2023 21:36:21 +0000
Message-ID: <265528.patch.3d624d85cbcb@nixpkgs.nixlore.dev>
In-Reply-To: <265528@nixpkgs.nixlore.dev>
References: <265528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265528/commits/3d624d85cbcbb40d8d06db57f4fe1f57a6c996fd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtwayland.nix          | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index ddd402f3c222..25166885659a 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -1,15 +1,22 @@
-{ qtModule
+{ lib
+, stdenv
+, qtModule
 , qtbase
 , qtquick3d
 , qtdeclarative
+, qtwayland
 , wayland
+, wayland-scanner
 , pkg-config
 , libdrm
+, pkgsBuildHost
+, pkgsBuildBuild
 }:
 
 qtModule {
   pname = "qtwayland";
-  propagatedBuildInputs = [ qtbase qtdeclarative ];
-  buildInputs = [ wayland libdrm ];
-  nativeBuildInputs = [ pkg-config ];
+  propagatedBuildInputs = [ qtbase ];
+  buildInputs = [ (lib.getLib wayland) libdrm qtdeclarative ];
+  nativeBuildInputs = [ pkg-config wayland-scanner ];
 }
+
