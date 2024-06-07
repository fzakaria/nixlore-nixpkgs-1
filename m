From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/39] add patch for removing xcrun
Date: Fri, 07 Jun 2024 04:06:44 +0000
Message-ID: <317900.patch.0ece1858ef05@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/0ece1858ef056c4680b131f54d506f3ba111f7f7
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../1.10/0001-remove-xcrun-usage.patch        | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/development/compilers/julia/patches/1.10/0001-remove-xcrun-usage.patch

diff --git a/pkgs/development/compilers/julia/patches/1.10/0001-remove-xcrun-usage.patch b/pkgs/development/compilers/julia/patches/1.10/0001-remove-xcrun-usage.patch
new file mode 100644
index 000000000000..da03443e698f
--- /dev/null
+++ b/pkgs/development/compilers/julia/patches/1.10/0001-remove-xcrun-usage.patch
@@ -0,0 +1,24 @@
+From e341b0809059a06efa8831cf6cffc71becc80336 Mon Sep 17 00:00:00 2001
+From: MilesCranmer <miles.cranmer@gmail.com>
+Date: Fri, 7 Jun 2024 02:54:49 +0100
+Subject: [PATCH] remove xcrun usage
+
+---
+ Make.inc | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/Make.inc b/Make.inc
+index d033781a97..8986bf0614 100644
+--- a/Make.inc
++++ b/Make.inc
+@@ -1500,7 +1500,6 @@ endif
+ CLANGSA_FLAGS :=
+ CLANGSA_CXXFLAGS :=
+ ifeq ($(OS), Darwin) # on new XCode, the files are hidden
+- CLANGSA_FLAGS += -isysroot $(shell xcrun --show-sdk-path -sdk macosx)
+ endif
+ ifeq ($(USEGCC),1)
+ # try to help clang find the c++ files for CC by guessing the value for --prefix
+-- 
+2.39.0
+
