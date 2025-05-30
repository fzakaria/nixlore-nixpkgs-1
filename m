From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/74] micro-xrce-dds-client: track eProsima's real upstream instead of PX4's fork
Date: Fri, 30 May 2025 07:00:08 +0000
Message-ID: <412266.patch.8d14f19e6e65@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/8d14f19e6e65052af27a32488a8a4d641afd0914
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PX4-Autopilot vendors PX4/Micro-XRCE-DDS-Client as a submodule, but
diffing from the actual fork point shows its only real divergence
from eProsima's own upstream is a 19-line addition to src/c/util/time.c
coupling it to PX4-Autopilot's internal hrt_absolute_time() - otherwise
it just lags behind eProsima's own development. Nothing px4-uorb-headers
needs from this library depends on that PX4-specific timing behavior
(it isn't run inside PX4-Autopilot's lockstep-scheduled SITL
simulation), so there's no reason to carry the fork, its lag, or the
standalone-build patch this session wrote for it - track eProsima's
real v3.0.2 release directly, which never had this problem.

Bumps microcdr to 2.0.2 in lockstep: v3.0.2 requires it exactly.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../mi/micro-xrce-dds-client/package.nix      | 46 ++++++++-----------
 .../standalone-build-no-hrt.patch             | 30 ------------
 pkgs/by-name/mi/microcdr/package.nix          |  4 +-
 3 files changed, 21 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/by-name/mi/micro-xrce-dds-client/standalone-build-no-hrt.patch

diff --git a/pkgs/by-name/mi/micro-xrce-dds-client/package.nix b/pkgs/by-name/mi/micro-xrce-dds-client/package.nix
index 401bd50546aa..7c9fd3d3bea8 100644
--- a/pkgs/by-name/mi/micro-xrce-dds-client/package.nix
+++ b/pkgs/by-name/mi/micro-xrce-dds-client/package.nix
@@ -9,20 +9,27 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "micro-xrce-dds-client";
-  version = "0-unstable-2026-10-30";
+  version = "3.0.2";
 
   strictDeps = true;
   __structuredAttrs = true;
   separateDebugInfo = true;
 
-  # PX4's fork of eProsima's Micro XRCE-DDS Client. PX4-Autopilot pins this
-  # exact commit as a git submodule at
-  # src/modules/uxrce_dds_client/Micro-XRCE-DDS-Client.
+  # PX4-Autopilot vendors PX4/Micro-XRCE-DDS-Client as its
+  # src/modules/uxrce_dds_client/Micro-XRCE-DDS-Client submodule, but that
+  # fork's only real divergence from eProsima's own upstream is a 19-line
+  # addition to src/c/util/time.c coupling it to PX4-Autopilot's internal
+  # hrt_absolute_time() (drivers/drv_hrt.h, unavailable to a standalone
+  # build) - otherwise it just lags behind eProsima's own development.
+  # Nothing in px4-uorb-headers' consumption of this library depends on
+  # that PX4-specific timing behavior (it's not run inside PX4-Autopilot's
+  # lockstep-scheduled SITL simulation), so track eProsima's real upstream
+  # directly instead of the fork - it never had this problem to begin with.
   src = fetchFromGitHub {
-    owner = "PX4";
+    owner = "eProsima";
     repo = "Micro-XRCE-DDS-Client";
-    rev = "711aef423edd1820347b866d1e4164832df35d04";
-    hash = "sha256-ZnmhneL9Kgg+Tt6nBGveuBpowPYoTco6Leav/XxsEPY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vL2A2La1MdZfxO84BVVcSu31L74+PSmfk5fH5OcJtks=";
   };
 
   # UCLIENT_SUPERBUILD defaults on and would otherwise just return() early
@@ -32,9 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
   # the sandboxed nix build. Skip straight to the real build and use our own
   # microcdr package instead. UCLIENT_ISOLATED_INSTALL defaults off already
   # (unlike microcdr's UCDR_ISOLATED_INSTALL) but is set explicitly here for
-  # clarity. The UCLIENT_PIC/UCLIENT_PROFILE_* flags mirror exactly what
+  # clarity. The UCLIENT_PIC/UCLIENT_PROFILE_* flags mirror what
   # PX4-Autopilot's src/modules/uxrce_dds_client/CMakeLists.txt passes to its
-  # own (now-replaced) ExternalProject_Add of this library.
+  # own (replaced) ExternalProject_Add of PX4's fork of this library.
   cmakeFlags = [
     (lib.cmakeBool "UCLIENT_SUPERBUILD" false)
     (lib.cmakeBool "UCLIENT_ISOLATED_INSTALL" false)
@@ -48,21 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "UCLIENT_PROFILE_SHARED_MEMORY" false)
   ];
 
