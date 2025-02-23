From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_adminer:_4.8.1_=E2=86=92_4.16.0?=
Date: Sun, 23 Feb 2025 20:43:08 +0000
Message-ID: <384601.patch.f02b61522bc0@nixpkgs.nixlore.dev>
In-Reply-To: <384601@nixpkgs.nixlore.dev>
References: <384601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384601/commits/f02b61522bc04ee91f661e8fb53ea1eb9546616d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://php.vrana.cz/adminer-4-16-0.php
https://github.com/vrana/adminer/compare/v4.8.1..v4.16.0
---
 pkgs/by-name/ad/adminer/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ad/adminer/package.nix b/pkgs/by-name/ad/adminer/package.nix
index 78a4f0ef6f85..5c022718ef2a 100644
--- a/pkgs/by-name/ad/adminer/package.nix
+++ b/pkgs/by-name/ad/adminer/package.nix
@@ -4,21 +4,23 @@
   fetchurl,
   php,
   nix-update-script,
+  unzip,
 }:
 
-stdenv.mkDerivation rec {
-  version = "4.8.1";
+stdenv.mkDerivation (finalAttrs: {
+  version = "4.16.0";
   pname = "adminer";
 
   # not using fetchFromGitHub as the git repo relies on submodules that are included in the tar file
   src = fetchurl {
-    url = "https://github.com/vrana/adminer/releases/download/v${version}/adminer-${version}.tar.gz";
-    sha256 = "sha256-2rkNq79sc5RBFxWuiaSlpWr0rwrnEFlnW1WcoxjoP2M=";
+    url = "https://github.com/vrana/adminer/releases/download/v${finalAttrs.version}/adminer-${finalAttrs.version}.zip";
+    hash = "sha256-9pWyPVeS3LTwPOi5y1iEaRyChT0XevqEPifcPhi3pRM=";
   };
 
   nativeBuildInputs = [
     php
     php.packages.composer
+    unzip
   ];
 
   buildPhase = ''
@@ -33,7 +35,7 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     mkdir $out
-    cp adminer-${version}.php $out/adminer.php
+    cp adminer-${finalAttrs.version}.php $out/adminer.php
 
     runHook postInstall
   '';
@@ -55,4 +57,4 @@ stdenv.mkDerivation rec {
     ];
     platforms = platforms.all;
   };
-}
+})
