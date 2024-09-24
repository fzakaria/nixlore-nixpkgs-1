From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libpsl: don't depend on python when we cross compile
Date: Tue, 24 Sep 2024 13:16:08 +0000
Message-ID: <344211.patch.a2637a3a4fbd@nixpkgs.nixlore.dev>
In-Reply-To: <344211@nixpkgs.nixlore.dev>
References: <344211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344211/commits/a2637a3a4fbdfa4cb38af9696c7f205c8ee4c596
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is quite a big dependency that we don't want.
---
 pkgs/development/libraries/libpsl/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libpsl/default.nix b/pkgs/development/libraries/libpsl/default.nix
index 1659a55cb4ef..54af3aee0f67 100644
--- a/pkgs/development/libraries/libpsl/default.nix
+++ b/pkgs/development/libraries/libpsl/default.nix
@@ -12,6 +12,7 @@
 , python3
 , buildPackages
 , publicsuffix-list
+, enablePython3 ? python3.availableOn stdenv.hostPlatform
 }:
 
 stdenv.mkDerivation rec {
@@ -25,7 +26,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ]
     # bin/psl-make-dafsa brings a large runtime closure through python3
-    ++ lib.optional (!stdenv.hostPlatform.isStatic) "bin";
+    ++ lib.optional enablePython3 "bin";
 
   nativeBuildInputs = [
     autoreconfHook
@@ -41,13 +42,13 @@ stdenv.mkDerivation rec {
     libidn2
     libunistring
     libxslt
-  ] ++ lib.optional (!stdenv.hostPlatform.isStatic) python3;
+  ] ++ lib.optional enablePython3 python3;
 
   propagatedBuildInputs = [
     publicsuffix-list
   ];
 
-  postPatch = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
+  postPatch = lib.optionalString enablePython3 ''
     patchShebangs src/psl-make-dafsa
   '';
 
