From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/74] micro-xrce-dds-client: narrow the standalone-build time.c patch to not touch in-tree PX4 behavior
Date: Fri, 30 May 2025 07:00:06 +0000
Message-ID: <412266.patch.7188f7096f47@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/7188f7096f47600fd8f1823e4615ec7c4e34cc27
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous patch dropped both UCLIENT_PLATFORM_POSIX and __PX4_POSIX
from time.c's two #if conditions, which also changed behavior for a
normal in-tree PX4-Autopilot build (SITL/POSIX): hrt_absolute_time()
there returns PX4's lockstep-scheduler simulated time, not real
wall-clock time, and uxrce_dds_client's own clock-sync math relies on
every "now" timestamp (both this library's and PX4's) coming from the
same clock source to cancel out correctly. Switching only this
library's calls to plain clock_gettime() would desync that cancellation
under accelerated/paused/lockstep SITL time.

__PX4_POSIX is only ever injected by PX4-Autopilot's own in-tree build
of this submodule (never set by this repo's own CMakeLists.txt), so
it's the real, already-present signal for "PX4-Autopilot's headers are
available here" - drop only UCLIENT_PLATFORM_POSIX (this repo's own
generic, always-true-on-Linux platform autodetect) instead, leaving
__PX4_POSIX and every in-tree build untouched.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../mi/micro-xrce-dds-client/package.nix      | 20 ++++++++-----
 .../posix-use-clock_gettime.patch             | 20 -------------
 .../standalone-build-no-hrt.patch             | 30 +++++++++++++++++++
 3 files changed, 42 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/mi/micro-xrce-dds-client/posix-use-clock_gettime.patch
 create mode 100644 pkgs/by-name/mi/micro-xrce-dds-client/standalone-build-no-hrt.patch

diff --git a/pkgs/by-name/mi/micro-xrce-dds-client/package.nix b/pkgs/by-name/mi/micro-xrce-dds-client/package.nix
index 742e602bf4dc..401bd50546aa 100644
--- a/pkgs/by-name/mi/micro-xrce-dds-client/package.nix
+++ b/pkgs/by-name/mi/micro-xrce-dds-client/package.nix
@@ -50,14 +50,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   # PX4's fork replaces upstream's plain POSIX clock_gettime() in time.c with
   # PX4-Autopilot's own hrt_absolute_time(), declared in PX4-Autopilot's own
-  # (unvendored, not part of this repo) <drivers/drv_hrt.h>. That coupling
-  # only works when this submodule is compiled from inside a PX4-Autopilot
-  # checkout (which forwards its own include dirs into this project's build)
-  # - restore the plain POSIX time source so this library can stand on its
-  # own as an independent, linkable package. TODO: Upstream to PX4's fork,
-  # or gate it behind a PX4-Autopilot-provided define instead of
-  # UCLIENT_PLATFORM_POSIX so out-of-tree consumers aren't affected.
-  patches = [ ./posix-use-clock_gettime.patch ];
+  # (unvendored, not part of this repo) <drivers/drv_hrt.h> - but gated on
+  # UCLIENT_PLATFORM_POSIX, this repo's own generic Linux/macOS/NuttX/Zephyr
+  # autodetect, not on anything that actually implies PX4-Autopilot's
+  # headers are available. __PX4_POSIX (left untouched by this patch) is
+  # the real signal for that: it's only ever injected by PX4-Autopilot's own
+  # in-tree build, never set by this repo's own CMakeLists.txt. Drop just
+  # UCLIENT_PLATFORM_POSIX from the two affected #if conditions so a
+  # standalone build takes the plain POSIX clock_gettime() path instead,
+  # with zero behavior change for an in-tree PX4-Autopilot build (which
+  # keeps setting __PX4_POSIX and keeps using hrt_absolute_time() exactly as
+  # before - important for SITL's lockstep-scheduler time consistency).
+  patches = [ ./standalone-build-no-hrt.patch ];
 
   # microxrcedds_clientConfig.cmake transitively find_package()s microcdr,
   # so anything that find_package(microxrcedds_client)s this package also
