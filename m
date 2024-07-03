From: =?utf-8?q?Jalil_David_Salam=C3=A9_Messina?= <jalil.salame@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mdbook: format with nixfmt-rfc-style
Date: Wed, 03 Jul 2024 22:58:08 +0000
Message-ID: <324432.patch.9894294f10ed@nixpkgs.nixlore.dev>
In-Reply-To: <324432@nixpkgs.nixlore.dev>
References: <324432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324432/commits/9894294f10ed8d826e0e66ee59bf11a65ce6812f
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mdbook/default.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/mdbook/default.nix b/pkgs/tools/text/mdbook/default.nix
index 9e4d5f41f5f6..8c33bb64e990 100644
--- a/pkgs/tools/text/mdbook/default.nix
+++ b/pkgs/tools/text/mdbook/default.nix
@@ -1,6 +1,17 @@
-{ lib, stdenv, fetchFromGitHub, nix, rustPlatform, darwin, CoreServices ? darwin.apple_sdk.frameworks.CoreServices, installShellFiles }: let
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix,
+  rustPlatform,
+  darwin,
+  CoreServices ? darwin.apple_sdk.frameworks.CoreServices,
+  installShellFiles,
+}:
+let
   version = "0.4.40";
-in rustPlatform.buildRustPackage {
+in
+rustPlatform.buildRustPackage {
   inherit version;
   pname = "mdbook";
 
@@ -36,6 +47,10 @@ in rustPlatform.buildRustPackage {
     homepage = "https://github.com/rust-lang/mdBook";
     changelog = "https://github.com/rust-lang/mdBook/blob/v${version}/CHANGELOG.md";
     license = [ lib.licenses.mpl20 ];
-    maintainers = with lib.maintainers; [ havvy Frostman matthiasbeyer ];
+    maintainers = with lib.maintainers; [
+      havvy
+      Frostman
+      matthiasbeyer
+    ];
   };
 }
