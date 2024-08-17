From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sanjuuni: add update script
Date: Sat, 17 Aug 2024 22:07:17 +0000
Message-ID: <335475.patch.3f8ab8fb2dbb@nixpkgs.nixlore.dev>
In-Reply-To: <335475@nixpkgs.nixlore.dev>
References: <335475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335475/commits/3f8ab8fb2dbb90e22ab49bd834fdfd094aadfb22
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related discussion:
https://github.com/NixOS/nixpkgs/pull/323251#pullrequestreview-2176565501
---
 pkgs/by-name/sa/sanjuuni/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sanjuuni/package.nix b/pkgs/by-name/sa/sanjuuni/package.nix
index 413c8b2f4695..231714941462 100644
--- a/pkgs/by-name/sa/sanjuuni/package.nix
+++ b/pkgs/by-name/sa/sanjuuni/package.nix
@@ -7,6 +7,7 @@
   poco,
   ocl-icd,
   opencl-clhpp,
+  gitUpdater,
   callPackage,
 }:
 
@@ -38,8 +39,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.tests = {
-    run-on-nixos-artwork = callPackage ./tests/run-on-nixos-artwork.nix { };
+  passthru = {
+    tests = {
+      run-on-nixos-artwork = callPackage ./tests/run-on-nixos-artwork.nix { };
+    };
+    updateScript = gitUpdater { };
   };
 
   meta = with lib; {
