From: "John Sullivan" <john.t.sullivan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llm-ls: fix darwin build
Date: Wed, 13 Dec 2023 16:42:23 +0000
Message-ID: <274012.patch.88b140947e58@nixpkgs.nixlore.dev>
In-Reply-To: <274012@nixpkgs.nixlore.dev>
References: <274012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274012/commits/88b140947e587712d3e97da9c800dd0aa36c5dca
X-GitHub-Login: JackSullivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #273596
---
 pkgs/by-name/ll/llm-ls/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ll/llm-ls/package.nix b/pkgs/by-name/ll/llm-ls/package.nix
index a29db52765a5..61a16473c8fe 100644
--- a/pkgs/by-name/ll/llm-ls/package.nix
+++ b/pkgs/by-name/ll/llm-ls/package.nix
@@ -1,13 +1,9 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-}:
+{ lib, stdenv, darwin, rustPlatform, fetchFromGitHub }:
 
 let
   pname = "llm-ls";
   version = "0.4.0";
-in
-rustPlatform.buildRustPackage {
+in rustPlatform.buildRustPackage {
   inherit pname version;
 
   src = fetchFromGitHub {
@@ -19,13 +15,19 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-Z6BO4kDtlIrVdDk1fiwyelpu1rj7e4cibgFZRsl1pfA=";
 
+  buildInputs =
+    lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
+
+  NIX_CFLAGS_COMPILE = lib.optionals (stdenv.cc.isClang && stdenv.isDarwin) [
+    "-fno-lto" # work around https://github.com/NixOS/nixpkgs/issues/19098
+  ];
+
   meta = with lib; {
     description = "LSP server leveraging LLMs for code completion (and more?)";
     homepage = "https://github.com/huggingface/llm-ls";
     license = licenses.asl20;
     maintainers = with maintainers; [ jfvillablanca ];
     platforms = platforms.all;
-    badPlatforms = platforms.darwin;
     mainProgram = "llm-ls";
   };
 }
