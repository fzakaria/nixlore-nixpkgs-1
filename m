From: "wackbyte" <wackbyte@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rojo: add SystemConfiguration for Darwin
Date: Thu, 26 Oct 2023 01:25:53 +0000
Message-ID: <263485.patch.fd7886069b85@nixpkgs.nixlore.dev>
In-Reply-To: <263485@nixpkgs.nixlore.dev>
References: <263485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263485/commits/fd7886069b857ce8f865796f7ac3f7225b4bd49d
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rojo/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rojo/default.nix b/pkgs/development/tools/rojo/default.nix
index 51eed9f2c6ed..1eaeed08316a 100644
--- a/pkgs/development/tools/rojo/default.nix
+++ b/pkgs/development/tools/rojo/default.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  inherit (darwin.apple_sdk.frameworks) CoreServices;
+  inherit (darwin.apple_sdk.frameworks) CoreServices SystemConfiguration;
 in
 rustPlatform.buildRustPackage rec {
   pname = "rojo";
@@ -32,6 +32,7 @@ rustPlatform.buildRustPackage rec {
     openssl
   ] ++ lib.optionals stdenv.isDarwin [
     CoreServices
+    SystemConfiguration
   ];
 
   # reqwest's native-tls-vendored feature flag uses vendored openssl. this disables that
