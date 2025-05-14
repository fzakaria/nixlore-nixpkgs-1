From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.pygame: use 'sdlLibs' from SDL2 package to prevent mismatched dependencies
Date: Wed, 14 May 2025 21:38:42 +0000
Message-ID: <407174.patch.235f22a4a80a@nixpkgs.nixlore.dev>
In-Reply-To: <407174@nixpkgs.nixlore.dev>
References: <407174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407174/commits/235f22a4a80adef0c92d62f03d630963e8a5c06f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pygame/default.nix b/pkgs/development/python-modules/pygame/default.nix
index ef53e32126bc..0e7427b5a8a0 100644
--- a/pkgs/development/python-modules/pygame/default.nix
+++ b/pkgs/development/python-modules/pygame/default.nix
@@ -21,9 +21,6 @@
   libpng,
   libX11,
   portmidi,
-  SDL2_classic_image,
-  SDL2_classic_mixer,
-  SDL2_classic_ttf,
 }:
 
 buildPythonPackage rec {
@@ -87,9 +84,9 @@ buildPythonPackage rec {
     libX11
     portmidi
     SDL2_classic
-    (SDL2_classic_image.override { enableSTB = false; })
-    SDL2_classic_mixer
-    SDL2_classic_ttf
+    (SDL2_classic.sdlLibs.SDL2_image.override { enableSTB = false; })
+    SDL2_classic.sdlLibs.SDL2_mixer
+    SDL2_classic.sdlLibs.SDL2_ttf
   ];
 
   preConfigure = ''
