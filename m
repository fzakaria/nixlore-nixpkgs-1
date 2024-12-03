From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] chocolate-doom: refactor
Date: Tue, 03 Dec 2024 10:18:16 +0000
Message-ID: <361411.patch.ba7ec28940a2@nixpkgs.nixlore.dev>
In-Reply-To: <361411@nixpkgs.nixlore.dev>
References: <361411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361411/commits/ba7ec28940a2d750f39a25a19785106edae93ab0
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chocolate-doom/package.nix | 28 ++++++++++++----------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ch/chocolate-doom/package.nix b/pkgs/by-name/ch/chocolate-doom/package.nix
index 566c6f3758f9..7842a9ed3134 100644
--- a/pkgs/by-name/ch/chocolate-doom/package.nix
+++ b/pkgs/by-name/ch/chocolate-doom/package.nix
@@ -1,25 +1,25 @@
 {
   lib,
   stdenv,
+  fetchFromGitHub,
   autoreconfHook,
   pkg-config,
+  python3,
   SDL2,
   SDL2_mixer,
   SDL2_net,
-  fetchFromGitHub,
   fetchpatch,
-  python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "chocolate-doom";
   version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "chocolate-doom";
-    repo = pname;
-    rev = "${pname}-${version}";
-    sha256 = "1zlcqhd49c5n8vaahgaqrc2y10z86xng51sbd82xm3rk2dly25jp";
+    repo = "chocolate-doom";
+    rev = "refs/tags/chocolate-doom-${finalAttrs.version}";
+    hash = "sha256-VxbhaRMzj9oFakuH8mw36IPgBctYPajURrawRBrEjP4=";
   };
 
   patches = [
@@ -32,11 +32,6 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  outputs = [
-    "out"
-    "man"
-  ];
-
   postPatch = ''
     sed -e 's#/games#/bin#g' -i src{,/setup}/Makefile.am
     patchShebangs --build man/{simplecpp,docgen}
@@ -48,13 +43,22 @@ stdenv.mkDerivation rec {
     # for documentation
     python3
   ];
+
   buildInputs = [
     SDL2
     SDL2_mixer
     SDL2_net
   ];
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
   enableParallelBuilding = true;
 
+  strictDeps = true;
+
   meta = {
     homepage = "http://chocolate-doom.org/";
     description = "Doom source port that accurately reproduces the experience of Doom as it was played in the 1990s";
@@ -63,4 +67,4 @@ stdenv.mkDerivation rec {
     hydraPlatforms = lib.platforms.linux; # darwin times out
     maintainers = [ ];
   };
-}
+})
