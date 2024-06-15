From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pest-ide-tools: remove openssl dependency
Date: Sat, 15 Jun 2024 13:58:11 +0000
Message-ID: <320064.patch.7bca48ca00b2@nixpkgs.nixlore.dev>
In-Reply-To: <320064@nixpkgs.nixlore.dev>
References: <320064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320064/commits/7bca48ca00b20e8ae74c8a2a467a4c08f6e693f4
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssl was dropped in favor of rustls in 0.3.9
https://github.com/pest-parser/pest-ide-tools/commit/7d6d1ef59a386e30d5e7bb7ced4d7bd1c75101b7
---
 pkgs/development/tools/misc/pest-ide-tools/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/tools/misc/pest-ide-tools/default.nix b/pkgs/development/tools/misc/pest-ide-tools/default.nix
index d71155bd6711..39cf9890725c 100644
--- a/pkgs/development/tools/misc/pest-ide-tools/default.nix
+++ b/pkgs/development/tools/misc/pest-ide-tools/default.nix
@@ -3,8 +3,6 @@
 , fetchFromGitHub
 , rustPlatform
 , nix-update-script
-, pkg-config
-, openssl
 , darwin
 }:
 
@@ -19,10 +17,7 @@ rustPlatform.buildRustPackage rec {
     rev = "v${version}";
     sha256 = "sha256-12/FndzUbUlgcYcwMT1OfamSKgy2q+CvtGyx5YY4IFQ=";
   };
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    openssl
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk.frameworks.Security
   ];
 
