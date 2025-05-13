From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeciv: 3.1.4 -> 3.1.5
Date: Tue, 13 May 2025 18:57:45 +0000
Message-ID: <406820.patch.35e29819e3cc@nixpkgs.nixlore.dev>
In-Reply-To: <406820@nixpkgs.nixlore.dev>
References: <406820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406820/commits/35e29819e3cc0c2b7ff0822602fac0b39bb6c383
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/games/freeciv/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/freeciv/default.nix b/pkgs/games/freeciv/default.nix
index 13154fab62d8..19bc95582e47 100644
--- a/pkgs/games/freeciv/default.nix
+++ b/pkgs/games/freeciv/default.nix
@@ -18,7 +18,6 @@
   SDL2_image,
   SDL2_ttf,
   SDL2_gfx,
-  libX11,
   freetype,
   fluidsynth,
   sdl2Client ? false,
@@ -35,13 +34,13 @@
 
 stdenv.mkDerivation rec {
   pname = "freeciv";
-  version = "3.1.4";
+  version = "3.1.5";
 
   src = fetchFromGitHub {
     owner = "freeciv";
     repo = "freeciv";
     rev = "R${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-lT3sXD5lFjG/63eBXEG+rU9idem/8kXfUXj6iB3AGOg=";
+    hash = "sha256-+kAV9Jz0aQpzeVUFp3so+rYbWOn52NuxRwE8kP5hzM8=";
   };
 
   postPatch = ''
@@ -79,7 +78,6 @@ stdenv.mkDerivation rec {
       SDL2_image
       SDL2_ttf
       SDL2_gfx
-      libX11 # can be removed when https://github.com/freeciv/freeciv/commit/00a9d69fa38d8618893e1eaad2830abb395ef25b is tagged, likely in 3.2.0
       freetype
       fluidsynth
     ]
