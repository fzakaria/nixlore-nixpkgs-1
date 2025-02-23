From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xmlsec: reformat and fix test
Date: Sun, 23 Feb 2025 15:12:43 +0000
Message-ID: <384534.patch.f0f0486681bc@nixpkgs.nixlore.dev>
In-Reply-To: <384534@nixpkgs.nixlore.dev>
References: <384534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384534/commits/f0f0486681bcdae74624bf2ba8525bf31eba73d0
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlsec/package.nix | 105 +++++++++++++++++++----------
 1 file changed, 70 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/xm/xmlsec/package.nix b/pkgs/by-name/xm/xmlsec/package.nix
index 6702290cc24a..fe30ad6150b8 100644
--- a/pkgs/by-name/xm/xmlsec/package.nix
+++ b/pkgs/by-name/xm/xmlsec/package.nix
@@ -1,14 +1,27 @@
-{ stdenv, fetchurl, libxml2, gnutls, libxslt, pkg-config, libgcrypt, libtool
-, openssl, nss, lib, runCommandCC, writeText }:
-
-lib.fix (self:
-stdenv.mkDerivation rec {
+{
+  stdenv,
+  fetchurl,
+  libxml2,
+  gnutls,
+  libxslt,
+  pkg-config,
+  libgcrypt,
+  libtool,
+  openssl,
+  nss,
+  lib,
+  runCommandCC,
+  writeText,
+  withLegacyFeatures ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "xmlsec";
   version = "1.3.7";
 
   src = fetchurl {
-    url = "https://www.aleksey.com/xmlsec/download/xmlsec1-${version}.tar.gz";
-    sha256 = "sha256-2C6TtpuKogWmFrYpF6JpMiv2Oj6q+zd1AU5hdSsgE+o=";
+    url = "https://www.aleksey.com/xmlsec/download/xmlsec1-${finalAttrs.version}.tar.gz";
+    hash = "sha256-2C6TtpuKogWmFrYpF6JpMiv2Oj6q+zd1AU5hdSsgE+o=";
   };
 
   patches = [
@@ -20,11 +33,24 @@ stdenv.mkDerivation rec {
     substituteAllInPlace src/dl.c
   '';
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ libxml2 gnutls libgcrypt libtool openssl nss ];
+  buildInputs =
+    [
+      libxml2
+      gnutls
+      libtool
+      openssl
+      nss
+    ]
+    ++ lib.optionals withLegacyFeatures [
+      libgcrypt
+    ];
 
   propagatedBuildInputs = [
     # required by xmlsec/transforms.h
@@ -41,37 +67,47 @@ stdenv.mkDerivation rec {
 
   # enable deprecated soap headers required by lasso
   # https://dev.entrouvert.org/issues/18771
-  configureFlags = [ "--enable-soap" ];
-
-  # otherwise libxmlsec1-gnutls.so won't find libgcrypt.so, after #909
-  NIX_LDFLAGS = "-lgcrypt";
+  configureFlags =
+    [ "--enable-soap" ]
+    # allow to enable old algorithms and engines, disabled in v1.3.7
+    ++ lib.optionals withLegacyFeatures [ "--with-legacy-features" ];
 
   postInstall = ''
     moveToOutput "bin/xmlsec1-config" "$dev"
     moveToOutput "lib/xmlsec1Conf.sh" "$dev"
   '';
 
-  passthru.tests.libxmlsec1-crypto = runCommandCC "libxmlsec1-crypto-test"
-    {
-      nativeBuildInputs = [ pkg-config ];
-      buildInputs = [ self libxml2 libxslt libtool ];
-    } ''
-    $CC $(pkg-config --cflags --libs xmlsec1) -o crypto-test ${writeText "crypto-test.c" ''
-      #include <xmlsec/xmlsec.h>
-      #include <xmlsec/crypto.h>
-
-      int main(int argc, char **argv) {
-        return xmlSecInit() ||
-          xmlSecCryptoDLLoadLibrary(argc > 1 ? argv[1] : 0) ||
-          xmlSecCryptoInit();
+  passthru.tests.libxmlsec1-crypto =
+    runCommandCC "libxmlsec1-crypto-test"
+      {
+        nativeBuildInputs = [
+          pkg-config
+
+        ];
+        buildInputs = [
+          finalAttrs.finalPackage
+          libxml2
+          libxslt
+          libtool
+        ];
       }
-    ''}
-
-    for crypto in "" gcrypt gnutls nss openssl; do
-      ./crypto-test $crypto
-    done
-    touch $out
-  '';
+      ''
+        $CC $(pkg-config --cflags --libs xmlsec1) -o crypto-test ${writeText "crypto-test.c" ''
+          #include <xmlsec/xmlsec.h>
+          #include <xmlsec/crypto.h>
+
+          int main(int argc, char **argv) {
+            return xmlSecInit() ||
+              xmlSecCryptoDLLoadLibrary(argc > 1 ? argv[1] : 0) ||
+              xmlSecCryptoInit();
+          }
+        ''}
+
+        for crypto in "" gnutls nss openssl ${lib.optionalString withLegacyFeatures "gcrypt"}; do
+          ./crypto-test $crypto
+        done
+        touch $out
+      '';
 
   meta = with lib; {
     description = "XML Security Library in C based on libxml2";
@@ -82,5 +118,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = with platforms; linux ++ darwin;
   };
-}
-)
+})
