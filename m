From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] formatjson5: add passthru.update-script
Date: Thu, 29 Aug 2024 08:49:16 +0000
Message-ID: <338136.patch.ff236364ef93@nixpkgs.nixlore.dev>
In-Reply-To: <338136@nixpkgs.nixlore.dev>
References: <338136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338136/commits/ff236364ef93ceea0b32f2ca03658058142c6f17
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/fo/formatjson5/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fo/formatjson5/package.nix b/pkgs/by-name/fo/formatjson5/package.nix
index 6adfece33862..852b4096254c 100644
--- a/pkgs/by-name/fo/formatjson5/package.nix
+++ b/pkgs/by-name/fo/formatjson5/package.nix
@@ -1,8 +1,10 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, stdenv
-, darwin
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  darwin,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,13 +21,9 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-zPgaZPDyNVPmBXz6QwOYnmh/sbJ8aPST8znLMfIWejk=";
 
-  buildInputs = lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.Security
-  ];
+  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
 
-  cargoBuildFlags = [
-    "--example formatjson5"
-  ];
+  cargoBuildFlags = [ "--example formatjson5" ];
 
   postInstall =
     let
@@ -35,6 +33,8 @@ rustPlatform.buildRustPackage rec {
       install -D target/${cargoTarget}/release/examples/formatjson5 $out/bin/formatjson5
     '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "JSON5 formatter";
     homepage = "https://github.com/google/json5format";
