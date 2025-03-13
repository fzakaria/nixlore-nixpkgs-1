From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "singular: fix build"
Date: Thu, 13 Mar 2025 09:27:42 +0000
Message-ID: <389465.patch.b79dce325d67@nixpkgs.nixlore.dev>
In-Reply-To: <389465@nixpkgs.nixlore.dev>
References: <389465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389465/commits/b79dce325d67b3f43e59b4b6b050762a6fed9710
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c55e4e15d6aaf4d11b691ae2c1f059aa0d170a18.
---
 pkgs/by-name/si/singular/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/si/singular/package.nix b/pkgs/by-name/si/singular/package.nix
index cddb360c5885..40fa34b87761 100644
--- a/pkgs/by-name/si/singular/package.nix
+++ b/pkgs/by-name/si/singular/package.nix
@@ -119,12 +119,6 @@ stdenv.mkDerivation rec {
       -i '{}' ';'
   '';
 
-  # FIXME: ugly hack for https://github.com/NixOS/nixpkgs/pull/389009
-  preConfigure = ''
-    substituteInPlace build-aux/ltmain.sh \
-      --replace 'for search_ext in .la $std_shrext .so .a' 'for search_ext in $std_shrext .so .a'
-  '';
-
   hardeningDisable = lib.optional stdenv.hostPlatform.isi686 "stackprotector";
 
   doCheck = true; # very basic checks, does not test any libraries
