From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] so: adopt and rework
Date: Fri, 23 Aug 2024 21:36:20 +0000
Message-ID: <336874.patch.0fde31852888@nixpkgs.nixlore.dev>
In-Reply-To: <336874@nixpkgs.nixlore.dev>
References: <336874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336874/commits/0fde31852888cd24aaece756797cbe9b13f0c58f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- get rid of rec
- strictDeps
- nixfmt-rfc-style
- meta.changelog
---
 pkgs/by-name/so/so/package.nix | 40 ++++++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/so/so/package.nix b/pkgs/by-name/so/so/package.nix
index 67eaaefdea97..30b769bae65f 100644
--- a/pkgs/by-name/so/so/package.nix
+++ b/pkgs/by-name/so/so/package.nix
@@ -1,32 +1,48 @@
-{ lib, stdenv, rustPlatform, fetchFromGitHub, openssl, pkg-config, libiconv, darwin }:
+{
+  lib,
+  darwin,
+  fetchFromGitHub,
+  libiconv,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+}:
 
 let
   inherit (darwin.apple_sdk.frameworks) Security;
+  version = "0.4.9";
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "so";
-  version = "0.4.9";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "samtay";
-    repo = pname;
+    repo = "so";
     rev = "v${version}";
-    sha256 = "sha256-4IZNOclQj3ZLE6WRddn99CrV8OoyfkRBXnA4oEyMxv8=";
+    hash = "sha256-4IZNOclQj3ZLE6WRddn99CrV8OoyfkRBXnA4oEyMxv8=";
   };
 
   cargoHash = "sha256-hHXA/n/HQeBaD4QZ2b6Okw66poBRwNTpQWF0qBhLp/o=";
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [
-    libiconv Security
-  ];
 
-  meta = with lib; {
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.isDarwin [
+      libiconv
+      Security
+    ];
+
+  strictDeps = true;
+
   meta = {
-    description = "TUI interface to the StackExchange network";
-    mainProgram = "so";
     homepage = "https://github.com/samtay/so";
+    description = "TUI to StackExchange network";
+    changelog = "https://github.com/samtay/so/blob/main/CHANGELOG.md";
+    mainProgram = "so";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
   };
 }
