From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nagios: format with nixpkgs-fmt
Date: Fri, 10 Nov 2023 11:29:32 +0000
Message-ID: <266648.patch.fce05d71af48@nixpkgs.nixlore.dev>
In-Reply-To: <266648@nixpkgs.nixlore.dev>
References: <266648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266648/commits/fce05d71af48129cf5f2587d00286306258b73cd
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/nagios/default.nix | 27 ++++++++++++++++++----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios/default.nix b/pkgs/servers/monitoring/nagios/default.nix
index edf82742bc53..4f5c8efbd74d 100644
--- a/pkgs/servers/monitoring/nagios/default.nix
+++ b/pkgs/servers/monitoring/nagios/default.nix
@@ -1,4 +1,14 @@
-{ lib, stdenv, fetchurl, perl, php, gd, libpng, zlib, unzip, nixosTests }:
+{ lib
+, stdenv
+, fetchurl
+, perl
+, php
+, gd
+, libpng
+, zlib
+, unzip
+, nixosTests
+}:
 
 stdenv.mkDerivation rec {
   pname = "nagios";
@@ -11,7 +21,14 @@ stdenv.mkDerivation rec {
 
   patches = [ ./nagios.patch ];
   nativeBuildInputs = [ unzip ];
-  buildInputs = [ php perl gd libpng zlib ];
+
+  buildInputs = [
+    php
+    perl
+    gd
+    libpng
+    zlib
+  ];
 
   configureFlags = [ "--localstatedir=/var/lib/nagios" ];
   buildFlags = [ "all" ];
@@ -34,9 +51,9 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "A host, service and network monitoring program";
-    homepage    = "https://www.nagios.org/";
-    license     = lib.licenses.gpl2;
-    platforms   = lib.platforms.linux;
+    homepage = "https://www.nagios.org/";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ immae thoughtpolice relrod ];
   };
 }
