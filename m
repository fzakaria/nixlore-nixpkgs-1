From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocksndiamonds: unreak cross
Date: Thu, 01 May 2025 11:04:58 +0000
Message-ID: <403281.patch.1f8a032588e2@nixpkgs.nixlore.dev>
In-Reply-To: <403281@nixpkgs.nixlore.dev>
References: <403281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403281/commits/1f8a032588e2189d6ef47e31a89b3de85426db19
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rocksndiamonds/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rocksndiamonds/package.nix b/pkgs/by-name/ro/rocksndiamonds/package.nix
index 503c9819db46..4f99b05f6a4c 100644
--- a/pkgs/by-name/ro/rocksndiamonds/package.nix
+++ b/pkgs/by-name/ro/rocksndiamonds/package.nix
@@ -32,6 +32,11 @@ stdenv.mkDerivation rec {
     ];
   };
 
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    SDL2 # sdl2-config
+  ];
   buildInputs = [
     SDL2
     SDL2_image
@@ -40,6 +45,10 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
+  preConfigure = ''
+    makeFlagsArray+=("CC=$CC" "AR=$AR" "RANLIB=$RANLIB")
+  '';
+
   preBuild = ''
     dataDir="$out/share/rocksndiamonds"
     appendToVar makeFlags "BASE_PATH=$dataDir"
@@ -59,7 +68,9 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  enableParallelBuilding = true;
+  # flaky with parallel building
+  # ranlib: game_bd.a: error reading bd_caveengine.o: file truncated
+  enableParallelBuilding = false;
 
   meta = with lib; {
     description = "Scrolling tile-based arcade style puzzle game";
