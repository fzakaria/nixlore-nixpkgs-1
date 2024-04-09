From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kakoune-lsp: nixfmt
Date: Tue, 09 Apr 2024 05:52:58 +0000
Message-ID: <302761.patch.d176239d50cb@nixpkgs.nixlore.dev>
In-Reply-To: <302761@nixpkgs.nixlore.dev>
References: <302761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302761/commits/d176239d50cb268e2dfe63e44a1da2b976c17c71
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kakoune-lsp/package.nix | 36 +++++++++++++++++++------
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ka/kakoune-lsp/package.nix b/pkgs/by-name/ka/kakoune-lsp/package.nix
index a13c2bf6bd73..8dc64d99c288 100644
--- a/pkgs/by-name/ka/kakoune-lsp/package.nix
+++ b/pkgs/by-name/ka/kakoune-lsp/package.nix
@@ -1,8 +1,13 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, substituteAll, perl
-, stdenv, CoreServices, Security, SystemConfiguration
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  substituteAll,
+  perl,
+  stdenv,
+  CoreServices,
+  Security,
+  SystemConfiguration,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -25,13 +30,28 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-XnhYODMzqInwbgM8wveY048sljZ8OKw4hLYJG5h8Twc=";
 
-  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices Security SystemConfiguration ];
+  buildInputs = lib.optionals stdenv.isDarwin [
+    CoreServices
+    Security
+    SystemConfiguration
+  ];
 
   meta = {
     description = "Kakoune Language Server Protocol Client";
     homepage = "https://github.com/kakoune-lsp/kakoune-lsp";
-    license = with lib.licenses; [ unlicense /* or */ mit ];
-    maintainers = with lib.maintainers; [ philiptaron spacekookie poweredbypie ];
+
+    # See https://github.com/kakoune-lsp/kakoune-lsp/commit/55dfc83409b9b7d3556bacda8ef8b71fc33b58cd
+    license = with lib.licenses; [
+      unlicense
+      mit
+    ];
+
+    maintainers = with lib.maintainers; [
+      philiptaron
+      spacekookie
+      poweredbypie
+    ];
+
     mainProgram = "kak-lsp";
   };
 }
