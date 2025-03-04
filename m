From: "Graham Leggett" <minfrin@sharp.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] redwax-tool: 0.9.1 -> 0.9.9
Date: Tue, 04 Mar 2025 12:20:52 +0000
Message-ID: <386995.patch.86aed340e406@nixpkgs.nixlore.dev>
In-Reply-To: <386995@nixpkgs.nixlore.dev>
References: <386995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386995/commits/86aed340e406b4fa4e2deaa13786dc1f4ac76973
X-GitHub-Login: minfrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade to redwax-tool v0.9.9.

Add libraries for nss, p11-kit, libical, ldns, libunbound.

Use released tarballs and sha256 checksums.
---
 pkgs/by-name/re/redwax-tool/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/re/redwax-tool/package.nix b/pkgs/by-name/re/redwax-tool/package.nix
index 50a2d36699e7..b0b41ad9a8f7 100644
--- a/pkgs/by-name/re/redwax-tool/package.nix
+++ b/pkgs/by-name/re/redwax-tool/package.nix
@@ -1,19 +1,19 @@
-{ lib, stdenv, fetchsvn
+{ lib, stdenv, fetchurl
 , autoreconfHook, pkg-config, txt2man, which
-, openssl, apr, aprutil
+, openssl, nss, p11-kit, libical, ldns, unbound, apr, aprutil
 }:
 
 stdenv.mkDerivation rec {
   pname = "redwax-tool";
-  version = "0.9.1";
+  version = "0.9.9";
 
-  src = fetchsvn {
-    url = "https://source.redwax.eu/svn/redwax/rt/redwax-tool/tags/redwax-tool-${version}/";
-    sha256 = "sha256-MWSB1AkkRS18UUHGq8EWv3OIXPSVHpmrdD5Eq1VdbkA=";
+  src = fetchurl {
+    url = "https://archive.redwax.eu/dist/rt/redwax-tool-${version}/redwax-tool-${version}.tar.gz";
+    hash = "sha256-gA9YWR3v66lSn4KkwG49l7V4/HUTrBXXl1uDCLr1tu8=";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config txt2man which ];
-  buildInputs = [ openssl apr aprutil ];
+  buildInputs = [ openssl nss p11-kit libical ldns unbound apr aprutil ];
 
   meta = with lib; {
     homepage = "https://redwax.eu/rt/";
