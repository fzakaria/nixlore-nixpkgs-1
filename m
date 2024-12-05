From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apacheHttpd: fix shebangs in cross-compiled apxs output
Date: Thu, 05 Dec 2024 12:46:12 +0000
Message-ID: <362066.patch.0d6139a4bb2e@nixpkgs.nixlore.dev>
In-Reply-To: <362066@nixpkgs.nixlore.dev>
References: <362066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362066/commits/0d6139a4bb2e40508debb11da88469ce9b49bcc9
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apxs is a tool run at build time (hence why it's in the .dev output),
so perl needs to be in nativeBuildInputs for patchShebangs to give the
right shebang.
---
 pkgs/servers/http/apache-httpd/2.4.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
index 304ff008348b..0eb9ba467163 100644
--- a/pkgs/servers/http/apache-httpd/2.4.nix
+++ b/pkgs/servers/http/apache-httpd/2.4.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fetchpatch2, perl, zlib, apr, aprutil, pcre2, libiconv, lynx, which, libxcrypt, buildPackages
+{ lib, stdenv, fetchurl, fetchpatch2, perl, zlib, apr, aprutil, pcre2, libiconv, lynx, which, libxcrypt, buildPackages, pkgsCross, runCommand
 , nixosTests
 , proxySupport ? true
 , sslSupport ? true, openssl
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
-  nativeBuildInputs = [ which ];
+  nativeBuildInputs = [ perl which ];
 
   buildInputs = [ perl libxcrypt zlib ] ++
     lib.optional brotliSupport brotli ++
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     sed -i config.layout -e "s|installbuilddir:.*|installbuilddir: $dev/share/build|"
+    sed -i configure -e 's|perlbin=.*|perlbin="/usr/bin/env perl"|'
     sed -i support/apachectl.in -e 's|@LYNX_PATH@|${lynx}/bin/lynx|'
   '';
 
@@ -101,6 +102,10 @@ stdenv.mkDerivation rec {
       acme-integration = nixosTests.acme;
       proxy = nixosTests.proxy;
       php = nixosTests.php.httpd;
+      cross = runCommand "apacheHttpd-test-cross" { } ''
+        ${pkgsCross.aarch64-multiplatform.apacheHttpd.dev}/bin/apxs -q -n INCLUDE | grep CC=aarch64-unknown-linux-gnu-gcc > $out
+        head -n1 ${pkgsCross.aarch64-multiplatform.apacheHttpd}/bin/dbmmanage | grep '^#!${pkgsCross.aarch64-multiplatform.perl}/bin/perl$' >> $out
+      '';
     };
   };
 
