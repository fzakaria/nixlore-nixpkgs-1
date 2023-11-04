From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] qt6.qtpositioning: fix cross
Date: Sat, 04 Nov 2023 21:36:14 +0000
Message-ID: <265528.patch.1307861e4cb6@nixpkgs.nixlore.dev>
In-Reply-To: <265528@nixpkgs.nixlore.dev>
References: <265528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265528/commits/1307861e4cb639e78ce0bec89a54d5ddc7ebd9d1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtpositioning.nix        | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtpositioning.nix b/pkgs/development/libraries/qt-6/modules/qtpositioning.nix
index 20f059976323..d9546136d275 100644
--- a/pkgs/development/libraries/qt-6/modules/qtpositioning.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtpositioning.nix
@@ -1,14 +1,19 @@
-{ qtModule
+{ lib
+, stdenv
+, qtModule
 , qtbase
 , qtdeclarative
 , qtserialport
 , pkg-config
 , openssl
+, pkgsBuildHost
 }:
 
 qtModule {
   pname = "qtpositioning";
-  propagatedBuildInputs = [ qtbase qtdeclarative qtserialport ];
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
+  propagatedBuildInputs = [ qtbase qtserialport ];
+  nativeBuildInputs = [ qtbase.dev pkg-config ];
+  buildInputs = [ openssl qtdeclarative ];
+  nativeQtBuildInputs = [ "qtdeclarative" ];
 }
+
