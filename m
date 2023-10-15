From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ballandpaddle: refactor
Date: Sun, 15 Oct 2023 22:10:09 +0000
Message-ID: <261287.patch.b68a4a19c625@nixpkgs.nixlore.dev>
In-Reply-To: <261287@nixpkgs.nixlore.dev>
References: <261287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261287/commits/b68a4a19c625d4019f7c4a5d4019db8da20caacc
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ball-and-paddle/default.nix | 48 ++++++++++++++++++--------
 pkgs/top-level/aliases.nix             |  1 +
 pkgs/top-level/all-packages.nix        |  2 +-
 3 files changed, 36 insertions(+), 15 deletions(-)

diff --git a/pkgs/games/ball-and-paddle/default.nix b/pkgs/games/ball-and-paddle/default.nix
index a935f3d46863..fa23bf2044ba 100644
--- a/pkgs/games/ball-and-paddle/default.nix
+++ b/pkgs/games/ball-and-paddle/default.nix
@@ -1,4 +1,13 @@
-{ fetchurl, lib, stdenv, SDL, SDL_image, SDL_mixer, SDL_ttf, guile, gettext }:
+{ lib
+, stdenv
+, fetchurl
+, gettext
+, guile
+, SDL
+, SDL_image
+, SDL_mixer
+, SDL_ttf
+}:
 
 stdenv.mkDerivation rec {
   pname = "ballandpaddle";
@@ -6,22 +15,38 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnu/ballandpaddle/ballandpaddle-${version}.tar.gz";
-    sha256 = "0zgpydad0mj7fbkippw3n9hlda6nac084dq5xfbsks9jn1xd30ny";
+    hash = "sha256-3oLRerAy6amX6wU3ggBT1qhGYbKD3xvnckdW0FTz930=";
   };
 
-  buildInputs = [ SDL SDL_image SDL_mixer SDL_ttf guile gettext ];
+  patches = [
+    ./getenv-decl.patch
+  ];
 
-  patches = [ ./getenv-decl.patch ];
-
-  preConfigure = ''
+  postPatch = ''
     sed -i "Makefile.in" \
         -e "s|desktopdir *=.*$|desktopdir = $out/share/applications|g ;
             s|pixmapsdir *=.*$|pixmapsdir = $out/share/pixmaps|g"
   '';
 
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    SDL
+  ];
+
+  buildInputs = [
+    guile
+    SDL
+    SDL_image
+    SDL_mixer
+    SDL_ttf
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-Wno-c++11-narrowing";
+
   meta = {
     description = "GNU Ball and Paddle, an old-fashioned ball and paddle game";
-
     longDescription = ''
       GNU Ball and Paddle is an old-fashioned ball and paddle game
       with a set amount of blocks to destroy on each level, while
@@ -31,15 +56,10 @@ stdenv.mkDerivation rec {
       It now uses GNU Guile for extension and the levels are written
       with Guile.  Follow the example level sets and the documentation.
     '';
-
-    license = lib.licenses.gpl3Plus;
-
     homepage = "https://www.gnu.org/software/ballandpaddle/";
-
-    maintainers = [ ];
-
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.wegank ];
     platforms = lib.platforms.unix;
-
     hydraPlatforms = lib.platforms.linux; # sdl-config times out on darwin
   };
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 737389444634..ebd5ca9c9584 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -83,6 +83,7 @@ mapAliases ({
 
   badtouch = authoscope; # Project was renamed, added 20210626
   baget = throw "'baget' has been removed due to being unmaintained";
+  ballAndPaddle = ballandpaddle; # Added 2023-10-16
   bashInteractive_5 = bashInteractive; # Added 2021-08-20
   bash_5 = bash; # Added 2021-08-20
   bazel_3 = throw "bazel 3 is past end of life as it is not an lts version"; # Added 2023-02-02
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f3087038877..da8a97444738 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37520,7 +37520,7 @@ with pkgs;
 
   azimuth = callPackage ../games/azimuth { };
 
-  ballAndPaddle = callPackage ../games/ball-and-paddle {
+  ballandpaddle = callPackage ../games/ball-and-paddle {
     guile = guile_1_8;
   };
 
