From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tinycc: "internalize" the calls to Apple 11 SDK
Date: Sat, 16 Mar 2024 23:40:43 +0000
Message-ID: <296526.patch.be2c6055cff2@nixpkgs.nixlore.dev>
In-Reply-To: <296526@nixpkgs.nixlore.dev>
References: <296526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296526/commits/be2c6055cff2a1443afaf840a5ba598ba7118656
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/tinycc/default.nix | 9 ++++++++-
 pkgs/top-level/all-packages.nix               | 2 +-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
index a848accf1666..3103c0d90d90 100644
--- a/pkgs/development/compilers/tinycc/default.nix
+++ b/pkgs/development/compilers/tinycc/default.nix
@@ -6,9 +6,16 @@
 , stdenv
 , texinfo
 , which
+, darwin
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  inherit
+    (if stdenv.isDarwin
+     then darwin.apple_sdk_11_0.stdenv
+     else stdenv) mkDerivation;
+in
+mkDerivation (finalAttrs: {
   pname = "tcc";
   version = "0.9.27-unstable-2022-07-15";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e88689aa7e50..b14391d33d0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17126,7 +17126,7 @@ with pkgs;
     gconf = gnome2.GConf;
   };
 
-  tinycc = darwin.apple_sdk_11_0.callPackage ../development/compilers/tinycc { };
+  tinycc = callPackage ../development/compilers/tinycc { };
 
   tinygo = callPackage ../development/compilers/tinygo {
     llvmPackages = llvmPackages_17;
