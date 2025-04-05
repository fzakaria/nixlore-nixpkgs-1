From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnutls: drop lzip dependency
Date: Sat, 05 Apr 2025 14:30:31 +0000
Message-ID: <396356.patch.255987d2505b@nixpkgs.nixlore.dev>
In-Reply-To: <396356@nixpkgs.nixlore.dev>
References: <396356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396356/commits/255987d2505b9b278680bdb8b1852cdb12596d98
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnutls used lzip only in their configure script for tarball distribution.
This was dropped 8 years ago in e037d042acc91191fb2c1a9b7fe12abf8e795634 [1].

[1] https://gitlab.com/gnutls/gnutls/-/commit/e037d042acc91191fb2c1a9b7fe12abf8e795634
---
 pkgs/development/libraries/gnutls/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
index 1575064fd2dc..02c364cf1dc6 100644
--- a/pkgs/development/libraries/gnutls/default.nix
+++ b/pkgs/development/libraries/gnutls/default.nix
@@ -7,7 +7,6 @@
   libtasn1,
   nettle,
   pkg-config,
-  lzip,
   perl,
   gmp,
   autoconf,
@@ -143,7 +142,6 @@ stdenv.mkDerivation rec {
   buildInputs =
     [
       lzo
-      lzip
       libtasn1
       libidn2
       zlib
@@ -153,7 +151,7 @@ stdenv.mkDerivation rec {
       gettext
       libiconv
     ]
-    ++ lib.optional (withP11-kit) p11-kit
+    ++ lib.optional withP11-kit p11-kit
     ++ lib.optional (tpmSupport && stdenv.hostPlatform.isLinux) trousers;
 
   nativeBuildInputs =
