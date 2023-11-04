From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] qt6.qtdeclarative: fix cross
Date: Sat, 04 Nov 2023 21:36:10 +0000
Message-ID: <265528.patch.cf054590b1e4@nixpkgs.nixlore.dev>
In-Reply-To: <265528@nixpkgs.nixlore.dev>
References: <265528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265528/commits/cf054590b1e44bdb6483d0afb4da8e80bf35bddd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtdeclarative.nix  | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
index afdb24d1d291..d2e4d75024fe 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
@@ -1,14 +1,31 @@
-{ qtModule
+{ lib
+, stdenv
+, qtModule
 , qtbase
 , qtlanguageserver
 , qtshadertools
+, qtdeclarative
 , openssl
 , python3
+, buildPackages
+, pkgsBuildBuild
+, pkgsBuildHost
+, pkgsBuildTarget
 }:
 
 qtModule {
   pname = "qtdeclarative";
-  propagatedBuildInputs = [ qtbase qtlanguageserver qtshadertools openssl python3 ];
+  buildInputs = [
+    openssl
+    python3
+    qtbase
+  ];
+  nativeBuildInputs = [
+    python3
+    qtbase
+    qtshadertools
+  ];
+  nativeQtBuildInputs = [ "qtdeclarative" ];
   patches = [
     # prevent headaches from stale qmlcache data
     ../patches/qtdeclarative-default-disable-qmlcache.patch
