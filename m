From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nanosvg.passthru.updateScript: init
Date: Sat, 14 Sep 2024 08:27:28 +0000
Message-ID: <341773.patch.3a4417ec0d0b@nixpkgs.nixlore.dev>
In-Reply-To: <341773@nixpkgs.nixlore.dev>
References: <341773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341773/commits/3a4417ec0d0b2d1fb1dc843d1c7239cec29c911a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nanosvg/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/nanosvg/default.nix b/pkgs/development/libraries/nanosvg/default.nix
index 2033069d77e2..8ef5085d819d 100644
--- a/pkgs/development/libraries/nanosvg/default.nix
+++ b/pkgs/development/libraries/nanosvg/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake }:
+{ lib, stdenv, fetchFromGitHub, cmake, unstableGitUpdater }:
 
 stdenv.mkDerivation {
   pname = "nanosvg";
@@ -13,6 +13,8 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ cmake ];
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = with lib; {
     description = "Simple stupid SVG parser";
     homepage = "https://github.com/memononen/nanosvg";
@@ -20,4 +22,3 @@ stdenv.mkDerivation {
     platforms = platforms.all;
   };
 }
-
