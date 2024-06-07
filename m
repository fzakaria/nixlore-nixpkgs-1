From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/39] avoid Makefile patching with direct import to buildInputs
Date: Fri, 07 Jun 2024 04:07:09 +0000
Message-ID: <317900.patch.47e991698fd9@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/47e991698fd93b208ee186e05d4fdbd01678e706
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix  |  2 --
 pkgs/development/compilers/julia/generic.nix  | 25 ++++-------------
 .../1.10/0001-hardcode-macos-SDK.patch        | 27 -------------------
 3 files changed, 5 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 1fa16999949e..becbd64ea55b 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -45,7 +45,6 @@ in
       hash = "sha256-YYQ7lkf9BtOymU8yd6ZN4ctaWlKX2TC4yOO8DpN0ACQ=";
       patches = [
         ./patches/1.9/0002-skip-failing-and-flaky-tests.patch
-        ./patches/1.10/0001-hardcode-macos-SDK.patch
       ];
     })
     { });
@@ -55,7 +54,6 @@ in
       hash = "sha256-8y5Sd/XYKmOCSILN6/rBWBmbuEgUw8AZo/7MNgFYYZE=";
       patches = [
         ./patches/1.10/0002-skip-failing-and-flaky-tests.patch
-        ./patches/1.10/0001-hardcode-macos-SDK.patch
       ];
     })
     { });
diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index b3f15f194b9f..dac41b7017e5 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -18,26 +18,11 @@
 , curl
 , xcbuild
 , darwin
-, runCommand
 }:
-let
-  macosProductVersion = if stdenv.isDarwin then (runCommand "macos-product-version" { } ''
-    echo "Running sw_vers..."
-    echo -n $(${darwin.DarwinTools}/bin/sw_vers -productVersion) > $out
-    echo "macOS product version: $(cat $out)"
-  '') else "";
-  macosProductVersionStr = if stdenv.isDarwin then (builtins.readFile "${macosProductVersion}") else "";
-  macosPlatformVersion = if stdenv.isDarwin then (runCommand "macos-platform-version" { } ''
-    echo "Running xcrun..."
-    echo -n $(${xcbuild}/bin/xcrun --show-sdk-version) > $out
-    echo "macOS platform version: $(cat $out)"
-  '') else "";
-  macosPlatformVersionStr = if stdenv.isDarwin then (builtins.readFile "${macosPlatformVersion}") else "";
-in
 stdenv.mkDerivation rec {
   pname = "julia";
 
-  inherit version patches macosProductVersionStr macosPlatformVersionStr;
+  inherit version patches;
 
   src = fetchurl {
     url = "https://github.com/JuliaLang/julia/releases/download/v${version}/julia-${version}-full.tar.gz";
@@ -61,6 +46,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libxml2
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.DarwinTools
+    xcbuild
   ];
 
   dontUseCmakeConfigure = true;
@@ -73,10 +61,7 @@ stdenv.mkDerivation rec {
   makeFlags = [
     "prefix=$(out)"
   ] ++ lib.optionals stdenv.isDarwin [
-      "USE_BINARYBUILDER=1"
-      # ^TODO: figure out how to build deps on darwin
-      "MACOS_PRODUCT_VERSION=${macosProductVersionStr}"
-      "MACOS_PLATFORM_VERSION=${macosPlatformVersionStr}"
+    "USE_BINARYBUILDER=1" # TODO: figure out how to build deps on darwin
   ] ++ lib.optionals (!stdenv.isDarwin) [
     "USE_BINARYBUILDER=0"
   ] ++ lib.optionals stdenv.isx86_64 [
diff --git a/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch b/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch
deleted file mode 100644
index 66c21824c72d..000000000000
--- a/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From d141939b3d6c51f5b4e166ba3a0c569e31e65321 Mon Sep 17 00:00:00 2001
-From: MilesCranmer <miles.cranmer@gmail.com>
-Date: Fri, 7 Jun 2024 03:04:20 +0100
-Subject: [PATCH] hardcode macos SDK
-
----
- base/Makefile | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/base/Makefile b/base/Makefile
-index ad2bb6a63c..666eefac36 100644
---- a/base/Makefile
-+++ b/base/Makefile
-@@ -89,8 +89,8 @@ else
- 	@echo "const DARWIN_FRAMEWORK = false" >> $@
- endif
- ifeq ($(OS), Darwin)
--	@echo "const MACOS_PRODUCT_VERSION = \"$(shell sw_vers -productVersion)\"" >> $@
--	@echo "const MACOS_PLATFORM_VERSION = \"$(shell xcrun --show-sdk-version)\"" >> $@
-+	@echo "const MACOS_PRODUCT_VERSION = \"$(MACOS_PRODUCT_VERSION)\"" >> $@
-+	@echo "const MACOS_PLATFORM_VERSION = \"$(MACOS_PLATFORM_VERSION)\"" >> $@
- endif
- 	@echo "const BUILD_TRIPLET = \"$(BB_TRIPLET_LIBGFORTRAN_CXXABI)\"" >> $@
- 
--- 
-2.39.0
-
