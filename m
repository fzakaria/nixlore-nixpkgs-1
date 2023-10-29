From: "D. Scott Boggs" <scott@tams.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetube: use electron 27, as 22 is deprecated
Date: Sun, 29 Oct 2023 09:04:23 +0000
Message-ID: <264134.patch.8f38cca158b7@nixpkgs.nixlore.dev>
In-Reply-To: <264134@nixpkgs.nixlore.dev>
References: <264134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264134/commits/8f38cca158b751e79315eff0818df7ec193e77df
X-GitHub-Login: dscottboggs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/freetube/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
index 75f3cc910953..3f7704a2398d 100644
--- a/pkgs/applications/video/freetube/default.nix
+++ b/pkgs/applications/video/freetube/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, appimageTools, makeWrapper, electron_22 }:
+{ stdenv, lib, fetchurl, appimageTools, makeWrapper, electron_27-bin }:
 
 stdenv.mkDerivation rec {
   pname = "freetube";
@@ -35,9 +35,9 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  # Electron version is set to 22 in order to match upstream
+  # Electron version is set to 27 in order to match upstream
   postFixup = ''
-    makeWrapper ${electron_22}/bin/electron $out/bin/${pname} \
+    makeWrapper ${electron_27-bin}/bin/electron $out/bin/${pname} \
       --add-flags $out/share/${pname}/resources/app.asar
   '';
 
@@ -46,6 +46,6 @@ stdenv.mkDerivation rec {
     homepage = "https://freetubeapp.io/";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ ryneeverett alyaeanyx ];
-    inherit (electron_22.meta) platforms;
+    inherit (electron_27-bin.meta) platforms;
   };
 }
