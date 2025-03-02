From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edk2: 202502 -> 202411
Date: Sun, 02 Mar 2025 21:51:19 +0000
Message-ID: <386486.patch.1be848df711e@nixpkgs.nixlore.dev>
In-Reply-To: <386486@nixpkgs.nixlore.dev>
References: <386486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386486/commits/1be848df711e350a64c4c83da8957c7c632eb3e6
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert "edk2: 202411 -> 202502"

This reverts commit 59d6c1268a1ec26d23841fbe25f905d72f25b05b.

Reverting to fix hanging tests:
nixos.tests.systemd-boot.extraEntries.aarch64-linux
---
 pkgs/by-name/ed/edk2/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index 960869fbd2ef..b552a7675fe1 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -34,14 +34,14 @@ let
 
   edk2 = stdenv.mkDerivation {
     pname = "edk2";
-    version = "202502";
+    version = "202411";
 
     srcWithVendoring = fetchFromGitHub {
       owner = "tianocore";
       repo = "edk2";
       rev = "edk2-stable${edk2.version}";
       fetchSubmodules = true;
-      hash = "sha256-iobC0CeWSylS9sLuXOqAmL36hl/tY+IedT/I3xQ80Ag=";
+      hash = "sha256-KYaTGJ3DHtWbPEbP+n8MTk/WwzLv5Vugty/tvzuEUf0=";
     };
 
     src = applyPatches {
@@ -62,16 +62,18 @@ let
         })
       ];
 
+      # EDK2 is currently working on OpenSSL 3.3.x support. Use buildpackages.openssl again,
+      # when "https://github.com/tianocore/edk2/pull/6167" is merged.
       postPatch = ''
-        # de-vendor OpenSSL
+        # We don't want EDK2 to keep track of OpenSSL, they're frankly bad at it.
         rm -r CryptoPkg/Library/OpensslLib/openssl
         mkdir -p CryptoPkg/Library/OpensslLib/openssl
         (
         cd CryptoPkg/Library/OpensslLib/openssl
-        tar --strip-components=1 -xf ${buildPackages.openssl.src}
+        tar --strip-components=1 -xf ${buildPackages.openssl_3.src}
 
         # Apply OpenSSL patches.
-        ${lib.pipe buildPackages.openssl.patches [
+        ${lib.pipe buildPackages.openssl_3.patches [
           (builtins.filter (
             patch:
             !builtins.elem (baseNameOf patch) [
