From: "Malzoro" <bitbunny@skiff.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] new changes to package.nix
Date: Fri, 26 Jul 2024 08:49:27 +0000
Message-ID: <330121.patch.107fcdbd5805@nixpkgs.nixlore.dev>
In-Reply-To: <330121@nixpkgs.nixlore.dev>
References: <330121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330121/commits/107fcdbd5805f5e46daf321d45cfbc1bbd6b98ec
X-GitHub-Login: algoatson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shellstorm-qt/package.nix | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/sh/shellstorm-qt/package.nix b/pkgs/by-name/sh/shellstorm-qt/package.nix
index 7a3ac72a8c0c..8e3ee32744c5 100644
--- a/pkgs/by-name/sh/shellstorm-qt/package.nix
+++ b/pkgs/by-name/sh/shellstorm-qt/package.nix
@@ -1,11 +1,7 @@
-{ pkgs ? import <nixpkgs> {}
-, stdenv ? pkgs.stdenv
-, qtbase ? pkgs.qt6.qtbase
-, full ? pkgs.qt6.full
-, cmake ? pkgs.cmake
+{ pkgs ? import <nixpkgs> { }, stdenv ? pkgs.stdenv, qtbase ? pkgs.qt6.qtbase
+, full ? pkgs.qt6.full, cmake ? pkgs.cmake
 , wrapQtAppsHook ? pkgs.qt6.wrapQtAppsHook
-, fetchFromGitHub ? pkgs.fetchFromGitHub
-}:
+, fetchFromGitHub ? pkgs.fetchFromGitHub }:
 
 stdenv.mkDerivation {
   pname = "shellstorm-qt";
@@ -14,24 +10,19 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "algoatson";
     repo = "shellstorm-qt";
-    rev = "b8bc420773fa08caa7846b75fb388b9fae6cd8ec"; # or another commit, tag, or branch
+    rev =
+      "b8bc420773fa08caa7846b75fb388b9fae6cd8ec"; # or another commit, tag, or branch
     sha256 = "sha256-KbdqGVqOz8CLPBOGiC5qsOpLW4Rzoalnsl0l55afJ7s";
   };
 
-  buildInputs = [
-    qtbase
-    full
-  ];
+  buildInputs = [ qtbase full ];
 
   configurePhase = ''
     cd src
     cmake .
   '';
 
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
+  nativeBuildInputs = [ cmake wrapQtAppsHook ];
 
   buildPhase = ''
     cmake --build . --config Release
