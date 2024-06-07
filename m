From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/39] use darwin tools to get sw_vers
Date: Fri, 07 Jun 2024 04:06:57 +0000
Message-ID: <317900.patch.f3cd3d1cd7ec@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/f3cd3d1cd7ec9ee330d1166234aeeafcc0cdaa5e
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix  |  1 -
 pkgs/development/compilers/julia/generic.nix  | 14 +++++++---
 .../1.10/0001-hardcode-macos-SDK.patch        | 27 -------------------
 3 files changed, 11 insertions(+), 31 deletions(-)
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
index 92fe78abb149..bb9e5137c81e 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -17,6 +17,7 @@
 , unzip
 , curl
 , xcbuild
+, darwin
 }:
 
 stdenv.mkDerivation rec {
@@ -53,7 +54,15 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs .
-  '';
+  '' + lib.optionalString stdenv.isDarwin (''
+    substituteInPlace base/Makefile \
+      --replace '$(shell sw_vers -productVersion)' "${(builtins.toString darwin.DarwinTools) + "/bin/sw_vers" }"
+    substituteInPlace base/Makefile \
+      --replace '$(shell xcrun --show-sdk-version)' "${(builtins.toString darwin.DarwinTools) + "/bin/xcrun" }"
+  '');
+
+
+
 
   makeFlags = [
     "prefix=$(out)"
@@ -77,8 +86,7 @@ stdenv.mkDerivation rec {
 
   # remove forbidden reference to $TMPDIR
   preFixup = ''
-  ''
-  + lib.optionalString stdenv.isLinux (''
+  '' + lib.optionalString stdenv.isLinux (''
     for file in libcurl.so libgmpxx.so libmpfr.so; do
       patchelf --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir} "$out/lib/julia/$file"
     done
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
