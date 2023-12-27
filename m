From: "paul" <423357+toothbrush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-pkcs11: Fix --with-fapi flag.
Date: Wed, 27 Dec 2023 02:51:45 +0000
Message-ID: <277023.patch.989c1b089154@nixpkgs.nixlore.dev>
In-Reply-To: <277023@nixpkgs.nixlore.dev>
References: <277023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277023/commits/989c1b089154a3a808fb239bb7f090903ee13114
X-GitHub-Login: toothbrush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The --enable-fapi flag was changed to --with-fapi around
https://github.com/tpm2-software/tpm2-pkcs11/commit/7ad56b0faa30691e22a110b4ddc91251846d48a4 (2/Mar/2023).
Let's update the nixpkgs definition to repair the `fapiSupport` parameter.
---
 pkgs/misc/tpm2-pkcs11/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/misc/tpm2-pkcs11/default.nix b/pkgs/misc/tpm2-pkcs11/default.nix
index 3898c9880c53..cc355434965a 100644
--- a/pkgs/misc/tpm2-pkcs11/default.nix
+++ b/pkgs/misc/tpm2-pkcs11/default.nix
@@ -30,8 +30,7 @@ stdenv.mkDerivation rec {
   '';
 
   configureFlags = lib.optionals (!fapiSupport) [
-    # Note: this will be renamed to with-fapi in next release.
-    "--enable-fapi=no"
+    "--with-fapi=no"
   ];
 
   nativeBuildInputs = [
