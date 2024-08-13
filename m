From: "bakaq" <bakaq@bakaq.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scryer-prolog: Remove gmp, libmpc and mprf
Date: Tue, 13 Aug 2024 23:04:29 +0000
Message-ID: <334494.patch.d4e8257c5616@nixpkgs.nixlore.dev>
In-Reply-To: <334494@nixpkgs.nixlore.dev>
References: <334494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334494/commits/d4e8257c561672d7fa29a389e344fe68f768cfc6
X-GitHub-Login: bakaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 0.9.3 Scryer Prolog uses the Rust crate dashu to do
arbitrary precision arithmetic, and so doesn't need these
dependencies anymore.
---
 pkgs/development/compilers/scryer-prolog/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/scryer-prolog/default.nix b/pkgs/development/compilers/scryer-prolog/default.nix
index 7a63db530f96..245d48d1a595 100644
--- a/pkgs/development/compilers/scryer-prolog/default.nix
+++ b/pkgs/development/compilers/scryer-prolog/default.nix
@@ -3,9 +3,6 @@
 , fetchFromGitHub
 , pkg-config
 , openssl
-, gmp
-, libmpc
-, mpfr
 , stdenv
 , darwin
 }:
@@ -25,7 +22,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl gmp libmpc mpfr ]
+  buildInputs = [ openssl ]
                 ++ lib.optionals stdenv.isDarwin [
                   darwin.apple_sdk.frameworks.SystemConfiguration
                 ];
