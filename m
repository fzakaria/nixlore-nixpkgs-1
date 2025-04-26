From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] evcxr: small improvements
Date: Sat, 26 Apr 2025 23:32:02 +0000
Message-ID: <402167.patch.687ebf4459df@nixpkgs.nixlore.dev>
In-Reply-To: <402167@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167/commits/687ebf4459dfbd2e278505fc84c3c1cccdd0a93e
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use finalAttrs
- remove `with lib;`
- sort deps
---
 pkgs/by-name/ev/evcxr/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
index 707a02fb2302..3ac0a2963e1e 100644
--- a/pkgs/by-name/ev/evcxr/package.nix
+++ b/pkgs/by-name/ev/evcxr/package.nix
@@ -1,27 +1,27 @@
 {
-  cargo,
+  lib,
+  stdenv,
+  rustPlatform,
   fetchFromGitHub,
   makeWrapper,
   pkg-config,
-  rustPlatform,
-  lib,
-  stdenv,
+  cmake,
+  libiconv,
+  cargo,
   gcc,
   mold,
   rustc,
-  cmake,
-  libiconv,
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "evcxr";
   version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "evcxr";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-8PjZFWUH76QrA8EI9Cx0sBCzocvSmnp84VD7Nv9QMc8=";
   };
 
@@ -85,14 +85,14 @@ rustPlatform.buildRustPackage rec {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Evaluation context for Rust";
     homepage = "https://github.com/google/evcxr";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       protoben
       ma27
     ];
     mainProgram = "evcxr";
   };
-}
+})
