From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkcs11-provider: add nix-update-script
Date: Mon, 03 Jun 2024 17:53:21 +0000
Message-ID: <316980.patch.0eae8d3a81c4@nixpkgs.nixlore.dev>
In-Reply-To: <316980@nixpkgs.nixlore.dev>
References: <316980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316980/commits/0eae8d3a81c471abf9dcc090d3df53a81a4a0714
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 232513f379cf8977b5405da5dac97cf333b700a4)
---
 pkgs/by-name/pk/pkcs11-provider/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pk/pkcs11-provider/package.nix b/pkgs/by-name/pk/pkcs11-provider/package.nix
index 8d5704d99d7b..62a9b2170044 100644
--- a/pkgs/by-name/pk/pkcs11-provider/package.nix
+++ b/pkgs/by-name/pk/pkcs11-provider/package.nix
@@ -2,6 +2,7 @@
 , openssl, nss, p11-kit
 , opensc, gnutls, expect
 , meson, ninja, pkg-config
+, nix-update-script
 }:
 
 stdenv.mkDerivation rec {
@@ -42,6 +43,10 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex" "v(\d\.\d)"];
+  };
+
   meta = with lib; {
     homepage = "https://github.com/latchset/pkcs11-provider";
     description = "An OpenSSL 3.x provider to access hardware or software tokens using the PKCS#11 Cryptographic Token Interface";
