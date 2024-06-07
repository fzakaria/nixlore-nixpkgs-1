From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/39] set env variable for macos product version
Date: Fri, 07 Jun 2024 04:07:00 +0000
Message-ID: <317900.patch.cc842d9ac2aa@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/cc842d9ac2aabdb0d3d0e63b4424890745fa742d
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix              | 8 ++++++--
 .../julia/patches/1.10/0001-hardcode-macos-SDK.patch      | 6 ++----
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 3bad6f014328..b689913ca979 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -3,6 +3,10 @@
 , patches
 }:
 
+let
+  pkgs = import <nixpkgs> {};
+in
+
 { lib
 , stdenv
 , fetchurl
@@ -61,10 +65,10 @@ stdenv.mkDerivation rec {
     "prefix=$(out)"
   ] ++ lib.optionals stdenv.isDarwin (
     let
-      macosProductVersion = stdenv.lib.runCommand "macos-product-version" { } ''
+      macosProductVersion = pkgs.runCommand "macos-product-version" { } ''
         echo -n $(${darwin.DarwinTools}/bin/sw_vers -productVersion) > $out
       '';
-      macosPlatformVersion = stdenv.lib.runCommand "macos-platform-version" { } ''
+      macosPlatformVersion = pkgs.runCommand "macos-platform-version" { } ''
         echo -n $(${darwin.DarwinTools}/bin/xcrun --show-sdk-version) > $out
       '';
     in [
diff --git a/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch b/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch
index 3298eee4d9f7..66c21824c72d 100644
--- a/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch
+++ b/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch
@@ -4,8 +4,8 @@ Date: Fri, 7 Jun 2024 03:04:20 +0100
 Subject: [PATCH] hardcode macos SDK
 
 ---
- base/Makefile | 6 ++++--
- 1 file changed, 4 insertions(+), 2 deletions(-)
+ base/Makefile | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
 
 diff --git a/base/Makefile b/base/Makefile
 index ad2bb6a63c..666eefac36 100644
@@ -18,9 +18,7 @@ index ad2bb6a63c..666eefac36 100644
 -	@echo "const MACOS_PRODUCT_VERSION = \"$(shell sw_vers -productVersion)\"" >> $@
 -	@echo "const MACOS_PLATFORM_VERSION = \"$(shell xcrun --show-sdk-version)\"" >> $@
 +	@echo "const MACOS_PRODUCT_VERSION = \"$(MACOS_PRODUCT_VERSION)\"" >> $@
-+	@echo "println(\"MACOS_PRODUCT_VERSION=\", MACOS_PRODUCT_VERSION)" >> $@
 +	@echo "const MACOS_PLATFORM_VERSION = \"$(MACOS_PLATFORM_VERSION)\"" >> $@
-+	@echo "println(\"MACOS_PLATFORM_VERSION=\", MACOS_PLATFORM_VERSION)" >> $@
  endif
  	@echo "const BUILD_TRIPLET = \"$(BB_TRIPLET_LIBGFORTRAN_CXXABI)\"" >> $@
  
