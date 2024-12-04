From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] cargo-unfmt: use new darwin sdk pattern
Date: Wed, 04 Dec 2024 15:02:45 +0000
Message-ID: <361784.patch.0adf85773942@nixpkgs.nixlore.dev>
In-Reply-To: <361784@nixpkgs.nixlore.dev>
References: <361784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361784/commits/0adf857739425571d22c78b1f2c65cea44c00ade
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f5a35dd142da7431db2c7a1a8592656ef37dd4d0)
---
 pkgs/by-name/ca/cargo-unfmt/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-unfmt/package.nix b/pkgs/by-name/ca/cargo-unfmt/package.nix
index e53cc07c330c..42a1ea9b57f8 100644
--- a/pkgs/by-name/ca/cargo-unfmt/package.nix
+++ b/pkgs/by-name/ca/cargo-unfmt/package.nix
@@ -1,9 +1,6 @@
 { lib
-, stdenv
 , fetchFromGitHub
 , rustPlatform
-, darwin
-, libiconv
 }:
 
 rustPlatform.buildRustPackage {
@@ -19,8 +16,6 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-mMeHTYCUIZR3jVvTxfyH4I9wGfUdCWcyn9djnksAY8k=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv darwin.apple_sdk.frameworks.Security ];
-
   # Doc tests are broken on 0.3.3
   doCheck = false;
 
