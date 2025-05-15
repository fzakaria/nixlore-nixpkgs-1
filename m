From: "NTBBloodbath" <bloodbathalchemist@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] penpot-desktop: 0.14.1 -> 0.18.1
Date: Thu, 15 May 2025 12:03:50 +0000
Message-ID: <407337.patch.d64e2ada3bf1@nixpkgs.nixlore.dev>
In-Reply-To: <407337@nixpkgs.nixlore.dev>
References: <407337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407337/commits/d64e2ada3bf12c55704344e6a4f55a1664bd4f49
X-GitHub-Login: NTBBloodbath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/penpot-desktop/package.nix | 24 ++++++----------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/pe/penpot-desktop/package.nix b/pkgs/by-name/pe/penpot-desktop/package.nix
index 3aff2e291caf..3c691db155ea 100644
--- a/pkgs/by-name/pe/penpot-desktop/package.nix
+++ b/pkgs/by-name/pe/penpot-desktop/package.nix
@@ -2,31 +2,29 @@
   lib,
   buildNpmPackage,
   copyDesktopItems,
-  electron_36,
+  electron,
   fetchFromGitHub,
   jq,
   makeDesktopItem,
   makeWrapper,
-  nodejs_22,
-  docker,
+  nodejs_24,
   stdenv,
 }:
 
 let
   description = "Unofficial desktop application for the open-source design tool, Penpot";
   icon = "penpot";
-  nodejs = nodejs_22;
-  electron = electron_36;
+  nodejs = nodejs_24;
 in
 buildNpmPackage rec {
   pname = "penpot-desktop";
-  version = "0.14.1";
+  version = "0.18.1";
 
   src = fetchFromGitHub {
     owner = "author-more";
     repo = "penpot-desktop";
     tag = "v${version}";
-    hash = "sha256-wrSiQoQXpZuyV2llhz2n6ad5xm1Jp5hDCbuW9jKO1d4=";
+    hash = "sha256-MxkdGifPaakhX/tLHiD7Y6xCe3cZ7ELiAhD7GSmdtvk=";
   };
 
   makeCacheWritable = true;
@@ -34,7 +32,7 @@ buildNpmPackage rec {
     "--engine-strict"
     "--legacy-peer-deps"
   ];
-  npmDepsHash = "sha256-OJcGPWp5FEhOIdB4MVw9OeqIJivEAoLNEYHepRbylwU=";
+  npmDepsHash = "sha256-zOoED2WKfiDgfWQDgRrr7Gf09GbSFK+8rOsNr8VQpgY=";
   # Do not run the default build script as it leads to errors caused by the electron-builder configuration
   dontNpmBuild = true;
 
@@ -86,16 +84,6 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
-  # Required for being able to self-host penpot
-  postFixup = ''
-    wrapProgram $out/bin/penpot-desktop \
-      --set PATH ${
-        lib.makeBinPath [
-          docker
-        ]
-      }
-  '';
-
   desktopItems = [
     (makeDesktopItem {
       name = "Penpot";
