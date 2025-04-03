From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: keep VERSION in header file
Date: Thu, 03 Apr 2025 19:20:36 +0000
Message-ID: <395689.c2776717794@nixpkgs.nixlore.dev>
In-Reply-To: <395689@nixpkgs.nixlore.dev>
References: <395689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395689#issuecomment-2776717794
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me:
```diff
diff -ru /nix/store/mhwa4vkxly91q7k6jmg45daq6kwm7fmb-jemalloc-5.3.0/include/jemalloc/jemalloc.h /nix/store/2afm35i7fmrhj1rzrdd9fzbfjc5yv7v2-jemalloc-5.3.0/include/jemalloc/jemalloc.h
--- /nix/store/mhwa4vkxly91q7k6jmg45daq6kwm7fmb-jemalloc-5.3.0/include/jemalloc/jemalloc.h	1970-01-01 00:00:01.000000000 +0000
+++ /nix/store/2afm35i7fmrhj1rzrdd9fzbfjc5yv7v2-jemalloc-5.3.0/include/jemalloc/jemalloc.h	1970-01-01 00:00:01.000000000 +0000
@@ -79,7 +79,7 @@
 #  define je_malloc_stats_print malloc_stats_print
 #  define je_malloc_usable_size malloc_usable_size
 #  define je_mallocx mallocx
-#  define je_smallocx_54eaed1d8b56b1aa528be3bdd1877e59c56fa90c smallocx_54eaed1d8b56b1aa528be3bdd1877e59c56fa90c
+#  define je_smallocx_0000000000000000000000000000000000000000 smallocx_0000000000000000000000000000000000000000
 #  define je_nallocx nallocx
 #  define je_posix_memalign posix_memalign
 #  define je_rallocx rallocx
@@ -97,13 +97,13 @@
 #include <limits.h>
 #include <strings.h>
 
-#define JEMALLOC_VERSION "5.3.0-0-g54eaed1d8b56b1aa528be3bdd1877e59c56fa90c"
+#define JEMALLOC_VERSION "5.3.0-0-g0000000000000000000000000000000000000000"
 #define JEMALLOC_VERSION_MAJOR 5
 #define JEMALLOC_VERSION_MINOR 3
 #define JEMALLOC_VERSION_BUGFIX 0
 #define JEMALLOC_VERSION_NREV 0
-#define JEMALLOC_VERSION_GID "54eaed1d8b56b1aa528be3bdd1877e59c56fa90c"
-#define JEMALLOC_VERSION_GID_IDENT 54eaed1d8b56b1aa528be3bdd1877e59c56fa90c
+#define JEMALLOC_VERSION_GID "0000000000000000000000000000000000000000"
+#define JEMALLOC_VERSION_GID_IDENT 0000000000000000000000000000000000000000
 
 #define MALLOCX_LG_ALIGN(la)	((int)(la))
 #if LG_SIZEOF_PTR == 2
@@ -416,7 +416,7 @@
 #  define malloc_stats_print je_malloc_stats_print
 #  define malloc_usable_size je_malloc_usable_size
 #  define mallocx je_mallocx
-#  define smallocx_54eaed1d8b56b1aa528be3bdd1877e59c56fa90c je_smallocx_54eaed1d8b56b1aa528be3bdd1877e59c56fa90c
+#  define smallocx_0000000000000000000000000000000000000000 je_smallocx_0000000000000000000000000000000000000000
 #  define nallocx je_nallocx
 #  define posix_memalign je_posix_memalign
 #  define rallocx je_rallocx
@@ -450,7 +450,7 @@
 #  undef je_malloc_stats_print
 #  undef je_malloc_usable_size
 #  undef je_mallocx
-#  undef je_smallocx_54eaed1d8b56b1aa528be3bdd1877e59c56fa90c
+#  undef je_smallocx_0000000000000000000000000000000000000000
 #  undef je_nallocx
 #  undef je_posix_memalign
 #  undef je_rallocx
```
However, `share/doc/jemalloc/jemalloc.html` has been replaced by “Missing xsltproc.  Doc not built.”, and the man pages are the same. We should fix that too, if we’re building from the GitHub sources, but it can wait for another PR.
