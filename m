From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pngtoico: remove override libpng
Date: Sun, 26 Nov 2023 14:31:33 +0000
Message-ID: <270153.patch.51be75b465f9@nixpkgs.nixlore.dev>
In-Reply-To: <270153@nixpkgs.nixlore.dev>
References: <270153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270153/commits/51be75b465f9a4443cca85ba9bc417309f35ef8e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/pngtoico/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix          | 4 +---
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/graphics/pngtoico/default.nix b/pkgs/tools/graphics/pngtoico/default.nix
index c480f99651dc..372dd057b69a 100644
--- a/pkgs/tools/graphics/pngtoico/default.nix
+++ b/pkgs/tools/graphics/pngtoico/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, libpng }:
+{ lib, stdenv, fetchurl, libpng12 }:
 
 stdenv.mkDerivation rec {
   pname = "pngtoico";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     sed -i s,/usr/local,$out, Makefile
   '';
 
-  buildInputs = [ libpng ];
+  buildInputs = [ libpng12 ];
 
   meta = {
     homepage = "https://www.kernel.org/pub/software/graphics/pngtoico/";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3e5a64dc013..4ff8f04c67ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12196,9 +12196,7 @@ with pkgs;
 
   pngoptimizer = callPackage ../tools/graphics/pngoptimizer { };
 
-  pngtoico = callPackage ../tools/graphics/pngtoico {
-    libpng = libpng12;
-  };
+  pngtoico = callPackage ../tools/graphics/pngtoico { };
 
   pngpaste = callPackage ../os-specific/darwin/pngpaste {
     inherit (darwin.apple_sdk.frameworks) AppKit Cocoa;
