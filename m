From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqld: remove redundant cargoHash
Date: Sat, 25 Jan 2025 07:40:03 +0000
Message-ID: <376603.patch.01b90c8042d9@nixpkgs.nixlore.dev>
In-Reply-To: <376603@nixpkgs.nixlore.dev>
References: <376603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376603/commits/01b90c8042d9b0bad070eadb88d1ad57a334c752
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is obviously here by mistake.  cargoLock takes precedence over
cargoHash, so removing this should be a non-functional change, despite
the rebuild.
---
 pkgs/by-name/sq/sqld/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqld/package.nix b/pkgs/by-name/sq/sqld/package.nix
index 79c52798c6b8..e67a95377c82 100644
--- a/pkgs/by-name/sq/sqld/package.nix
+++ b/pkgs/by-name/sq/sqld/package.nix
@@ -28,8 +28,6 @@ rustPlatform.buildRustPackage rec {
     "sqld"
   ];
 
-  cargoHash = "";
-
   cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes = {
