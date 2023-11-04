From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] qt6.qtlocation: fix cross
Date: Sat, 04 Nov 2023 21:36:12 +0000
Message-ID: <265528.patch.a9d1f65ea7cc@nixpkgs.nixlore.dev>
In-Reply-To: <265528@nixpkgs.nixlore.dev>
References: <265528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265528/commits/a9d1f65ea7cc3accc446c3250c0f92c05d46cace
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtlocation.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtlocation.nix b/pkgs/development/libraries/qt-6/modules/qtlocation.nix
index 12fa89b9aaea..376ded1d5498 100644
--- a/pkgs/development/libraries/qt-6/modules/qtlocation.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtlocation.nix
@@ -1,10 +1,14 @@
-{ qtModule
+{ lib
+, stdenv
+, qtModule
 , qtbase
 , qtdeclarative
 , qtpositioning
+, pkgsBuildHost
 }:
 
 qtModule {
   pname = "qtlocation";
   propagatedBuildInputs = [ qtbase qtdeclarative qtpositioning ];
+  nativeQtBuildInputs = [ "qtpositioning" "qtdeclarative" ];
 }
