From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] smplayer: nixfmt
Date: Mon, 13 May 2024 20:53:36 +0000
Message-ID: <311466.patch.16fc9a5a6532@nixpkgs.nixlore.dev>
In-Reply-To: <311466@nixpkgs.nixlore.dev>
References: <311466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311466/commits/16fc9a5a6532063a05ea13e8e687c8b5f21c7196
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smplayer/package.nix | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sm/smplayer/package.nix b/pkgs/by-name/sm/smplayer/package.nix
index 67ec92ddaef5..83287e6b6e59 100644
--- a/pkgs/by-name/sm/smplayer/package.nix
+++ b/pkgs/by-name/sm/smplayer/package.nix
@@ -1,14 +1,12 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, qt5
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt5,
 }:
 
 let
-  inherit (qt5)
-    qmake
-    qtscript
-    wrapQtAppsHook;
+  inherit (qt5) qmake qtscript wrapQtAppsHook;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smplayer";
@@ -26,15 +24,11 @@ stdenv.mkDerivation (finalAttrs: {
     wrapQtAppsHook
   ];
 
-  buildInputs = [
-    qtscript
-  ];
+  buildInputs = [ qtscript ];
 
   dontUseQmakeConfigure = true;
 
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-  ];
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   meta = {
     homepage = "https://www.smplayer.info";
