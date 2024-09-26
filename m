From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "closure-info: switch to stdenvNoCC (#344456)"
Date: Thu, 26 Sep 2024 07:27:41 +0000
Message-ID: <344594.patch.6f733a03df80@nixpkgs.nixlore.dev>
In-Reply-To: <344594@nixpkgs.nixlore.dev>
References: <344594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344594/commits/6f733a03df80085f85444f4e0714061388527553
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 58dd4924b9e7683cb767f80ad7213a574f0a4cbd, reversing
changes made to 7da9f66ccb3a01e540cf42294bb805e031bd2e59.

This was a mass-rebuild that was not intended to be merged.
---
 pkgs/build-support/closure-info.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/closure-info.nix b/pkgs/build-support/closure-info.nix
index cbeefc0e101c..f2aa4964d9a1 100644
--- a/pkgs/build-support/closure-info.nix
+++ b/pkgs/build-support/closure-info.nix
@@ -4,13 +4,13 @@
 # "nix-store --load-db" and "nix-store --register-validity
 # --hash-given".
 
-{ stdenvNoCC, coreutils, jq }:
+{ stdenv, coreutils, jq }:
 
 { rootPaths }:
 
 assert builtins.langVersion >= 5;
 
-stdenvNoCC.mkDerivation {
+stdenv.mkDerivation {
   name = "closure-info";
 
   __structuredAttrs = true;
