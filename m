From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linuxstopmotion: stop using qt5.mkDerivation
Date: Fri, 01 Nov 2024 18:43:30 +0000
Message-ID: <352955.patch.d08f0f4e664c@nixpkgs.nixlore.dev>
In-Reply-To: <352955@nixpkgs.nixlore.dev>
References: <352955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352955/commits/d08f0f4e664c587213c9456989262e44d20e9ef4
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No rebuilds.

Ref. https://github.com/NixOS/nixpkgs/issues/180841.
---
 pkgs/applications/video/linuxstopmotion/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/linuxstopmotion/default.nix b/pkgs/applications/video/linuxstopmotion/default.nix
index a89b8d972965..c8e72b471c68 100644
--- a/pkgs/applications/video/linuxstopmotion/default.nix
+++ b/pkgs/applications/video/linuxstopmotion/default.nix
@@ -1,6 +1,6 @@
 {
-  mkDerivation,
   lib,
+  stdenv,
   fetchgit,
   pkg-config,
   qmake,
@@ -10,9 +10,10 @@
   libvorbis,
   libtar,
   libxml2,
+  wrapQtAppsHook,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   version = "0.8.5";
   pname = "linuxstopmotion";
 
@@ -25,6 +26,7 @@ mkDerivation rec {
   nativeBuildInputs = [
     qmake
     pkg-config
+    wrapQtAppsHook
   ];
   buildInputs = [
     qtbase
