From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tzdata: add libintl dependency on FreeBSD
Date: Thu, 23 May 2024 07:04:34 +0000
Message-ID: <313893.patch.0e6814ee9169@nixpkgs.nixlore.dev>
In-Reply-To: <313893@nixpkgs.nixlore.dev>
References: <313893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313893/commits/0e6814ee9169f299a807b9207a984c4e2b160bdd
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/tzdata/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/misc/tzdata/default.nix b/pkgs/data/misc/tzdata/default.nix
index 522b2da68ca5..ba67aede5d74 100644
--- a/pkgs/data/misc/tzdata/default.nix
+++ b/pkgs/data/misc/tzdata/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, buildPackages }:
+{ lib, stdenv, fetchurl, buildPackages, libintl }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tzdata";
@@ -23,6 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [ "out" "bin" "man" "dev" ];
   propagatedBuildOutputs = [ ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isFreeBSD [ libintl ];
 
   makeFlags = [
     "TOPDIR=${placeholder "out"}"
@@ -43,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     "CFLAGS+=-DHAVE_SETENV=0"
     "CFLAGS+=-DHAVE_SYMLINK=0"
     "CFLAGS+=-DRESERVE_STD_EXT_IDS"
+  ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    "LDLIBS+=-lintl"
   ];
 
   doCheck = true;
