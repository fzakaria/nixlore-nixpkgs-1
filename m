From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] converve: fix darwin build
Date: Tue, 15 Oct 2024 08:05:44 +0000
Message-ID: <348725.patch.0d0c32e366de@nixpkgs.nixlore.dev>
In-Reply-To: <348725@nixpkgs.nixlore.dev>
References: <348725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348725/commits/0d0c32e366de8ccf96218cb4e9fc81a649137e41
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the required framework.
---
 pkgs/tools/backup/conserve/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/backup/conserve/default.nix b/pkgs/tools/backup/conserve/default.nix
index 12250ee2b6fd..1707321d1057 100644
--- a/pkgs/tools/backup/conserve/default.nix
+++ b/pkgs/tools/backup/conserve/default.nix
@@ -1,6 +1,9 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  darwin
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -16,6 +19,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-IP9x3n5RdI+TKOhMBWEfw9P2CROcC0SmEsmMVaXjiDE=";
 
+  buildInputs = lib.optionals (stdenv.isDarwin) [
+    darwin.apple_sdk.frameworks.Security
+  ];
+
   checkFlags = [
     # expected to panic if unix user has no secondary group,
     # which is the case in the nix sandbox
