From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freebsd: Add upstream patch fixing obscure c++98 interaction
Date: Sat, 17 Aug 2024 20:31:51 +0000
Message-ID: <335454.patch.9e9a1f737d02@nixpkgs.nixlore.dev>
In-Reply-To: <335454@nixpkgs.nixlore.dev>
References: <335454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335454/commits/9e9a1f737d0252a1a51424749c3949be832f47df
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=276738#c12

Using _Static_assert under -std=c++98 -pedantic-errors will fail in
FreeBSD 14.1. This fixes that, allowing software like gbenchmark to
run its tests against legacy c++ standards. This patch is pending for
FreeBSD 14.2, and should be removed for that release.
---
 .../14.1/sys-cdefs-static-assert.patch        | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/sys-cdefs-static-assert.patch

diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-cdefs-static-assert.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-cdefs-static-assert.patch
new file mode 100644
index 000000000000..b5a054f124d3
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-cdefs-static-assert.patch
@@ -0,0 +1,41 @@
+From 22cdafe197ac960c5ce839ef6ec699b59f4b0080 Mon Sep 17 00:00:00 2001
+From: Warner Losh <imp@FreeBSD.org>
+Date: Sat, 20 Jul 2024 09:57:53 -0600
+Subject: cdefs.h: Don't define fallback for _Static_assert
+
+Remove pre 4.6 code to define _Static_assert in terms of _COUNTER.  We
+no longer need to support compilers this old (in fact support for all
+pre gcc 10 compilers has been removed in -current). This is a partial
+MFC of that work because removing this fixes a bug that's oft reported
+with -pedantic-errors and C++98 compilations.
+
+PR: 280382, 276738
+Sponsored by:		Netflix
+
+This is a direct commit to stable/14.
+---
+ sys/sys/cdefs.h | 9 ---------
+ 1 file changed, 9 deletions(-)
+
+diff --git a/sys/sys/cdefs.h b/sys/sys/cdefs.h
+index 19b7d8fe427d..a52864c5db9d 100644
+--- a/sys/sys/cdefs.h
++++ b/sys/sys/cdefs.h
+@@ -277,15 +277,6 @@
+ #if (defined(__cplusplus) && __cplusplus >= 201103L) || \
+     __has_extension(cxx_static_assert)
+ #define	_Static_assert(x, y)	static_assert(x, y)
+-#elif __GNUC_PREREQ__(4,6) && !defined(__cplusplus)
+-/* Nothing, gcc 4.6 and higher has _Static_assert built-in */
+-#elif defined(__COUNTER__)
+-#define	_Static_assert(x, y)	__Static_assert(x, __COUNTER__)
+-#define	__Static_assert(x, y)	___Static_assert(x, y)
+-#define	___Static_assert(x, y)	typedef char __assert_ ## y[(x) ? 1 : -1] \
+-				__unused
+-#else
+-#define	_Static_assert(x, y)	struct __hack
+ #endif
+ #endif
+ 
+-- 
+cgit v1.2.3
