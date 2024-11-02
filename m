From: "bpeetz" <bpeetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: Fix withSecure regression
Date: Sat, 02 Nov 2024 16:35:39 +0000
Message-ID: <352298.c2453042098@nixpkgs.nixlore.dev>
In-Reply-To: <352298@nixpkgs.nixlore.dev>
References: <352298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352298#issuecomment-2453042098
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we could just vendor the `configure.ac` related parts of the patch, as only the
additions to the various changelogs fail to apply.

The resulting patch file would then be something like this:
```patch
From 8fff6c56bfc833528b31ebdaee871f65fbe342b1 Mon Sep 17 00:00:00 2001
From: Mark Nudelman <markn@greenwoodsoftware.com>
Date: Fri, 1 Nov 2024 18:46:59 -0700
Subject: [PATCH] Fix configure parameters --with-secure=no and
 --without-secure.

configure.ac was invoking AC_ARG_WITH incorrectly. The third
parameter is the action to take when the --with-secure parameter
is present, even if its value is "no".

Related to ##584.
---
 configure.ac | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/configure.ac b/configure.ac
index 3a24bdf7..379c53bc 100644
--- a/configure.ac
+++ b/configure.ac
@@ -351,10 +351,11 @@ fi

 # Compile in secure mode?
 AC_ARG_WITH(secure,
-  [  --with-secure           Compile in secure mode],
+  [  --with-secure           Compile in secure mode])
+AS_IF([test "x$with_secure" = "xyes"],[
   AC_DEFINE(SECURE_COMPILE, 1)
-  AC_SUBST(SECURE_COMPILE,1), AC_DEFINE(SECURE_COMPILE, 0)
-  AC_SUBST(SECURE_COMPILE,0))
+  AC_SUBST(SECURE_COMPILE,1)], [AC_DEFINE(SECURE_COMPILE, 0)
+  AC_SUBST(SECURE_COMPILE,0)])

 # Checks for regular expression functions.
 have_regex=no
```
This applies cleanly on top of the `v668-rel` tag.
