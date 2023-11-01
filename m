From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freetube: use electron_27 instead of electron_22
Date: Wed, 01 Nov 2023 10:49:39 +0000
Message-ID: <264785.patch.54cbb5e75896@nixpkgs.nixlore.dev>
In-Reply-To: <264785@nixpkgs.nixlore.dev>
References: <264785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264785/commits/54cbb5e75896254cf1fbee0db0b10529a0b80382
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream freetube-19.1 uses electron-27, so match that.

This fixes the issue that electron_22 is marked as insecure and results
in eval error by default. And with e.g. the default electron in the
stable branch (electron_26) we hit
https://github.com/FreeTubeApp/FreeTube/issues/3953 ("App turns entirely
white a few moments after startup on wayland-WM-only-setups").

This patch is only for the stable branch, as unstable has electron_27 as
default and unpinned electron in freetube.
---
 pkgs/applications/video/freetube/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
index 75f3cc910953..14d39184706a 100644
--- a/pkgs/applications/video/freetube/default.nix
+++ b/pkgs/applications/video/freetube/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, appimageTools, makeWrapper, electron_22 }:
+{ stdenv, lib, fetchurl, appimageTools, makeWrapper, electron_27 }:
 
 stdenv.mkDerivation rec {
   pname = "freetube";
@@ -35,9 +35,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  # Electron version is set to 22 in order to match upstream
   postFixup = ''
-    makeWrapper ${electron_22}/bin/electron $out/bin/${pname} \
+    makeWrapper ${electron_27}/bin/electron $out/bin/${pname} \
       --add-flags $out/share/${pname}/resources/app.asar
   '';
 
@@ -46,6 +45,6 @@ stdenv.mkDerivation rec {
     homepage = "https://freetubeapp.io/";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ ryneeverett alyaeanyx ];
-    inherit (electron_22.meta) platforms;
+    inherit (electron_27.meta) platforms;
   };
 }
