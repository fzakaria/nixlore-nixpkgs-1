From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-yubikey: switch to apple-sdk_11
Date: Wed, 13 Nov 2024 04:33:43 +0000
Message-ID: <355583.patch.00e680083a98@nixpkgs.nixlore.dev>
In-Reply-To: <355583@nixpkgs.nixlore.dev>
References: <355583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355583/commits/00e680083a9890cdf5f1752bcd483a430711349d
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age-plugin-yubikey/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ag/age-plugin-yubikey/package.nix b/pkgs/by-name/ag/age-plugin-yubikey/package.nix
index c45e9b9772a6..590dd6d495a9 100644
--- a/pkgs/by-name/ag/age-plugin-yubikey/package.nix
+++ b/pkgs/by-name/ag/age-plugin-yubikey/package.nix
@@ -5,6 +5,7 @@
 , pkg-config
 , openssl
 , pcsclite
+, apple-sdk_11
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -32,7 +33,8 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     openssl
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ pcsclite ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ pcsclite ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
 
   meta = with lib; {
     description = "YubiKey plugin for age";
