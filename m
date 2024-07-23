From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] edk2: remove patch obsoleted by OpenSSL 3.0.14
Date: Tue, 23 Jul 2024 05:46:29 +0000
Message-ID: <329338.patch.ad318f1ff4d7@nixpkgs.nixlore.dev>
In-Reply-To: <329338@nixpkgs.nixlore.dev>
References: <329338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329338/commits/ad318f1ff4d7f004a66d2c4e835c913e2d45a36c
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edk2/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index 5510f24445e1..a22b018ec0f3 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -69,11 +69,6 @@ edk2 = stdenv.mkDerivation {
       cd CryptoPkg/Library/OpensslLib/openssl
       tar --strip-components=1 -xf ${buildPackages.openssl.src}
 
-      # Fix missing INT64_MAX include that edk2 explicitly does not provide
-      # via it's own <stdint.h>. Let's pull in openssl's definition instead:
-      sed -i crypto/property/property_parse.c \
-          -e '1i #include "internal/numbers.h"'
-
       # Apply OpenSSL patches.
       ${lib.pipe buildPackages.openssl.patches [
         (builtins.filter (
