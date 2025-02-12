From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix: adjust boehmgc patch to work with OpenBSD
Date: Wed, 12 Feb 2025 22:19:24 +0000
Message-ID: <381569.patch.a56794defcee@nixpkgs.nixlore.dev>
In-Reply-To: <381569@nixpkgs.nixlore.dev>
References: <381569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381569/commits/a56794defceeb35c6e748523fe655722f9e4f533
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled patch for boehmgc requires various flavors of nonstandard
pthread extensions, of which OpenBSD implements none of them. This adds
a final fallback case.
---
 .../nix/patches/boehmgc-coroutine-sp-fallback.patch | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix/patches/boehmgc-coroutine-sp-fallback.patch b/pkgs/tools/package-management/nix/patches/boehmgc-coroutine-sp-fallback.patch
index a53b7f1f52f4..2fef8185aea2 100644
--- a/pkgs/tools/package-management/nix/patches/boehmgc-coroutine-sp-fallback.patch
+++ b/pkgs/tools/package-management/nix/patches/boehmgc-coroutine-sp-fallback.patch
@@ -2,7 +2,7 @@ diff --git a/pthread_stop_world.c b/pthread_stop_world.c
 index 2b45489..0e6d8ef 100644
 --- a/pthread_stop_world.c
 +++ b/pthread_stop_world.c
-@@ -776,6 +776,8 @@ STATIC void GC_restart_handler(int sig)
+@@ -776,6 +776,8 @@
  /* world is stopped.  Should not fail if it isn't.                      */
  GC_INNER void GC_push_all_stacks(void)
  {
@@ -11,22 +11,27 @@ index 2b45489..0e6d8ef 100644
      GC_bool found_me = FALSE;
      size_t nthreads = 0;
      int i;
-@@ -868,6 +870,40 @@ GC_INNER void GC_push_all_stacks(void)
+@@ -868,6 +870,45 @@
              hi = p->altstack + p->altstack_size;
  #         endif
            /* FIXME: Need to scan the normal stack too, but how ? */
 +        } else {
-+          #ifdef HAVE_PTHREAD_ATTR_GET_NP
++          #if defined(HAVE_PTHREAD_ATTR_GET_NP)
 +          if (pthread_attr_init(&pattr) != 0) {
 +            ABORT("GC_push_all_stacks: pthread_attr_init failed!");
 +          }
 +          if (pthread_attr_get_np(p->id, &pattr) != 0) {
 +            ABORT("GC_push_all_stacks: pthread_attr_get_np failed!");
 +          }
-+          #else
++          #elif defined(HAVE_PTHREAD_GETATTR_NP)
 +          if (pthread_getattr_np(p->id, &pattr)) {
 +            ABORT("GC_push_all_stacks: pthread_getattr_np failed!");
 +          }
++          #else
++          /* assume default */
++          if (pthread_attr_init(&pattr) != 0) {
++            ABORT("GC_push_all_stacks: pthread_attr_init failed!");
++          }
 +          #endif
 +          if (pthread_attr_getstacksize(&pattr, &stack_limit)) {
 +            ABORT("GC_push_all_stacks: pthread_attr_getstacksize failed!");
