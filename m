From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] skim: 0.10.4 -> 0.15.0
Date: Thu, 12 Dec 2024 13:42:35 +0000
Message-ID: <364598.patch.189bbe0719dc@nixpkgs.nixlore.dev>
In-Reply-To: <364598@nixpkgs.nixlore.dev>
References: <364598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364598/commits/189bbe0719dc716fe8e2aa6f56a594a1c422cd61
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://diff.rs/skim/0.10.4/0.15.0

Changelog: https://github.com/skim-rs/skim/releases/tag/v0.15.0
(cherry picked from commit 8e1248bdd745f05c1e7b2b79efe9f7b116d37c2e)
---
 pkgs/by-name/sk/skim/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sk/skim/package.nix b/pkgs/by-name/sk/skim/package.nix
index 195f2deb0b69..663bed914799 100644
--- a/pkgs/by-name/sk/skim/package.nix
+++ b/pkgs/by-name/sk/skim/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchCrate,
+  fetchFromGitHub,
   installShellFiles,
   nix-update-script,
   runtimeShell,
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "skim";
-  version = "0.10.4";
+  version = "0.15.0";
 
   outputs = [
     "out"
@@ -18,16 +18,18 @@ rustPlatform.buildRustPackage rec {
     "vim"
   ];
 
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-C2yK+SO8Tpw3BxXXu1jeDzYJ2548RZa7NFWaE0SdNJ0=";
+  src = fetchFromGitHub {
+    owner = "skim-rs";
+    repo = "skim";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Y/MVjwpNyYXjQWB3s8WRblCukBr0z81k3gf3bf58KGE=";
   };
 
   postPatch = ''
     sed -i -e "s|expand('<sfile>:h:h')|'$out'|" plugin/skim.vim
   '';
 
-  cargoHash = "sha256-jBcgoWbmBOgU7M71lr4OXOe2S6NAXl+I8D+ZtT45Vos=";
+  cargoHash = "sha256-llpNnZdIFHCmyyVla+tZOgpMTavu/m3ZGFZaS5EbiVo=";
 
   nativeBuildInputs = [ installShellFiles ];
 
