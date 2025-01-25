From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sub-batch: remove alass support
Date: Sat, 25 Jan 2025 10:23:25 +0000
Message-ID: <376639.patch.5e283de2cc71@nixpkgs.nixlore.dev>
In-Reply-To: <376639@nixpkgs.nixlore.dev>
References: <376639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376639/commits/5e283de2cc715684f5edabe67597ba9ac6bebcc0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alass is going to be removed for being abandoned upstream.
---
 pkgs/by-name/su/sub-batch/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/su/sub-batch/package.nix b/pkgs/by-name/su/sub-batch/package.nix
index 0cfeddd572db..e48e1c42646f 100644
--- a/pkgs/by-name/su/sub-batch/package.nix
+++ b/pkgs/by-name/su/sub-batch/package.nix
@@ -3,8 +3,6 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  makeWrapper,
-  alass,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -20,12 +18,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-tOY3aLpU08Tg/IT+usS2DNO0Q1aD0bvURmNJmHcJkgI=";
 
-  nativeBuildInputs = [ makeWrapper ];
-
-  postInstall = ''
-    wrapProgram "$out/bin/sub-batch" --prefix PATH : "${lib.makeBinPath [ alass ]}"
-  '';
-
   meta = with lib; {
     description = "Match and rename subtitle files to video files and perform other batch operations on subtitle files";
     homepage = "https://github.com/kl/sub-batch";
