From: "wackbyte" <wackbyte@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lune: add SystemConfiguration for Darwin
Date: Sun, 14 Jan 2024 21:30:04 +0000
Message-ID: <281019.patch.2d19c6e5d819@nixpkgs.nixlore.dev>
In-Reply-To: <281019@nixpkgs.nixlore.dev>
References: <281019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281019/commits/2d19c6e5d819bd6745acb49d39011ea3e85505bb
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lune/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/lune/default.nix b/pkgs/development/interpreters/lune/default.nix
index 0659647ff7ba..c2e02fa7131a 100644
--- a/pkgs/development/interpreters/lune/default.nix
+++ b/pkgs/development/interpreters/lune/default.nix
@@ -6,6 +6,9 @@
 , darwin
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
+in
 rustPlatform.buildRustPackage rec {
   pname = "lune";
   version = "0.8.0";
@@ -25,7 +28,8 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs = lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.Security
+    Security
+    SystemConfiguration
   ];
 
   checkFlags = [
