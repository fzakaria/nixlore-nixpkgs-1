From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] various: remove useless "source stdenv/setup"
Date: Mon, 18 Nov 2024 18:52:06 +0000
Message-ID: <357053.patch.0fb0aa526a8f@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053/commits/0fb0aa526a8fe313493db02c63ee42c7edd77194
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are run inside buildCommand, which is evaled inside stdenv/setup -
so no reason to source it again.
---
 pkgs/by-name/k2/k2pdfopt/package.nix               | 1 -
 pkgs/by-name/xq/xquartz/system-fonts.nix           | 2 --
 pkgs/development/compilers/fpc/remove-signature.sh | 2 --
 3 files changed, 5 deletions(-)

diff --git a/pkgs/by-name/k2/k2pdfopt/package.nix b/pkgs/by-name/k2/k2pdfopt/package.nix
index 08771f9b1942..8feb2b25d2b5 100644
--- a/pkgs/by-name/k2/k2pdfopt/package.nix
+++ b/pkgs/by-name/k2/k2pdfopt/package.nix
@@ -61,7 +61,6 @@ let
       patchCommands,
     }:
     runCommand "${name}-k2pdfopt.patch" { inherit src; } ''
-      source $stdenv/setup
       unpackPhase
 
       orig=$sourceRoot
diff --git a/pkgs/by-name/xq/xquartz/system-fonts.nix b/pkgs/by-name/xq/xquartz/system-fonts.nix
index 13670978ec0b..f00ad2486601 100644
--- a/pkgs/by-name/xq/xquartz/system-fonts.nix
+++ b/pkgs/by-name/xq/xquartz/system-fonts.nix
@@ -6,8 +6,6 @@ stdenv.mkDerivation {
     xorg.mkfontdir xorg.mkfontscale
   ];
   buildCommand = ''
-    source $stdenv/setup
-
     for i in ${toString fontDirs} ; do
       if [ -d $i/ ]; then
         list="$list $i";
diff --git a/pkgs/development/compilers/fpc/remove-signature.sh b/pkgs/development/compilers/fpc/remove-signature.sh
index 9fed8ab057ce..2968763637cc 100755
--- a/pkgs/development/compilers/fpc/remove-signature.sh
+++ b/pkgs/development/compilers/fpc/remove-signature.sh
@@ -1,3 +1 @@
-source $stdenv/setup
-
 codesign_allocate -r -i "$1" -o "$1"
