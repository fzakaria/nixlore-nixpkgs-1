From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rbenv: format using nixfmt and minor improvements
Date: Tue, 05 Nov 2024 15:07:10 +0000
Message-ID: <353850.patch.498e5e982113@nixpkgs.nixlore.dev>
In-Reply-To: <353850@nixpkgs.nixlore.dev>
References: <353850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353850/commits/498e5e982113fe5319e7ae0d81e9d8c671345d04
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Use finalAttrs rather than rec
* Improve meta.description
---
 pkgs/by-name/rb/rbenv/package.nix | 29 +++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/rb/rbenv/package.nix b/pkgs/by-name/rb/rbenv/package.nix
index 6c080f4f2181..1ff5d6cd9ab4 100644
--- a/pkgs/by-name/rb/rbenv/package.nix
+++ b/pkgs/by-name/rb/rbenv/package.nix
@@ -1,6 +1,11 @@
-{ lib, stdenv, fetchFromGitHub, installShellFiles }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rbenv";
   version = "1.2.0";
 
@@ -9,13 +14,13 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "rbenv";
     repo = "rbenv";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-m/Yy5EK8pLTBFcsgKCrNvQrPFFIlYklXXZbjN4Nmm9c=";
   };
 
   postPatch = ''
-     patchShebangs src/configure
-     pushd src
+    patchShebangs src/configure
+    pushd src
   '';
 
   installPhase = ''
@@ -27,16 +32,16 @@ stdenv.mkDerivation rec {
     installShellCompletion completions/rbenv.{bash,zsh}
   '';
 
-  meta = with lib; {
-    description = "Groom your app’s Ruby environment";
-    mainProgram = "rbenv";
+  meta = {
+    description = "Version manager tool for the Ruby programming language on Unix-like systems";
     longDescription = ''
       Use rbenv to pick a Ruby version for your application and guarantee that your development environment matches production.
       Put rbenv to work with Bundler for painless Ruby upgrades and bulletproof deployments.
     '';
     homepage = "https://github.com/rbenv/rbenv";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fzakaria ];
-    platforms = platforms.all;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fzakaria ];
+    mainProgram = "rbenv";
+    platforms = lib.platforms.all;
   };
-}
+})