diff --git a/pkgs/by-name/mi/micro-xrce-dds-client/posix-use-clock_gettime.patch b/pkgs/by-name/mi/micro-xrce-dds-client/posix-use-clock_gettime.patch
deleted file mode 100644
index be1d1df87746..000000000000
--- a/pkgs/by-name/mi/micro-xrce-dds-client/posix-use-clock_gettime.patch
+++ /dev/null
@@ -1,20 +0,0 @@
---- a/src/c/util/time.c	2026-10-30 13:30:37.381052886 -0400
-+++ b/src/c/util/time.c	2026-10-30 13:30:54.407145531 -0400
-@@ -10,7 +10,7 @@
- #endif /* ifdef WIN32 */
- 
- // PX4
--#if defined(__PX4_NUTTX) || defined(__PX4_POSIX) || defined(UCLIENT_PLATFORM_NUTTX) || defined(UCLIENT_PLATFORM_POSIX)
-+#if defined(__PX4_NUTTX) || defined(UCLIENT_PLATFORM_NUTTX)
- 
- #ifdef	__cplusplus
- # define __BEGIN_DECLS	extern "C" {
-@@ -71,7 +71,7 @@
-     struct timespec ts;
-     z_impl_clock_gettime(CLOCK_REALTIME, &ts);
-     return (((int64_t)ts.tv_sec) * 1000000000) + ts.tv_nsec;
--#elif defined(__PX4_NUTTX) || defined(__PX4_POSIX) || defined(UCLIENT_PLATFORM_NUTTX) || defined(UCLIENT_PLATFORM_POSIX)
-+#elif defined(__PX4_NUTTX) || defined(UCLIENT_PLATFORM_NUTTX)
- 
-     return (int64_t)(hrt_absolute_time() * 1000);
- #else
diff --git a/pkgs/by-name/mi/micro-xrce-dds-client/standalone-build-no-hrt.patch b/pkgs/by-name/mi/micro-xrce-dds-client/standalone-build-no-hrt.patch
new file mode 100644
index 000000000000..f1874237df81
--- /dev/null
+++ b/pkgs/by-name/mi/micro-xrce-dds-client/standalone-build-no-hrt.patch
@@ -0,0 +1,30 @@
+diff --git a/src/c/util/time.c b/src/c/util/time.c
+index 12aec56..0da1762 100644
+--- a/src/c/util/time.c
++++ b/src/c/util/time.c
+@@ -10,7 +10,15 @@
+ #endif /* ifdef WIN32 */
+ 
+ // PX4
+-#if defined(__PX4_NUTTX) || defined(__PX4_POSIX) || defined(UCLIENT_PLATFORM_NUTTX) || defined(UCLIENT_PLATFORM_POSIX)
++// __PX4_POSIX is only ever injected by PX4-Autopilot's own in-tree build of
++// this submodule (it's never set by this repo's own CMakeLists.txt), so it
++// reliably distinguishes that from a standalone build of this library.
++// UCLIENT_PLATFORM_POSIX, by contrast, is this repo's own generic platform
++// autodetect (set for any Linux/macOS/NuttX/Zephyr host, including a
++// standalone build) and was never meant to imply "drivers/drv_hrt.h is
++// available" - drop it here so a standalone POSIX build doesn't require a
++// PX4-Autopilot-internal header it has no access to.
++#if defined(__PX4_NUTTX) || defined(__PX4_POSIX) || defined(UCLIENT_PLATFORM_NUTTX)
+ 
+ #ifdef	__cplusplus
+ # define __BEGIN_DECLS	extern "C" {
+@@ -71,7 +79,7 @@ int64_t uxr_nanos(
+     struct timespec ts;
+     z_impl_clock_gettime(CLOCK_REALTIME, &ts);
+     return (((int64_t)ts.tv_sec) * 1000000000) + ts.tv_nsec;
+-#elif defined(__PX4_NUTTX) || defined(__PX4_POSIX) || defined(UCLIENT_PLATFORM_NUTTX) || defined(UCLIENT_PLATFORM_POSIX)
++#elif defined(__PX4_NUTTX) || defined(__PX4_POSIX) || defined(UCLIENT_PLATFORM_NUTTX)
+ 
+     return (int64_t)(hrt_absolute_time() * 1000);
+ #else
