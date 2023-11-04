From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] qt6.qtquick3d: fix cross
Date: Sat, 04 Nov 2023 21:36:17 +0000
Message-ID: <265528.patch.2d765e151a54@nixpkgs.nixlore.dev>
In-Reply-To: <265528@nixpkgs.nixlore.dev>
References: <265528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265528/commits/2d765e151a54428033ab794e81a276153674e901
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtquick3d.nix           | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
index 1c84856c0c12..d05b3d3f5c52 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
@@ -1,11 +1,19 @@
-{ qtModule
+{ lib
+, stdenv
+, qtModule
 , qtbase
 , qtdeclarative
+, qtshadertools
 , openssl
+, pkgsBuildHost
 }:
 
 qtModule {
   pname = "qtquick3d";
-  propagatedBuildInputs = [ qtbase qtdeclarative ];
-  buildInputs = [ openssl ];
+  propagatedBuildInputs = [ qtbase ];
+  nativeBuildInputs = [ qtshadertools ];
+  nativeQtBuildInputs = [ "qtdeclarative" ];
+  buildInputs = [ openssl qtdeclarative ];
+  dontIgnorePath = true;
 }
+
