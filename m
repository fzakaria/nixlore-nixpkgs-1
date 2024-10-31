From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueutil: use the new apple-sdk
Date: Thu, 31 Oct 2024 16:57:46 +0000
Message-ID: <352660.patch.339404456dd6@nixpkgs.nixlore.dev>
In-Reply-To: <352660@nixpkgs.nixlore.dev>
References: <352660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352660/commits/339404456dd62837886034d44340409d14f7859e
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blueutil/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/bl/blueutil/package.nix b/pkgs/by-name/bl/blueutil/package.nix
index 9e3be68154b7..ac149c1ce743 100644
--- a/pkgs/by-name/bl/blueutil/package.nix
+++ b/pkgs/by-name/bl/blueutil/package.nix
@@ -2,14 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  darwin,
   testers,
   nix-update-script,
 }:
 
-let
-  inherit (darwin.apple_sdk.frameworks) Foundation IOBluetooth;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "blueutil";
   version = "2.10.0";
@@ -21,11 +17,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-x2khx8Y0PolpMiyrBatT2aHHyacrQVU/02Z4Dz9fBtI=";
   };
 
-  buildInputs = [
-    Foundation
-    IOBluetooth
-  ];
-
   env.NIX_CFLAGS_COMPILE = "-Wall -Wextra -Werror -mmacosx-version-min=10.9 -framework Foundation -framework IOBluetooth";
 
   installPhase = ''
