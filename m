From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/50] c2patool: format rfc style
Date: Wed, 13 Nov 2024 01:03:08 +0000
Message-ID: <355564.patch.af15a379bc1c@nixpkgs.nixlore.dev>
In-Reply-To: <355564@nixpkgs.nixlore.dev>
References: <355564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355564/commits/af15a379bc1cbde77ea7bf2a628a7e1f7e8b412b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c2/c2patool/package.nix | 38 +++++++++++++++-------------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/c2/c2patool/package.nix b/pkgs/by-name/c2/c2patool/package.nix
index 2db626a57851..b86ab21f944d 100644
--- a/pkgs/by-name/c2/c2patool/package.nix
+++ b/pkgs/by-name/c2/c2patool/package.nix
@@ -1,12 +1,13 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rustPlatform
-, libiconv
-, darwin
-, openssl
-, pkg-config
-, git
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  libiconv,
+  darwin,
+  openssl,
+  pkg-config,
+  git,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "c2patool";
@@ -28,13 +29,13 @@ rustPlatform.buildRustPackage rec {
     git
     pkg-config
   ];
-  buildInputs = [
-    openssl
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin [
-    libiconv
-    darwin.apple_sdk.frameworks.CoreServices
-    darwin.apple_sdk.frameworks.Carbon
-  ];
+  buildInputs =
+    [ openssl ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin [
+      libiconv
+      darwin.apple_sdk.frameworks.CoreServices
+      darwin.apple_sdk.frameworks.Carbon
+    ];
 
   checkFlags = [
     # These tests rely on additional executables to be compiled to "target/debug/".
@@ -59,7 +60,10 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Command line tool for displaying and adding C2PA manifests";
     homepage = "https://github.com/contentauth/c2patool";
-    license = with licenses; [ asl20 /* or */ mit ];
+    license = with licenses; [
+      asl20 # or
+      mit
+    ];
     maintainers = with maintainers; [ ok-nick ];
     mainProgram = "c2patool";
   };