-  # PX4's fork replaces upstream's plain POSIX clock_gettime() in time.c with
-  # PX4-Autopilot's own hrt_absolute_time(), declared in PX4-Autopilot's own
-  # (unvendored, not part of this repo) <drivers/drv_hrt.h> - but gated on
-  # UCLIENT_PLATFORM_POSIX, this repo's own generic Linux/macOS/NuttX/Zephyr
-  # autodetect, not on anything that actually implies PX4-Autopilot's
-  # headers are available. __PX4_POSIX (left untouched by this patch) is
-  # the real signal for that: it's only ever injected by PX4-Autopilot's own
-  # in-tree build, never set by this repo's own CMakeLists.txt. Drop just
-  # UCLIENT_PLATFORM_POSIX from the two affected #if conditions so a
-  # standalone build takes the plain POSIX clock_gettime() path instead,
-  # with zero behavior change for an in-tree PX4-Autopilot build (which
-  # keeps setting __PX4_POSIX and keeps using hrt_absolute_time() exactly as
-  # before - important for SITL's lockstep-scheduler time consistency).
-  patches = [ ./standalone-build-no-hrt.patch ];
-
   # microxrcedds_clientConfig.cmake transitively find_package()s microcdr,
   # so anything that find_package(microxrcedds_client)s this package also
   # needs microcdr on its own CMAKE_PREFIX_PATH - propagate it rather than
@@ -71,11 +63,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "eProsima Micro XRCE-DDS Client (PX4 fork), bridging uORB topics to DDS/ROS 2 for PX4-Autopilot's uxrce_dds_client module";
-    homepage = "https://github.com/PX4/Micro-XRCE-DDS-Client";
+    description = "eProsima Micro XRCE-DDS Client, a C API for the eXtremely Resource Constrained Environments DDS protocol (used by PX4-Autopilot's uxrce_dds_client module)";
+    homepage = "https://github.com/eProsima/Micro-XRCE-DDS-Client";
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ pandapip1 ];
diff --git a/pkgs/by-name/mi/micro-xrce-dds-client/standalone-build-no-hrt.patch b/pkgs/by-name/mi/micro-xrce-dds-client/standalone-build-no-hrt.patch
deleted file mode 100644
index f1874237df81..000000000000
--- a/pkgs/by-name/mi/micro-xrce-dds-client/standalone-build-no-hrt.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/src/c/util/time.c b/src/c/util/time.c
-index 12aec56..0da1762 100644
---- a/src/c/util/time.c
-+++ b/src/c/util/time.c
-@@ -10,7 +10,15 @@
- #endif /* ifdef WIN32 */
- 
- // PX4
--#if defined(__PX4_NUTTX) || defined(__PX4_POSIX) || defined(UCLIENT_PLATFORM_NUTTX) || defined(UCLIENT_PLATFORM_POSIX)
-+// __PX4_POSIX is only ever injected by PX4-Autopilot's own in-tree build of
-+// this submodule (it's never set by this repo's own CMakeLists.txt), so it
-+// reliably distinguishes that from a standalone build of this library.
-+// UCLIENT_PLATFORM_POSIX, by contrast, is this repo's own generic platform
-+// autodetect (set for any Linux/macOS/NuttX/Zephyr host, including a
-+// standalone build) and was never meant to imply "drivers/drv_hrt.h is
-+// available" - drop it here so a standalone POSIX build doesn't require a
-+// PX4-Autopilot-internal header it has no access to.
-+#if defined(__PX4_NUTTX) || defined(__PX4_POSIX) || defined(UCLIENT_PLATFORM_NUTTX)
- 
- #ifdef	__cplusplus
- # define __BEGIN_DECLS	extern "C" {
-@@ -71,7 +79,7 @@ int64_t uxr_nanos(
-     struct timespec ts;
-     z_impl_clock_gettime(CLOCK_REALTIME, &ts);
-     return (((int64_t)ts.tv_sec) * 1000000000) + ts.tv_nsec;
--#elif defined(__PX4_NUTTX) || defined(__PX4_POSIX) || defined(UCLIENT_PLATFORM_NUTTX) || defined(UCLIENT_PLATFORM_POSIX)
-+#elif defined(__PX4_NUTTX) || defined(__PX4_POSIX) || defined(UCLIENT_PLATFORM_NUTTX)
- 
-     return (int64_t)(hrt_absolute_time() * 1000);
- #else
diff --git a/pkgs/by-name/mi/microcdr/package.nix b/pkgs/by-name/mi/microcdr/package.nix
index 8a6037acaa98..b86359709347 100644
--- a/pkgs/by-name/mi/microcdr/package.nix
+++ b/pkgs/by-name/mi/microcdr/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "microcdr";
-  version = "2.0.1";
+  version = "2.0.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "eProsima";
     repo = "Micro-CDR";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X5kE8dMpwXL2hzpT6vY+BHa70Fw21z++vs8nVARpxNk=";
+    hash = "sha256-OfxsJGD3nFb+92rYvZ/YF6Qj+3ZwDiSIvZaTq3flcJQ=";
   };
 
   # UCDR_SUPERBUILD defaults on and would otherwise just return() early and
