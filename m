From: "Sergei Zimmerman" <serjtsimmerman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rathole: format with nixfmt
Date: Sat, 24 Aug 2024 21:42:28 +0000
Message-ID: <337095.patch.4854f87b04ae@nixpkgs.nixlore.dev>
In-Reply-To: <337095@nixpkgs.nixlore.dev>
References: <337095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337095/commits/4854f87b04ae1e4c4c6de018adf11c4a8f1358d2
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rathole/package.nix | 29 ++++++++++++++---------------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ra/rathole/package.nix b/pkgs/by-name/ra/rathole/package.nix
index 4cd63d458e26..6e6138e44830 100644
--- a/pkgs/by-name/ra/rathole/package.nix
+++ b/pkgs/by-name/ra/rathole/package.nix
@@ -1,11 +1,12 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rustPlatform
-, pkg-config
-, openssl
-, nixosTests
-, darwin
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  nixosTests,
+  darwin,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -21,21 +22,19 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-UyQXAUPnp32THZJAs/p3bIXZjcXTvjy207QBVLCfkr8=";
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
     openssl
-  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
-    CoreServices
-  ]);
+  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ CoreServices ]);
 
   __darwinAllowLocalNetworking = true;
 
   doCheck = false; # https://github.com/rapiz1/rathole/issues/222
 
-  passthru.tests = { inherit (nixosTests) rathole; };
+  passthru.tests = {
+    inherit (nixosTests) rathole;
+  };
 
   meta = with lib; {
     description = "Reverse proxy for NAT traversal";
