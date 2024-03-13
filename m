From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openssl: add withPkcs11Module passthru
Date: Wed, 13 Mar 2024 08:50:07 +0000
Message-ID: <295546.patch.e1b9b9f22deb@nixpkgs.nixlore.dev>
In-Reply-To: <295546@nixpkgs.nixlore.dev>
References: <295546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295546/commits/e1b9b9f22deb50f26ead9e4de3c882342cfb84c3
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/openssl/default.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index c0b4fe75b610..13e54f7c1468 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, fetchurl, buildPackages, perl, coreutils, writeShellScript
-, makeWrapper
+, makeWrapper, symlinkJoin
 , withCryptodev ? false, cryptodev
+, libp11
 , withZlib ? false, zlib
 , enableSSL2 ? false
 , enableSSL3 ? false
@@ -216,7 +217,21 @@ let
       fi
     '';
 
-    passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    passthru = {
+      tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      withPkcs11Module = { pkcs11Module, ... }: symlinkJoin {
+        name = "${finalAttrs.pname}-with-pkcs11";
+        paths = [ finalAttrs.finalPackage ];
+        buildInputs = [ makeWrapper ];
+        postBuild = ''
+          find -L $out/bin -type f | while read program; do
+            wrapProgram "$program" \
+              --suffix OPENSSL_ENGINES : ${libp11}/lib/engines \
+              --suffix PKCS11_MODULE_PATH : ${pkcs11Module}
+          done
+        '';
+      };
+    };
 
     meta = with lib; {
       homepage = "https://www.openssl.org/";
