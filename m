From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] edk2: use postPatch to de-vendor openssl source
Date: Sun, 07 Jul 2024 14:01:23 +0000
Message-ID: <325267.patch.9bdaa80e1b9c@nixpkgs.nixlore.dev>
In-Reply-To: <325267@nixpkgs.nixlore.dev>
References: <325267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325267/commits/9bdaa80e1b9c7cb7360dcc38b14ddae680974ddd
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using postFetch in a fixed-ouput derivation is unsound because it will
break on each openssl update
---
 pkgs/by-name/ed/edk2/package.nix | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index c82cddc1f677..74b3f53c88f9 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -28,6 +28,7 @@ let
 
   buildType = if stdenv.isDarwin then "CLANGPDB" else "GCC5";
 
+
   edk2 = stdenv.mkDerivation {
     pname = "edk2";
     version = "202405";
@@ -44,29 +45,26 @@ let
         hash = "sha256-u+niqwjuLV5tNPykW4xhb7PW2XvUmXhx5uvftG1UIbU=";
       })
     ];
-
     src = fetchFromGitHub {
       owner = "tianocore";
       repo = "edk2";
       rev = "edk2-stable${edk2.version}";
       fetchSubmodules = true;
-      # Note: Hash changes whenever OpenSSL package is upgraded,
-      #       whenever upgrading edk2 check for concurrent OpenSSL upgrades
-      hash = "sha256-4JDeA4QBa/FYqgHi5l6FT9EdcTtFvIbKzO+ywT1BsC8=";
+      hash = "sha256-+phKAr3xc4T8tg6YAoGgRWCmxZiFzhazEAai48ICnKM=";
+    };
 
+    postPatch = ''
       # We don't want EDK2 to keep track of OpenSSL,
       # they're frankly bad at it.
-      postFetch = ''
-        rm -rf $out/CryptoPkg/Library/OpensslLib/openssl
-        mkdir -p $out/CryptoPkg/Library/OpensslLib/openssl
-        tar --strip-components=1 -xf ${buildPackages.openssl.src} -C $out/CryptoPkg/Library/OpensslLib/openssl
-
-        # Fix missing INT64_MAX include that edk2 explicitly does not provide
-        # via it's own <stdint.h>. Let's pull in openssl's definition instead:
-        sed -i $out/CryptoPkg/Library/OpensslLib/openssl/crypto/property/property_parse.c \
-            -e '1i #include "internal/numbers.h"'
-      '';
-    };
+      rm -r CryptoPkg/Library/OpensslLib/openssl
+      mkdir -p CryptoPkg/Library/OpensslLib/openssl
+      tar --strip-components=1 -xf ${buildPackages.openssl.src} -C CryptoPkg/Library/OpensslLib/openssl
+
+      # Fix missing INT64_MAX include that edk2 explicitly does not provide
+      # via it's own <stdint.h>. Let's pull in openssl's definition instead:
+      sed -i CryptoPkg/Library/OpensslLib/openssl/crypto/property/property_parse.c \
+          -e '1i #include "internal/numbers.h"'
+    '';
 
     nativeBuildInputs = [ pythonEnv ];
     depsBuildBuild = [
