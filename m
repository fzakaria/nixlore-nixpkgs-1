From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/39] switch patch to 1.10.4
Date: Fri, 07 Jun 2024 04:06:45 +0000
Message-ID: <317900.patch.c49bad726610@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/c49bad726610c43f070d4e686451ca4128c34e6b
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix  |  1 +
 .../1.10/0001-hardcode-macos-SDK.patch        | 27 +++++++++++++++++++
 .../1.10/0001-remove-xcrun-usage.patch        | 24 -----------------
 3 files changed, 28 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch
 delete mode 100644 pkgs/development/compilers/julia/patches/1.10/0001-remove-xcrun-usage.patch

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
diff --git a/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch b/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch
new file mode 100644
index 000000000000..b8b4e1d070d9
--- /dev/null
+++ b/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch
@@ -0,0 +1,27 @@
+From d141939b3d6c51f5b4e166ba3a0c569e31e65321 Mon Sep 17 00:00:00 2001
+From: MilesCranmer <miles.cranmer@gmail.com>
+Date: Fri, 7 Jun 2024 03:04:20 +0100
+Subject: [PATCH] hardcode macos SDK
+
+---
+ base/Makefile | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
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
++	@echo "const MACOS_PRODUCT_VERSION = \"14.1.2\"" >> $@
++	@echo "const MACOS_PLATFORM_VERSION = \"14.4\"" >> $@
+ endif
+ 	@echo "const BUILD_TRIPLET = \"$(BB_TRIPLET_LIBGFORTRAN_CXXABI)\"" >> $@
+ 
+-- 
+2.39.0
+
diff --git a/pkgs/development/compilers/julia/patches/1.10/0001-remove-xcrun-usage.patch b/pkgs/development/compilers/julia/patches/1.10/0001-remove-xcrun-usage.patch
deleted file mode 100644
index da03443e698f..000000000000
--- a/pkgs/development/compilers/julia/patches/1.10/0001-remove-xcrun-usage.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From e341b0809059a06efa8831cf6cffc71becc80336 Mon Sep 17 00:00:00 2001
-From: MilesCranmer <miles.cranmer@gmail.com>
-Date: Fri, 7 Jun 2024 02:54:49 +0100
-Subject: [PATCH] remove xcrun usage
-
----
- Make.inc | 1 -
- 1 file changed, 1 deletion(-)
-
-diff --git a/Make.inc b/Make.inc
-index d033781a97..8986bf0614 100644
---- a/Make.inc
-+++ b/Make.inc
-@@ -1500,7 +1500,6 @@ endif
- CLANGSA_FLAGS :=
- CLANGSA_CXXFLAGS :=
- ifeq ($(OS), Darwin) # on new XCode, the files are hidden
-- CLANGSA_FLAGS += -isysroot $(shell xcrun --show-sdk-path -sdk macosx)
- endif
- ifeq ($(USEGCC),1)
- # try to help clang find the c++ files for CC by guessing the value for --prefix
--- 
-2.39.0
-
