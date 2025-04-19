From: "Rebecca Kelly" <bk@ancilla.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] crossfire-client: 0.75.0 -> git@2025-01-06
Date: Sat, 19 Apr 2025 15:37:22 +0000
Message-ID: <400098.patch.4bf4ae1bba65@nixpkgs.nixlore.dev>
In-Reply-To: <400098@nixpkgs.nixlore.dev>
References: <400098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400098/commits/4bf4ae1bba65071717a8175f8e096a7a3951ab62
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest stable is last year, and there have been some significant fixes and
features since. There's also a gtk3 branch now, but it's not ready for general
use, so this just updates the gtk2 version.
---
 pkgs/games/crossfire/crossfire-client.nix | 23 +++++++++++------------
 pkgs/games/crossfire/default.nix          |  6 +++---
 2 files changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/games/crossfire/crossfire-client.nix b/pkgs/games/crossfire/crossfire-client.nix
index 2d3401914109..af29da33cf68 100644
--- a/pkgs/games/crossfire/crossfire-client.nix
+++ b/pkgs/games/crossfire/crossfire-client.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchsvn,
+  fetchgit,
   cmake,
   pkg-config,
   perl,
@@ -17,24 +17,23 @@
   xorg,
   util-linux,
   curl,
-  SDL,
-  SDL_image,
-  SDL_mixer,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
   libselinux,
   libsepol,
   version,
   rev,
-  sha256,
+  hash,
 }:
 
 stdenv.mkDerivation {
   pname = "crossfire-client";
   version = rev;
 
-  src = fetchsvn {
-    url = "http://svn.code.sf.net/p/crossfire/code/client/trunk/";
-    inherit sha256;
-    rev = "r${rev}";
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/crossfire/crossfire-client";
+    inherit hash rev;
   };
 
   nativeBuildInputs = [
@@ -55,9 +54,9 @@ stdenv.mkDerivation {
     xorg.libpthreadstubs
     xorg.libXdmcp
     curl
-    SDL
-    SDL_image
-    SDL_mixer
+    SDL2
+    SDL2_image
+    SDL2_mixer
     util-linux
     libselinux
     libsepol
diff --git a/pkgs/games/crossfire/default.nix b/pkgs/games/crossfire/default.nix
index 6ce42386c036..48993b49d8e7 100644
--- a/pkgs/games/crossfire/default.nix
+++ b/pkgs/games/crossfire/default.nix
@@ -2,9 +2,9 @@
 
 rec {
   crossfire-client = callPackage ./crossfire-client.nix {
-    version = "1.75.0";
-    rev = "21760";
-    sha256 = "0b42sak8hj60nywfswkps777asy9p8r9wsn7pmj2nqbd29ng1p9d";
+    version = "latest";
+    rev = "c69f578add358c1db567f6b46f532dd038d2ade0";
+    hash = "sha256-iFm9yVEIBwngr8/0f9TRS4Uw0hnjrW6ngMRfsWY6TX0=";
   };
 
   crossfire-server = callPackage ./crossfire-server.nix {
