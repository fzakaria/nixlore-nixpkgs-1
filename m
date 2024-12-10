From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkcs11-provider: 0.5 -> 0.6
Date: Tue, 10 Dec 2024 20:06:44 +0000
Message-ID: <364019.patch.23ef2323ed58@nixpkgs.nixlore.dev>
In-Reply-To: <364019@nixpkgs.nixlore.dev>
References: <364019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364019/commits/23ef2323ed58b2bb6ddaa9073e5210b069e9b1e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d48876c9b8f67bbadbe927ad8d828a35ec723559)
---
 pkgs/by-name/pk/pkcs11-provider/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pk/pkcs11-provider/package.nix b/pkgs/by-name/pk/pkcs11-provider/package.nix
index 334431587708..ea5000d1df84 100644
--- a/pkgs/by-name/pk/pkcs11-provider/package.nix
+++ b/pkgs/by-name/pk/pkcs11-provider/package.nix
@@ -1,26 +1,30 @@
 { lib, stdenv, fetchFromGitHub
 , openssl, nss, p11-kit
-, opensc, gnutls, expect
-, meson, ninja, pkg-config
+, opensc, gnutls, expect, which
+, meson, ninja, pkg-config, valgrind, python3
 , nix-update-script
 }:
 
+let
+  pkcs11ProviderPython3 = python3.withPackages (pythonPkgs: with pythonPkgs; [ six ]);
+in
 stdenv.mkDerivation rec {
   pname = "pkcs11-provider";
-  version = "0.5";
+  version = "0.6";
 
   src = fetchFromGitHub {
     owner = "latchset";
     repo = "pkcs11-provider";
     rev = "v${version}";
-    hash = "sha256-ii2xQPBgqIjrAP27qTQR9IXbEGZcc79M/cYzFwcAajQ=";
+    fetchSubmodules = true;
+    hash = "sha256-wYqmxxAzraaVR2+mbsRfgyvD/tapn8UOO0UzBX2ZJH4=";
   };
 
   buildInputs = [ openssl nss p11-kit ];
-  nativeBuildInputs = [ meson ninja pkg-config ];
+  nativeBuildInputs = [ meson ninja pkg-config which ];
 
   # don't add SoftHSM to here: https://github.com/openssl/openssl/issues/22508
-  nativeCheckInputs = [ p11-kit.bin opensc nss.tools gnutls openssl.bin expect ];
+  nativeCheckInputs = [ p11-kit.bin opensc nss.tools gnutls openssl.bin expect valgrind pkcs11ProviderPython3 ];
 
   postPatch = ''
     patchShebangs --build .
