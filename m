From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/39] use binary builder and xcbuild on darwin
Date: Fri, 07 Jun 2024 04:06:46 +0000
Message-ID: <317900.patch.dd6fc73f65ea@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/dd6fc73f65eaceca54d25cb8b21855f395bd6236
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix  |  1 -
 pkgs/development/compilers/julia/generic.nix  |  7 +++++
 .../1.10/0001-hardcode-macos-SDK.patch        | 27 -------------------
 3 files changed, 7 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 8407edcaf007..becbd64ea55b 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -54,7 +54,6 @@ in
       hash = "sha256-8y5Sd/XYKmOCSILN6/rBWBmbuEgUw8AZo/7MNgFYYZE=";
       patches = [
         ./patches/1.10/0002-skip-failing-and-flaky-tests.patch
-        ./patches/1.10/0001-hardcode-macos-SDK.patch
       ];
     })
     { });
diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 38973afb3bc5..1bf88ece7048 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -15,6 +15,8 @@
 , openssl
 , libxml2
 , unzip
+, curl
+, xcbuild
 }:
 
 stdenv.mkDerivation rec {
@@ -39,6 +41,8 @@ stdenv.mkDerivation rec {
     openssl
   ] ++ lib.optionals stdenv.isDarwin [
     unzip
+    curl
+    xcbuild
   ];
 
   buildInputs = [
@@ -53,6 +57,9 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "prefix=$(out)"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "USE_BINARYBUILDER=1"
+  ] ++ lib.optionals (!stdenv.isDarwin) [
     "USE_BINARYBUILDER=0"
   ] ++ lib.optionals stdenv.isx86_64 [
     # https://github.com/JuliaCI/julia-buildkite/blob/main/utilities/build_envs.sh
diff --git a/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch b/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch
deleted file mode 100644
index b8b4e1d070d9..000000000000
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
-+	@echo "const MACOS_PRODUCT_VERSION = \"14.1.2\"" >> $@
-+	@echo "const MACOS_PLATFORM_VERSION = \"14.4\"" >> $@
- endif
- 	@echo "const BUILD_TRIPLET = \"$(BB_TRIPLET_LIBGFORTRAN_CXXABI)\"" >> $@
- 
--- 
-2.39.0
-
