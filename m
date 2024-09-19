From: "Hernan" <hernan@hernancosi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] formatting
Date: Thu, 19 Sep 2024 07:21:37 +0000
Message-ID: <342973.patch.330bad07d759@nixpkgs.nixlore.dev>
In-Reply-To: <342973@nixpkgs.nixlore.dev>
References: <342973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342973/commits/330bad07d7595c82abf6063d4b07f69ab2ed5642
X-GitHub-Login: kodek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code2prompt/package.nix | 27 ++++++++-----------------
 1 file changed, 8 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/co/code2prompt/package.nix b/pkgs/by-name/co/code2prompt/package.nix
index 2dd2ba911410..3305dcf67616 100644
--- a/pkgs/by-name/co/code2prompt/package.nix
+++ b/pkgs/by-name/co/code2prompt/package.nix
@@ -1,12 +1,4 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  pkg-config,
-  openssl,
-  perl,
-  stdenv,
-  darwin,
+{ lib, fetchFromGitHub, rustPlatform, pkg-config, openssl, perl, stdenv, darwin,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -20,9 +12,7 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-ESgSMkid92ojTcT/iPskz7S4dJQnigtxdj5IlS4xvhc=";
   };
 
-  cargoLock = {
-    lockFile = ./Cargo.lock;
-  };
+  cargoLock = { lockFile = ./Cargo.lock; };
 
   postPatch = ''
     # src is missing Cargo.lock
@@ -31,15 +21,14 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ pkg-config perl ];
 
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.isDarwin [
-      darwin.apple_sdk.frameworks.Security
-      darwin.apple_sdk.frameworks.AppKit
-    ];
+  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.AppKit
+  ];
 
   meta = {
-    description = "A CLI tool that converts your codebase into a single LLM prompt with a source tree, prompt templating, and token counting";
+    description =
+      "A CLI tool that converts your codebase into a single LLM prompt with a source tree, prompt templating, and token counting";
     homepage = "https://github.com/mufeedvh/code2prompt";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ heisfer ];
