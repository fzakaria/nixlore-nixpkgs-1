From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/39] use let..in syntax for macos product version
Date: Fri, 07 Jun 2024 04:06:59 +0000
Message-ID: <317900.patch.c71732d8f985@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/c71732d8f9852474956c7091a65aaa23acec9941
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix  |  1 +
 pkgs/development/compilers/julia/generic.nix  | 26 ++++++++++-------
 .../1.10/0001-hardcode-macos-SDK.patch        | 29 +++++++++++++++++++
 3 files changed, 46 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index becbd64ea55b..8407edcaf007 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -54,6 +54,7 @@ in
       hash = "sha256-8y5Sd/XYKmOCSILN6/rBWBmbuEgUw8AZo/7MNgFYYZE=";
       patches = [
         ./patches/1.10/0002-skip-failing-and-flaky-tests.patch
+        ./patches/1.10/0001-hardcode-macos-SDK.patch
       ];
     })
     { });
diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index e689f92d7e79..3bad6f014328 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -54,20 +54,26 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs .
-  '' + lib.optionalString stdenv.isDarwin (''
-    substituteInPlace base/Makefile \
-      --replace 'sw_vers' "${(builtins.toString darwin.DarwinTools) + "/bin/sw_vers" }"
-    substituteInPlace base/Makefile \
-      --replace 'xcrun' "${(builtins.toString darwin.DarwinTools) + "/bin/xcrun" }"
-  '');
+  '';
 
 
   makeFlags = [
     "prefix=$(out)"
-  ] ++ lib.optionals stdenv.isDarwin [
-    # TODO: figure out how to build deps on darwin
-    "USE_BINARYBUILDER=1"
-  ] ++ lib.optionals (!stdenv.isDarwin) [
+  ] ++ lib.optionals stdenv.isDarwin (
+    let
+      macosProductVersion = stdenv.lib.runCommand "macos-product-version" { } ''
+        echo -n $(${darwin.DarwinTools}/bin/sw_vers -productVersion) > $out
+      '';
+      macosPlatformVersion = stdenv.lib.runCommand "macos-platform-version" { } ''
+        echo -n $(${darwin.DarwinTools}/bin/xcrun --show-sdk-version) > $out
+      '';
+    in [
+      # TODO: figure out how to build deps on darwin
+      "USE_BINARYBUILDER=1"
+      "MACOS_PRODUCT_VERSION=${macosProductVersion}"
+      "MACOS_PLATFORM_VERSION=${macosPlatformVersion}"
+    ])
+  ++ lib.optionals (!stdenv.isDarwin) [
     "USE_BINARYBUILDER=0"
   ] ++ lib.optionals stdenv.isx86_64 [
     # https://github.com/JuliaCI/julia-buildkite/blob/main/utilities/build_envs.sh
diff --git a/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch b/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch
new file mode 100644
index 000000000000..3298eee4d9f7
--- /dev/null
+++ b/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch
@@ -0,0 +1,29 @@
+From d141939b3d6c51f5b4e166ba3a0c569e31e65321 Mon Sep 17 00:00:00 2001
+From: MilesCranmer <miles.cranmer@gmail.com>
+Date: Fri, 7 Jun 2024 03:04:20 +0100
+Subject: [PATCH] hardcode macos SDK
+
+---
+ base/Makefile | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/base/Makefile b/base/Makefile
+index ad2bb6a63c..666eefac36 100644
+--- a/base/Makefile
++++ b/base/Makefile
+@@ -89,8 +89,8 @@ else
+ 	@echo "const DARWIN_FRAMEWORK = false" >> $@
+ endif
+ ifeq ($(OS), Darwin)
+-	@echo "const MACOS_PRODUCT_VERSION = \"$(shell sw_vers -productVersion)\"" >> $@
+-	@echo "const MACOS_PLATFORM_VERSION = \"$(shell xcrun --show-sdk-version)\"" >> $@
++	@echo "const MACOS_PRODUCT_VERSION = \"$(MACOS_PRODUCT_VERSION)\"" >> $@
++	@echo "println(\"MACOS_PRODUCT_VERSION=\", MACOS_PRODUCT_VERSION)" >> $@
++	@echo "const MACOS_PLATFORM_VERSION = \"$(MACOS_PLATFORM_VERSION)\"" >> $@
++	@echo "println(\"MACOS_PLATFORM_VERSION=\", MACOS_PLATFORM_VERSION)" >> $@
+ endif
+ 	@echo "const BUILD_TRIPLET = \"$(BB_TRIPLET_LIBGFORTRAN_CXXABI)\"" >> $@
+ 
+-- 
+2.39.0
+
