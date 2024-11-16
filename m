From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cargo-tauri: remove version test
Date: Sat, 16 Nov 2024 23:21:25 +0000
Message-ID: <356597.patch.bbd9078ecc5d@nixpkgs.nixlore.dev>
In-Reply-To: <356597@nixpkgs.nixlore.dev>
References: <356597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356597/commits/bbd9078ecc5db686bee8ec0d2efe7b2771639e62
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not reliably update their crate versions for each tag

(cherry picked from commit a36b0ec048a1079c4395b0f353746e30914d0d4d)
---
 pkgs/by-name/ca/cargo-tauri/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index 351d760509c4..aa4fbe069ad1 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -9,7 +9,6 @@
   nix-update-script,
   openssl,
   pkg-config,
-  testers,
   webkitgtk_4_1,
 }:
 
@@ -49,7 +48,6 @@ rustPlatform.buildRustPackage rec {
 
     tests = {
       hook = callPackage ./test-app.nix { };
-      version = testers.testVersion { package = cargo-tauri; };
     };
 
     updateScript = nix-update-script {
