From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] closure-info: switch to stdenvNoCC
Date: Wed, 25 Sep 2024 15:11:05 +0000
Message-ID: <344456.patch.7978828566ab@nixpkgs.nixlore.dev>
In-Reply-To: <344456@nixpkgs.nixlore.dev>
References: <344456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344456/commits/7978828566abbac9c442f5137136d99eac67a746
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't need a C/C++ compiler.
---
 pkgs/build-support/closure-info.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/closure-info.nix b/pkgs/build-support/closure-info.nix
index f2aa4964d9a1..cbeefc0e101c 100644
--- a/pkgs/build-support/closure-info.nix
+++ b/pkgs/build-support/closure-info.nix
@@ -4,13 +4,13 @@
 # "nix-store --load-db" and "nix-store --register-validity
 # --hash-given".
 
-{ stdenv, coreutils, jq }:
+{ stdenvNoCC, coreutils, jq }:
 
 { rootPaths }:
 
 assert builtins.langVersion >= 5;
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   name = "closure-info";
 
   __structuredAttrs = true;
