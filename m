From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dezoomify-rs: migrate to new apple-sdk pattern
Date: Sun, 24 Nov 2024 03:21:17 +0000
Message-ID: <358609.patch.225e8ac2a9c0@nixpkgs.nixlore.dev>
In-Reply-To: <358609@nixpkgs.nixlore.dev>
References: <358609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358609/commits/225e8ac2a9c082f56a3806428c3ebd0310ed7f6e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3b8daca28371ca875e0b796c3ff29e438a0c6b09)
---
 pkgs/by-name/de/dezoomify-rs/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/de/dezoomify-rs/package.nix b/pkgs/by-name/de/dezoomify-rs/package.nix
index b8f637088d13..35fa5f60b20a 100644
--- a/pkgs/by-name/de/dezoomify-rs/package.nix
+++ b/pkgs/by-name/de/dezoomify-rs/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitHub,
   darwin,
@@ -19,13 +18,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-0T5zvd78l3ghop/KoIgXYoGssVV9F+ppJV2pWyLnwxo=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (
-    with darwin.apple_sdk.frameworks;
-    [
-      SystemConfiguration
-    ]
-  );
-
   checkFlags = [
     # Tests failing due to networking errors in Nix build environment
     "--skip=local_generic_tiles"
