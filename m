From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkcs11-provider: nixfmt
Date: Sun, 08 Dec 2024 00:40:38 +0000
Message-ID: <362992.patch.45f439bd7ef4@nixpkgs.nixlore.dev>
In-Reply-To: <362992@nixpkgs.nixlore.dev>
References: <362992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362992/commits/45f439bd7ef484820afa08e363c468619f924d3e
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkcs11-provider/package.nix | 51 +++++++++++++++++----
 1 file changed, 42 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pk/pkcs11-provider/package.nix b/pkgs/by-name/pk/pkcs11-provider/package.nix
index ea5000d1df84..f27bd11a934d 100644
--- a/pkgs/by-name/pk/pkcs11-provider/package.nix
+++ b/pkgs/by-name/pk/pkcs11-provider/package.nix
@@ -1,8 +1,20 @@
-{ lib, stdenv, fetchFromGitHub
-, openssl, nss, p11-kit
-, opensc, gnutls, expect, which
-, meson, ninja, pkg-config, valgrind, python3
-, nix-update-script
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  openssl,
+  nss,
+  p11-kit,
+  opensc,
+  gnutls,
+  expect,
+  which,
+  meson,
+  ninja,
+  pkg-config,
+  valgrind,
+  python3,
+  nix-update-script,
 }:
 
 let
@@ -20,11 +32,29 @@ stdenv.mkDerivation rec {
     hash = "sha256-wYqmxxAzraaVR2+mbsRfgyvD/tapn8UOO0UzBX2ZJH4=";
   };
 
-  buildInputs = [ openssl nss p11-kit ];
-  nativeBuildInputs = [ meson ninja pkg-config which ];
+  buildInputs = [
+    openssl
+    nss
+    p11-kit
+  ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    which
+  ];
 
   # don't add SoftHSM to here: https://github.com/openssl/openssl/issues/22508
-  nativeCheckInputs = [ p11-kit.bin opensc nss.tools gnutls openssl.bin expect valgrind pkcs11ProviderPython3 ];
+  nativeCheckInputs = [
+    p11-kit.bin
+    opensc
+    nss.tools
+    gnutls
+    openssl.bin
+    expect
+    valgrind
+    pkcs11ProviderPython3
+  ];
 
   postPatch = ''
     patchShebangs --build .
@@ -48,7 +78,10 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version-regex" "v(\d\.\d)"];
+    extraArgs = [
+      "--version-regex"
+      "v(\d\.\d)"
+    ];
   };
 
   meta = with lib; {
