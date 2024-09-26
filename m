From: "Caique Figueiredo" <caiquefig95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] asm-lsp: add support for darwin
Date: Thu, 26 Sep 2024 02:27:00 +0000
Message-ID: <344556.patch.bc15896be2df@nixpkgs.nixlore.dev>
In-Reply-To: <344556@nixpkgs.nixlore.dev>
References: <344556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344556/commits/bc15896be2dfa30f2fb83a06835ac64f98ad327e
X-GitHub-Login: caiquefigueiredo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asm-lsp/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/asm-lsp/package.nix b/pkgs/by-name/as/asm-lsp/package.nix
index 377abd03d3b0..b323424bbf6e 100644
--- a/pkgs/by-name/as/asm-lsp/package.nix
+++ b/pkgs/by-name/as/asm-lsp/package.nix
@@ -1,8 +1,11 @@
 { lib
+, stdenv
 , rustPlatform
 , fetchFromGitHub
 , pkg-config
 , openssl
+, darwin
+, libiconv
 }:
 let
   pname = "asm-lsp";
@@ -24,6 +27,9 @@ rustPlatform.buildRustPackage {
 
   buildInputs = [
     openssl
+  ] ++ lib.optionals stdenv.buildPlatform.isDarwin [
+    darwin.apple_sdk.frameworks.SystemConfiguration
+    libiconv
   ];
 
   cargoHash = "sha256-AtCnYOOtViMpg+rz8miuBZg1pENBPaf9kamSPaVUyiw=";
@@ -39,6 +45,6 @@ rustPlatform.buildRustPackage {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ NotAShelf ];
     mainProgram = "asm-lsp";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
