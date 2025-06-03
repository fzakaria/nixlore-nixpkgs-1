From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gcc: download patch instead of storing it in-tree
Date: Tue, 03 Jun 2025 14:33:21 +0000
Message-ID: <413617.patch.f48408699752@nixpkgs.nixlore.dev>
In-Reply-To: <413617@nixpkgs.nixlore.dev>
References: <413617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413617/commits/f4840869975217e2a9262ad621afa7919e9a6588
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A backport of a fix for GCC bug 80431 was stored in-tree, while it is
available to download from the GCC upstream.

The advantage of fetching the patch is more obvious provenance.
---
 .../compilers/gcc/patches/default.nix         |  8 +-
 .../compilers/gcc/patches/fix-bug-80431.patch | 92 -------------------
 2 files changed, 7 insertions(+), 93 deletions(-)
 delete mode 100644 pkgs/development/compilers/gcc/patches/fix-bug-80431.patch

diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 0546d275166d..9a55332ade9b 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -63,7 +63,13 @@ in
 ## 1. Patches relevant to gcc>=12 on every platform ####################################
 
 [ ]
-++ optional (!atLeast12) ./fix-bug-80431.patch
+# Backport "c++: conversion to base of vbase in NSDMI"
+# Fixes https://gcc.gnu.org/bugzilla/show_bug.cgi?id=80431
+++ optional (!atLeast12) (fetchpatch {
+  name = "gcc-bug80431-fix";
+  url = "https://github.com/gcc-mirror/gcc/commit/de31f5445b12fd9ab9969dc536d821fe6f0edad0.patch";
+  hash = "sha256-bnHKJP5jR8rNJjRTi58/N/qZ5fPkuFBk7WblJWQpKOs=";
+})
 # Pass the path to a C++ compiler directly in the Makefile.in
 ++ optional (!lib.systems.equals targetPlatform hostPlatform) ./libstdc++-target.patch
 ++ optionals (noSysDirs) (
diff --git a/pkgs/development/compilers/gcc/patches/fix-bug-80431.patch b/pkgs/development/compilers/gcc/patches/fix-bug-80431.patch
deleted file mode 100644
index 2d688b8c7997..000000000000
--- a/pkgs/development/compilers/gcc/patches/fix-bug-80431.patch
+++ /dev/null
@@ -1,92 +0,0 @@
-From de31f5445b12fd9ab9969dc536d821fe6f0edad0 Mon Sep 17 00:00:00 2001
-From: Patrick Palka <ppalka@redhat.com>
-Date: Mon, 21 Jun 2021 07:54:26 -0400
-Subject: [PATCH] c++: conversion to base of vbase in NSDMI [PR80431]
-
-The delayed processing of conversions to a virtual base in an NSDMI
-assumes the target base type is a (possibly indirect) virtual base of
-the current class, but the target base type could also be a base of a
-virtual base, as in the testcase below.  Since such a base isn't a part
-of CLASSTYPE_VBASECLASSES, we end up miscompiling the testcase due to
-the call to build_base_path (with binfo=NULL_TREE) silently returning
-error_mark_node.  Fix this by using convert_to_base to build the
-conversion instead.
-
-	PR c++/80431
-
-gcc/cp/ChangeLog:
-
-	* tree.c (bot_replace): Use convert_to_base to build the
-	conversion to the (morally) virtual base.
-
-gcc/testsuite/ChangeLog:
-
-	* g++.dg/cpp0x/nsdmi-virtual1a.C: New test.
----
- gcc/cp/tree.c                                | 14 ++++------
- gcc/testsuite/g++.dg/cpp0x/nsdmi-virtual1a.C | 28 ++++++++++++++++++++
- 2 files changed, 33 insertions(+), 9 deletions(-)
- create mode 100644 gcc/testsuite/g++.dg/cpp0x/nsdmi-virtual1a.C
-
-diff --git a/gcc/cp/tree.c b/gcc/cp/tree.c
-index fec5afaa2be..297da2b1550 100644
---- a/gcc/cp/tree.c
-+++ b/gcc/cp/tree.c
-@@ -3242,15 +3242,11 @@ bot_replace (tree* t, int* /*walk_subtrees*/, void* data_)
-   else if (TREE_CODE (*t) == CONVERT_EXPR
- 	   && CONVERT_EXPR_VBASE_PATH (*t))
-     {
--      /* In an NSDMI build_base_path defers building conversions to virtual
--	 bases, and we handle it here.  */
--      tree basetype = TYPE_MAIN_VARIANT (TREE_TYPE (TREE_TYPE (*t)));
--      vec<tree, va_gc> *vbases = CLASSTYPE_VBASECLASSES (current_class_type);
--      int i; tree binfo;
--      FOR_EACH_VEC_SAFE_ELT (vbases, i, binfo)
--	if (BINFO_TYPE (binfo) == basetype)
--	  break;
--      *t = build_base_path (PLUS_EXPR, TREE_OPERAND (*t, 0), binfo, true,
-+      /* In an NSDMI build_base_path defers building conversions to morally
-+	 virtual bases, and we handle it here.  */
-+      tree basetype = TREE_TYPE (*t);
-+      *t = convert_to_base (TREE_OPERAND (*t, 0), basetype,
-+			    /*check_access=*/false, /*nonnull=*/true,
- 			    tf_warning_or_error);
-     }
- 
-diff --git a/gcc/testsuite/g++.dg/cpp0x/nsdmi-virtual1a.C b/gcc/testsuite/g++.dg/cpp0x/nsdmi-virtual1a.C
-new file mode 100644
-index 00000000000..dc847cc16e5
---- /dev/null
-+++ b/gcc/testsuite/g++.dg/cpp0x/nsdmi-virtual1a.C
-@@ -0,0 +1,28 @@
-+// PR c++/80431
-+// { dg-do run { target c++11 } }
-+
-+// A variant of nsdmi-virtual1.C where A is only a morally virtual base of B.
-+
-+struct A
-+{
-+  A(): i(42) { }
-+  int i;
-+  int f() { return i; }
-+};
-+
-+struct D : A { int pad; };
-+
-+struct B : virtual D
-+{
-+  int j = i + f();
-+  int k = A::i + A::f();
-+};
-+
-+struct C: B { int pad; };
-+
-+int main()
-+{
-+  C c;
-+  if (c.j != 84 || c.k != 84)
-+    __builtin_abort();
-+}
--- 
-2.31.1
-
