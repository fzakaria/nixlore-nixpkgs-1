From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm14: add patch to clear GOTOffsetMap
Date: Wed, 31 Jan 2024 16:34:05 +0000
Message-ID: <285309.patch.06686ea1aa04@nixpkgs.nixlore.dev>
In-Reply-To: <285309@nixpkgs.nixlore.dev>
References: <285309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285309/commits/06686ea1aa04a266c94612ef4532f3680d330e39
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapted from a patch in condaforge. This fixes segfaults
in downstream consumers of numba.
---
 .../llvm/14/llvm/clear-got-offset-map.patch   | 28 +++++++++++++++++++
 .../compilers/llvm/14/llvm/default.nix        |  1 +
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/14/llvm/clear-got-offset-map.patch

diff --git a/pkgs/development/compilers/llvm/14/llvm/clear-got-offset-map.patch b/pkgs/development/compilers/llvm/14/llvm/clear-got-offset-map.patch
new file mode 100644
index 000000000000..17708e9709cb
--- /dev/null
+++ b/pkgs/development/compilers/llvm/14/llvm/clear-got-offset-map.patch
@@ -0,0 +1,28 @@
+From 2e1b838a889f9793d4bcd5dbfe10db9796b77143 Mon Sep 17 00:00:00 2001
+From: Graham Markall <gmarkall@nvidia.com>
+Date: Mon, 3 Apr 2023 11:15:36 -0700
+Subject: [PATCH] [RuntimeDyld] RuntimeDyldELF: Clear GOTOffsetMap when
+ resetting GOT section.
+
+When the GOT section ID is reset, the GOTOffsetMap must also be cleared,
+otherwise spurious matches can be located when handling GOT relocations
+in subsequently-linked objects.
+
+Fixes Issue #61402 - see https://github.com/llvm/llvm-project/issues/61402.
+
+Reviewed By: lhames
+
+Differential Revision: https://reviews.llvm.org/D146938
+---
+ llvm/lib/ExecutionEngine/RuntimeDyld/RuntimeDyldELF.cpp | 1 +
+ 1 file changed, 1 insertion(+)
+
+--- /lib/ExecutionEngine/RuntimeDyld/RuntimeDyldELF.cpp	2024-01-31 16:02:37.006152749 +0000
++++ /lib/ExecutionEngine/RuntimeDyld/RuntimeDyldELF.cpp	2024-01-31 16:02:59.924392986 +0000
+@@ -2345,6 +2345,7 @@
+     }
+   }
+ 
++  GOTOffsetMap.clear();
+   GOTSectionID = 0;
+   CurrentGOTIndex = 0;
diff --git a/pkgs/development/compilers/llvm/14/llvm/default.nix b/pkgs/development/compilers/llvm/14/llvm/default.nix
index eab49d326ad4..fcc5beabf5b9 100644
--- a/pkgs/development/compilers/llvm/14/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/14/llvm/default.nix
@@ -87,6 +87,7 @@ in stdenv.mkDerivation (rec {
 
   patches = [
     ./gnu-install-dirs.patch
+    ./clear-got-offset-map.patch
 
     # Fix musl build.
     (fetchpatch {
