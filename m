From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] qt5.full: add disallowedReferences for qmake from buildHost
Date: Mon, 13 Nov 2023 22:01:23 +0000
Message-ID: <267311.patch.929b55d2cafa@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/929b55d2cafaf3c503113f013be1bd5a47d0eac0
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/qtModule.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index c8de2ca21c1e..c90a46c8128a 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -6,6 +6,7 @@
   qmake,
   patches,
   srcs,
+  qtbase-bootstrap,
 }:
 
 let
@@ -53,6 +54,7 @@ mkDerivation (
       ${args.preConfigure or ""}
 
       fixQtBuiltinPaths . '*.pr?'
+      fixQtBuiltinPaths . '*.cmake.in'
     ''
     +
       lib.optionalString (builtins.compareVersions "5.15.0" version <= 0)
@@ -91,6 +93,8 @@ mkDerivation (
       ${args.postFixup or ""}
     '';
 
+    disallowedReferences = (args.disallowedReferences or [ ]) ++ [ qtbase-bootstrap.qmake ];
+
     meta = {
       homepage = "https://www.qt.io";
       description = "Cross-platform application framework for C++";
