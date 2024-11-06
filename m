From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] asm-lsp: migrate to new apple sdk structure
Date: Wed, 06 Nov 2024 22:43:39 +0000
Message-ID: <354097.patch.8f355174381f@nixpkgs.nixlore.dev>
In-Reply-To: <354097@nixpkgs.nixlore.dev>
References: <354097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354097/commits/8f355174381f6baff8d34616a65f65f7f85f10bf
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asm-lsp/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/as/asm-lsp/package.nix b/pkgs/by-name/as/asm-lsp/package.nix
index 08da3009f6bb..28b97237e0f9 100644
--- a/pkgs/by-name/as/asm-lsp/package.nix
+++ b/pkgs/by-name/as/asm-lsp/package.nix
@@ -5,8 +5,6 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
-  darwin,
-  libiconv,
 }:
 let
   pname = "asm-lsp";
@@ -24,12 +22,7 @@ rustPlatform.buildRustPackage {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.buildPlatform.isDarwin [
-      darwin.apple_sdk.frameworks.SystemConfiguration
-      libiconv
-    ];
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ openssl ];
 
   cargoHash = "sha256-AtCnYOOtViMpg+rz8miuBZg1pENBPaf9kamSPaVUyiw=";
 
