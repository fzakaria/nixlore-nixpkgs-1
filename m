From: "Celio Grand" <celiogrand@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tuxguitar: fix start script
Date: Thu, 21 Nov 2024 12:55:02 +0000
Message-ID: <357890.patch.c47b1906d3ad@nixpkgs.nixlore.dev>
In-Reply-To: <357890@nixpkgs.nixlore.dev>
References: <357890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357890/commits/c47b1906d3adf3ba71dc98acb523caf5f3367b5a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 810fcd88f8c03a91384c72e562cbc1353e2daf7b)
---
 pkgs/by-name/tu/tuxguitar/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index e8df3929fc6f..bbea8d4dea70 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -10,6 +10,8 @@
   fluidsynth,
   libpulseaudio,
   lilv,
+  which,
+  wrapGAppsHook,
   nixosTests,
 }:
 
@@ -22,8 +24,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-FD1+7jV69E9AfTczjD6DOGD+pPlscg4o8A9ADBUM9B4=";
   };
 
+  buildInputs = [
+    which
+  ];
+
   nativeBuildInputs = [
     makeWrapper
+    wrapGAppsHook
   ];
 
   installPhase = ''
@@ -36,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/share $out/bin/share
 
     wrapProgram $out/bin/tuxguitar \
-      --set JAVA "${jre}/bin/java" \
+      --set PATH "$PATH:${jre}/bin" \
       --prefix LD_LIBRARY_PATH : "$out/lib/:${
         lib.makeLibraryPath [
           swt
