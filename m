From: "TheSola10" <me@thesola.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] onefetch: darwin sdk fixup
Date: Sun, 10 Nov 2024 20:50:33 +0000
Message-ID: <355063.patch.7f0f95aec2c2@nixpkgs.nixlore.dev>
In-Reply-To: <355063@nixpkgs.nixlore.dev>
References: <355063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355063/commits/7f0f95aec2c29a39213e1d371673f63ba3f762da
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onefetch/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/on/onefetch/package.nix b/pkgs/by-name/on/onefetch/package.nix
index 54e153f4adf1..b874dacf0cba 100644
--- a/pkgs/by-name/on/onefetch/package.nix
+++ b/pkgs/by-name/on/onefetch/package.nix
@@ -13,7 +13,6 @@
 
 let
   inherit (darwin) libresolv;
-  inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
 in
 rustPlatform.buildRustPackage rec {
   pname = "onefetch";
@@ -42,9 +41,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs =
     [ zstd ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      CoreFoundation
       libresolv
-      Security
     ];
 
   nativeCheckInputs = [
