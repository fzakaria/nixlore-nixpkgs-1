From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/39] add back SDK version patch
Date: Fri, 07 Jun 2024 04:06:49 +0000
Message-ID: <317900.patch.f2e7a2989cba@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/f2e7a2989cbad0db426bbb0d47966661b1555d90
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix  |  1 +
 .../1.10/0001-hardcode-macos-SDK.patch        | 27 +++++++++++++++++++
 2 files changed, 28 insertions(+)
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
