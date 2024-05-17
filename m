From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] blockattack: refactor
Date: Fri, 17 May 2024 18:21:38 +0000
Message-ID: <312500.patch.9d511f87c8ce@nixpkgs.nixlore.dev>
In-Reply-To: <312500@nixpkgs.nixlore.dev>
References: <312500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312500/commits/9d511f87c8ce76adcdb8299a236b7815c8054044
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs
- strictDeps
- split outputs
- no nested with in meta
- updateScript
---
 pkgs/by-name/bl/blockattack/package.nix | 34 +++++++++++++++++--------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/bl/blockattack/package.nix b/pkgs/by-name/bl/blockattack/package.nix
index d59b93ae600c..c76d149eed18 100644
--- a/pkgs/by-name/bl/blockattack/package.nix
+++ b/pkgs/by-name/bl/blockattack/package.nix
@@ -1,30 +1,32 @@
 { lib
-, stdenv
-, fetchFromGitHub
 , SDL2
 , SDL2_image
 , SDL2_mixer
 , SDL2_ttf
 , boost
 , cmake
+, fetchFromGitHub
 , gettext
+, gitUpdater
 , physfs
 , pkg-config
+, stdenv
 , zip
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "blockattack";
   version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "blockattack";
     repo = "blockattack-game";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-2oKesdr2eNZhDlGrFRiH5/8APFkGJfxPCNvzFoIumdQ=";
   };
 
   nativeBuildInputs = [
+    SDL2
     cmake
     pkg-config
     gettext
@@ -41,19 +43,31 @@ stdenv.mkDerivation rec {
     physfs
   ];
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  strictDeps = true;
+
   preConfigure = ''
     patchShebangs packdata.sh source/misc/translation/*.sh
     chmod +x ./packdata.sh
     ./packdata.sh
   '';
 
-  meta = with lib; {
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
     homepage = "https://blockattack.net/";
     description = "An open source clone of Panel de Pon (aka Tetris Attack)";
-    mainProgram = "blockattack";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.unix;
     broken = stdenv.isDarwin;
+    changelog = "https://github.com/blockattack/blockattack-game/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [ gpl2Plus ];
+    mainProgram = "blockattack";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    inherit (SDL2.meta) platforms;
   };
-}
+})
