From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flood-for-transmission: reformat with nixpkgs-rfc-style
Date: Sat, 16 Nov 2024 20:50:14 +0000
Message-ID: <356559.patch.a7baf034f3e1@nixpkgs.nixlore.dev>
In-Reply-To: <356559@nixpkgs.nixlore.dev>
References: <356559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356559/commits/a7baf034f3e1589da453337fcfd3078fd73d7c7e
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flood-for-transmission/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
index c3f4c5406a55..d48b3fd46bf2 100644
--- a/pkgs/by-name/fl/flood-for-transmission/package.nix
+++ b/pkgs/by-name/fl/flood-for-transmission/package.nix
@@ -1,7 +1,8 @@
 # To use this package, use: `services.transmission.webHome = pkgs.flood-for-transmission;`
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
 }:
 
 buildNpmPackage rec {
@@ -17,6 +18,8 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-BKr4Gm3bTFnxgv4HlPclr8+c6jDVPFFbGXvpk5t8/X4=";
 
+  strictDeps = true;
+
   installPhase = ''
     runHook preInstall
 
@@ -28,8 +31,9 @@ buildNpmPackage rec {
   meta = with lib; {
     description = "Flood clone for Transmission";
     homepage = "https://github.com/johman10/flood-for-transmission";
-    maintainers = with maintainers; [ al3xtjames ];
+    downloadPage = "https://github.com/johman10/flood-for-transmission/releases";
     license = licenses.gpl3Only;
+    maintainers = with maintainers; [ al3xtjames ];
     platforms = platforms.all;
   };
 }
