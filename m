From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] cargo-feature: use new darwin sdk pattern
Date: Wed, 04 Dec 2024 15:02:44 +0000
Message-ID: <361784.patch.fc0bc41321d8@nixpkgs.nixlore.dev>
In-Reply-To: <361784@nixpkgs.nixlore.dev>
References: <361784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361784/commits/fc0bc41321d8f1c99c8949e0df49ca669280781f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7bc42ab29b9a68d1fdd5dfd40ac3f487049e27a5)
---
 pkgs/by-name/ca/cargo-feature/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-feature/package.nix b/pkgs/by-name/ca/cargo-feature/package.nix
index 469099900219..3dda99f542f1 100644
--- a/pkgs/by-name/ca/cargo-feature/package.nix
+++ b/pkgs/by-name/ca/cargo-feature/package.nix
@@ -2,8 +2,6 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  stdenv,
-  libiconv,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,8 +17,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-8qrpW/gU7BvxN3nSbFWhbgu5bwsdzYZTS3w3kcwsGbU=";
 
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin libiconv;
-
   checkFlags = [
     # The following tests require empty CARGO_BUILD_TARGET env variable, but we
     # set it ever since https://github.com/NixOS/nixpkgs/pull/298108.
