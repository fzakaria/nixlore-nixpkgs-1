From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miktex: 25.2 -> 25.4
Date: Thu, 08 May 2025 19:47:12 +0000
Message-ID: <405342.patch.7ce9aff5e2f0@nixpkgs.nixlore.dev>
In-Reply-To: <405342@nixpkgs.nixlore.dev>
References: <405342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405342/commits/7ce9aff5e2f0bb167ef2cb4ebc2e7c8e315949dc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/miktex/miktex/compare/refs/tags/25.2...refs/tags/25.4
---
 pkgs/by-name/mi/miktex/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mi/miktex/package.nix b/pkgs/by-name/mi/miktex/package.nix
index 2085ee7676e6..3abba4f2e345 100644
--- a/pkgs/by-name/mi/miktex/package.nix
+++ b/pkgs/by-name/mi/miktex/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   fetchurl,
   runCommand,
-  writeText,
   biber,
 
   # nativeBuildInputs
@@ -95,13 +94,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "miktex";
-  version = "25.2";
+  version = "25.4";
 
   src = fetchFromGitHub {
     owner = "miktex";
     repo = "miktex";
     tag = finalAttrs.version;
-    hash = "sha256-egN9+BRO/EAcbrn/jZac4Lb79H5N/LEjReMPGHVM/yM=";
+    hash = "sha256-3QGW8rsettA+Jtrsi9C5ONIG4vP+iuUEUi9dGHfWMSY=";
   };
 
   patches = [
@@ -231,7 +230,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   meta = {
-    description = "A modern TeX distribution";
+    description = "Modern TeX distribution";
     homepage = "https://miktex.org";
     platforms = lib.platforms.linux;
     license = with lib.licenses; [
@@ -240,8 +239,6 @@ stdenv.mkDerivation (finalAttrs: {
       gpl3Plus
       publicDomain
     ];
-    maintainers = with lib.maintainers; [
-      qbisi
-    ];
+    maintainers = with lib.maintainers; [ qbisi ];
   };
 })
