From: =?utf-8?q?Jalil_David_Salam=C3=A9_Messina?= <jalil.salame@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mdbook: remove arguments to callPackage
Date: Wed, 03 Jul 2024 22:58:07 +0000
Message-ID: <324432.patch.4fb38a9c2cfa@nixpkgs.nixlore.dev>
In-Reply-To: <324432@nixpkgs.nixlore.dev>
References: <324432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324432/commits/4fb38a9c2cfaa510d43fc64a3375fa94125f4971
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows us to easily move it to pkgs/by-name
---
 pkgs/tools/text/mdbook/default.nix | 2 +-
 pkgs/top-level/all-packages.nix    | 4 +---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/text/mdbook/default.nix b/pkgs/tools/text/mdbook/default.nix
index 7fd39f40ef0a..9e4d5f41f5f6 100644
--- a/pkgs/tools/text/mdbook/default.nix
+++ b/pkgs/tools/text/mdbook/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, nix, rustPlatform, CoreServices, installShellFiles }: let
+{ lib, stdenv, fetchFromGitHub, nix, rustPlatform, darwin, CoreServices ? darwin.apple_sdk.frameworks.CoreServices, installShellFiles }: let
   version = "0.4.40";
 in rustPlatform.buildRustPackage {
   inherit version;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 415053c03d0a..73b9a169eaa9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9744,9 +9744,7 @@ with pkgs;
 
   md2gemini = with python3.pkgs; toPythonApplication md2gemini;
 
-  mdbook = callPackage ../tools/text/mdbook {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
+  mdbook = callPackage ../tools/text/mdbook { };
 
   mdbook-emojicodes = callPackage ../tools/text/mdbook-emojicodes { };
 
