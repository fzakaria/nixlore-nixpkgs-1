From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdbm: backport upstream FreeBSD fix
Date: Sun, 01 Jun 2025 19:14:19 +0000
Message-ID: <413007.patch.a5a280964308@nixpkgs.nixlore.dev>
In-Reply-To: <413007@nixpkgs.nixlore.dev>
References: <413007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413007/commits/a5a2809643084b5420720d773dead127e6e09d8f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream commit message is a bit short on detail about what their
motivation for this change was, but ETIME does not exist on FreeBSD so
this fixes the build failure.
---
 pkgs/by-name/gd/gdbm/package.nix              |  1 +
 .../gd/gdbm/upstream-freebsd-fix.patch        | 51 +++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/gd/gdbm/upstream-freebsd-fix.patch

diff --git a/pkgs/by-name/gd/gdbm/package.nix b/pkgs/by-name/gd/gdbm/package.nix
index 45707a5a4d4b..1ae422a44a51 100644
--- a/pkgs/by-name/gd/gdbm/package.nix
+++ b/pkgs/by-name/gd/gdbm/package.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     ./upstream-darwin-clock-nanosleep-fix.patch
     ./upstream-lockwait-test-fixes.patch
     ./upstream-musl-ssize_t-fix.patch
+    ./upstream-freebsd-fix.patch
   ];
 
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
diff --git a/pkgs/by-name/gd/gdbm/upstream-freebsd-fix.patch b/pkgs/by-name/gd/gdbm/upstream-freebsd-fix.patch
new file mode 100644
index 000000000000..ead563d6bc39
--- /dev/null
+++ b/pkgs/by-name/gd/gdbm/upstream-freebsd-fix.patch
@@ -0,0 +1,51 @@
+From 2cb9effa454ca4ce3ebb47d6ce442d6784700c52 Mon Sep 17 00:00:00 2001
+From: Sergey Poznyakoff <gray@gnu.org>
+Date: Fri, 11 Apr 2025 08:36:19 +0300
+Subject: Minor change
+
+* src/lock.c: Don't set errno to ETIME, preserve the original EINTR
+instead.
+---
+ src/lock.c | 9 +--------
+ 1 file changed, 1 insertion(+), 8 deletions(-)
+
+diff --git a/src/lock.c b/src/lock.c
+index cf28478..b1ca7ad 100644
+--- a/src/lock.c
++++ b/src/lock.c
+@@ -73,15 +73,10 @@ try_lock_flock (GDBM_FILE dbf, int nb)
+     {
+       return TRY_LOCK_OK;
+     }
+-  else if (errno == EWOULDBLOCK)
++  else if (errno == EWOULDBLOCK || errno == EINTR)
+     {
+       return TRY_LOCK_FAIL;
+     }
+-  else if (errno == EINTR)
+-    {
+-      errno = ETIME;
+-      return TRY_LOCK_FAIL;
+-    }
+ #endif
+   return TRY_LOCK_NEXT;
+ }
+@@ -116,7 +111,6 @@ try_lock_lockf (GDBM_FILE dbf, int nb)
+       switch (errno)
+ 	{
+ 	case EINTR:
+-	  errno = ETIME;
+ 	case EACCES:
+ 	case EAGAIN:
+ 	case EDEADLK:
+@@ -162,7 +156,6 @@ try_lock_fcntl (GDBM_FILE dbf, int nb)
+   switch (errno)
+     {
+     case EINTR:
+-      errno = ETIME;
+     case EACCES:
+     case EAGAIN:
+     case EDEADLK:
+-- 
+cgit v1.2.3
+
