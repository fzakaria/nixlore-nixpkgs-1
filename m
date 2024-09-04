From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] botan: remove gmp and boost
Date: Wed, 04 Sep 2024 14:49:08 +0000
Message-ID: <339560.patch.bb204cf8b884@nixpkgs.nixlore.dev>
In-Reply-To: <339560@nixpkgs.nixlore.dev>
References: <339560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339560/commits/bb204cf8b88421eddebb6469c00880ff3a8c5039
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are unneeded.
---
 pkgs/development/libraries/botan/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/botan/generic.nix b/pkgs/development/libraries/botan/generic.nix
index 82082878df63..2ea07192f61c 100644
--- a/pkgs/development/libraries/botan/generic.nix
+++ b/pkgs/development/libraries/botan/generic.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, python3, bzip2, zlib, gmp, boost
+{ lib, stdenv, fetchurl, python3, bzip2, zlib
 # Passed by version specific builders
 , baseVersion, revision, hash
 , sourceExtension ? "tar.xz"
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   inherit postPatch;
 
   nativeBuildInputs = [ python3 ];
-  buildInputs = [ bzip2 zlib gmp boost ]
+  buildInputs = [ bzip2 zlib ]
     ++ lib.optionals stdenv.isDarwin [ CoreServices Security ];
 
   botanConfigureFlags = [
