From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] qt6.qtquicktimeline: fix cross
Date: Sat, 04 Nov 2023 21:36:18 +0000
Message-ID: <265528.patch.5f39cde1cb25@nixpkgs.nixlore.dev>
In-Reply-To: <265528@nixpkgs.nixlore.dev>
References: <265528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265528/commits/5f39cde1cb2598aa355aa1188472052d57c46d3c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/qt-6/modules/qtquicktimeline.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix b/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix
index 9ac9c1f09393..e6de8135ec74 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix
@@ -1,9 +1,14 @@
-{ qtModule
+{ lib
+, stdenv
+, qtModule
 , qtbase
 , qtdeclarative
+, pkgsBuildHost
 }:
 
 qtModule {
   pname = "qtquicktimeline";
   propagatedBuildInputs = [ qtbase qtdeclarative ];
+  nativeQtBuildInputs = [ "qtdeclarative" ];
 }
+
