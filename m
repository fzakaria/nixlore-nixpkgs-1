From: =?utf-8?q?Jalil_David_Salam=C3=A9_Messina?= <jalil.salame@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mdbook: remove rec and with
Date: Wed, 03 Jul 2024 22:58:05 +0000
Message-ID: <324432.patch.686c27bf09b1@nixpkgs.nixlore.dev>
In-Reply-To: <324432@nixpkgs.nixlore.dev>
References: <324432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324432/commits/686c27bf09b1b28fb23834c053688b8cd65c84f8
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rec` and `with` are not recommended as they can produce hard to debug
errors.
---
 pkgs/tools/text/mdbook/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/text/mdbook/default.nix b/pkgs/tools/text/mdbook/default.nix
index 4939cfc62623..e6a4409345fe 100644
--- a/pkgs/tools/text/mdbook/default.nix
+++ b/pkgs/tools/text/mdbook/default.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, fetchFromGitHub, nix, rustPlatform, CoreServices, installShellFiles }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mdbook";
+{ lib, stdenv, fetchFromGitHub, nix, rustPlatform, CoreServices, installShellFiles }: let
   version = "0.4.37";
+in rustPlatform.buildRustPackage {
+  inherit version;
+  pname = "mdbook";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
@@ -30,12 +30,12 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Create books from MarkDown";
     mainProgram = "mdbook";
     homepage = "https://github.com/rust-lang/mdBook";
     changelog = "https://github.com/rust-lang/mdBook/blob/v${version}/CHANGELOG.md";
-    license = [ licenses.mpl20 ];
-    maintainers = with maintainers; [ havvy Frostman matthiasbeyer ];
+    license = [ lib.licenses.mpl20 ];
+    maintainers = with lib.maintainers; [ havvy Frostman matthiasbeyer ];
   };
 }
