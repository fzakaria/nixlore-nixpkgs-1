From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.pygame-ce: use 'sdlLibs' from SDL2 package to prevent mismatched dependencies
Date: Wed, 14 May 2025 21:38:43 +0000
Message-ID: <407174.patch.3d0a70d87f31@nixpkgs.nixlore.dev>
In-Reply-To: <407174@nixpkgs.nixlore.dev>
References: <407174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407174/commits/3d0a70d87f3189c0509c69b20676f3abc489adce
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame-ce/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
index 3df97d3af92d..d333063289c7 100644
--- a/pkgs/development/python-modules/pygame-ce/default.nix
+++ b/pkgs/development/python-modules/pygame-ce/default.nix
@@ -19,9 +19,6 @@
   libX11,
   portmidi,
   SDL2_classic,
-  SDL2_classic_image,
-  SDL2_classic_mixer,
-  SDL2_classic_ttf,
   numpy,
 
   pygame-gui,
@@ -99,9 +96,9 @@ buildPythonPackage rec {
     libpng
     portmidi
     SDL2_classic
-    (SDL2_classic_image.override { enableSTB = false; })
-    SDL2_classic_mixer
-    SDL2_classic_ttf
+    (SDL2_classic.sdlLibs.SDL2_image.override { enableSTB = false; })
+    SDL2_classic.sdlLibs.SDL2_mixer
+    SDL2_classic.sdlLibs.SDL2_ttf
   ];
 
   nativeCheckInputs = [
