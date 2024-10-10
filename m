From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddnet: Fix the derivation build for `x86_64-darwin`
Date: Thu, 10 Oct 2024 17:14:03 +0000
Message-ID: <347773.patch.5820b78b7c8b@nixpkgs.nixlore.dev>
In-Reply-To: <347773@nixpkgs.nixlore.dev>
References: <347773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347773/commits/5820b78b7c8b9df05bd58af550de621efb9b1f05
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ddnet/default.nix    | 4 ++++
 pkgs/top-level/all-packages.nix | 1 +
 2 files changed, 5 insertions(+)

diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index baeabd63ebe4..dac8b344d7d7 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -32,6 +32,7 @@
 , OpenGL
 , Security
 , buildClient ? true
+, gcc
 }:
 
 stdenv.mkDerivation rec {
@@ -107,6 +108,9 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DAUTOUPDATE=OFF"
     "-DCLIENT=${if buildClient then "ON" else "OFF"}"
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DCMAKE_C_COMPILER=${gcc}/bin/gcc"
+    "-DCMAKE_CXX_COMPILER=${gcc}/bin/g++"
   ];
 
   # Tests loop forever on Darwin for some reason
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e225df92669c..ecdaf90dcb8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34634,6 +34634,7 @@ with pkgs;
 
   ddnet = callPackage ../games/ddnet {
     inherit (darwin.apple_sdk.frameworks) Carbon Cocoa OpenGL Security;
+    stdenv = if stdenv.hostPlatform.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
   };
   ddnet-server = ddnet.override { buildClient = false; };
 
