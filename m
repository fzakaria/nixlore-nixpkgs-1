From: "Malzoro" <bitbunny@skiff.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] package modifications
Date: Fri, 26 Jul 2024 08:49:28 +0000
Message-ID: <330121.patch.78efa9b5a198@nixpkgs.nixlore.dev>
In-Reply-To: <330121@nixpkgs.nixlore.dev>
References: <330121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330121/commits/78efa9b5a198ffcae8899684b9efcbbe11182a2e
X-GitHub-Login: algoatson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shellstorm-qt/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sh/shellstorm-qt/package.nix b/pkgs/by-name/sh/shellstorm-qt/package.nix
index 8e3ee32744c5..24910ed87877 100644
--- a/pkgs/by-name/sh/shellstorm-qt/package.nix
+++ b/pkgs/by-name/sh/shellstorm-qt/package.nix
@@ -1,7 +1,9 @@
-{ pkgs ? import <nixpkgs> { }, stdenv ? pkgs.stdenv, qtbase ? pkgs.qt6.qtbase
-, full ? pkgs.qt6.full, cmake ? pkgs.cmake
-, wrapQtAppsHook ? pkgs.qt6.wrapQtAppsHook
-, fetchFromGitHub ? pkgs.fetchFromGitHub }:
+# { pkgs ? import <nixpkgs> { }, stdenv ? pkgs.stdenv, qtbase ? pkgs.qt6.qtbase
+# , full ? pkgs.qt6.full, cmake ? pkgs.cmake
+# , wrapQtAppsHook ? pkgs.qt6.wrapQtAppsHook
+# , fetchFromGitHub ? pkgs.fetchFromGitHub }:
+
+{ stdenv, fetchFromGitHub, cmake, qt6 }:
 
 stdenv.mkDerivation {
   pname = "shellstorm-qt";
@@ -15,14 +17,14 @@ stdenv.mkDerivation {
     sha256 = "sha256-KbdqGVqOz8CLPBOGiC5qsOpLW4Rzoalnsl0l55afJ7s";
   };
 
-  buildInputs = [ qtbase full ];
+  buildInputs = [ qt6.qtbase qt6.full ];
 
   configurePhase = ''
     cd src
     cmake .
   '';
 
-  nativeBuildInputs = [ cmake wrapQtAppsHook ];
+  nativeBuildInputs = [ cmake qt6.wrapQtAppsHook ];
 
   buildPhase = ''
     cmake --build . --config Release
