From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnutls: drop unused lzo dependency
Date: Sat, 05 Apr 2025 14:30:32 +0000
Message-ID: <396356.patch.8b988c2df614@nixpkgs.nixlore.dev>
In-Reply-To: <396356@nixpkgs.nixlore.dev>
References: <396356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396356/commits/8b988c2df6146e100a6e41b028a2ff83ea1d6336
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lzo` support for gnutls in nixpkgs was removed in 775c412e573fa405da130b93363c8f8bc1d9e0b3.
Upstream did so 13 years ago in 69fd4dd53e25de3794ea368391fc35585a1808d1 [1].

[1] https://gitlab.com/gnutls/gnutls/-/commit/69fd4dd53e25de3794ea368391fc35585a1808d1
---
 pkgs/development/libraries/gnutls/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
index 02c364cf1dc6..c22826310b3f 100644
--- a/pkgs/development/libraries/gnutls/default.nix
+++ b/pkgs/development/libraries/gnutls/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   zlib,
-  lzo,
   libtasn1,
   nettle,
   pkg-config,
@@ -141,7 +140,6 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     [
-      lzo
       libtasn1
       libidn2
       zlib
