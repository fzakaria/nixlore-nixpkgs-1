From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/74] micro-xrce-dds-client: init at 0-unstable-2026-10-30
Date: Fri, 30 May 2025 06:59:52 +0000
Message-ID: <412266.patch.3e4cccfbb3cb@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/3e4cccfbb3cbdb6c24edb449e67c843a888e474a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Standalone package for PX4's fork of eProsima's Micro XRCE-DDS
Client, built with UCLIENT_SUPERBUILD=OFF against the real microcdr
package instead of upstream's own ExternalProject_Add vendoring (which
fetches microcdr over the network at build time, incompatible with
the sandboxed nix build).

Also patches src/c/util/time.c to drop the UCLIENT_PLATFORM_POSIX
branch that called PX4-Autopilot's hrt_absolute_time() (only available
from inside a PX4-Autopilot checkout) in favor of the plain POSIX
clock_gettime() path, so this library can stand on its own as an
independent, linkable package.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../mi/micro-xrce-dds-client/package.nix      | 79 +++++++++++++++++++
 .../posix-use-clock_gettime.patch             | 20 +++++
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/mi/micro-xrce-dds-client/package.nix
 create mode 100644 pkgs/by-name/mi/micro-xrce-dds-client/posix-use-clock_gettime.patch

diff --git a/pkgs/by-name/mi/micro-xrce-dds-client/package.nix b/pkgs/by-name/mi/micro-xrce-dds-client/package.nix
new file mode 100644
index 000000000000..742e602bf4dc
--- /dev/null
+++ b/pkgs/by-name/mi/micro-xrce-dds-client/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  microcdr,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "micro-xrce-dds-client";
+  version = "0-unstable-2026-10-30";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  separateDebugInfo = true;
+
+  # PX4's fork of eProsima's Micro XRCE-DDS Client. PX4-Autopilot pins this
+  # exact commit as a git submodule at
+  # src/modules/uxrce_dds_client/Micro-XRCE-DDS-Client.
+  src = fetchFromGitHub {
+    owner = "PX4";
+    repo = "Micro-XRCE-DDS-Client";
+    rev = "711aef423edd1820347b866d1e4164832df35d04";
+    hash = "sha256-ZnmhneL9Kgg+Tt6nBGveuBpowPYoTco6Leav/XxsEPY=";
+  };
+
+  # UCLIENT_SUPERBUILD defaults on and would otherwise just return() early
+  # and delegate to cmake/SuperBuild.cmake, which vendors+rebuilds microcdr
+  # itself via an ExternalProject_Add(... GIT_REPOSITORY ...) that fetches
+  # over the network at build time (not configure time) - incompatible with
+  # the sandboxed nix build. Skip straight to the real build and use our own
+  # microcdr package instead. UCLIENT_ISOLATED_INSTALL defaults off already
+  # (unlike microcdr's UCDR_ISOLATED_INSTALL) but is set explicitly here for
+  # clarity. The UCLIENT_PIC/UCLIENT_PROFILE_* flags mirror exactly what
+  # PX4-Autopilot's src/modules/uxrce_dds_client/CMakeLists.txt passes to its
+  # own (now-replaced) ExternalProject_Add of this library.
+  cmakeFlags = [
+    (lib.cmakeBool "UCLIENT_SUPERBUILD" false)
+    (lib.cmakeBool "UCLIENT_ISOLATED_INSTALL" false)
+    (lib.cmakeBool "UCLIENT_PIC" false)
+    (lib.cmakeBool "UCLIENT_PROFILE_TCP" false)
+    (lib.cmakeBool "UCLIENT_PROFILE_UDP" true)
+    (lib.cmakeBool "UCLIENT_PROFILE_SERIAL" true)
+    (lib.cmakeBool "UCLIENT_PROFILE_DISCOVERY" false)
+    (lib.cmakeBool "UCLIENT_PROFILE_CUSTOM_TRANSPORT" false)
+    (lib.cmakeBool "UCLIENT_PROFILE_MULTITHREAD" false)
+    (lib.cmakeBool "UCLIENT_PROFILE_SHARED_MEMORY" false)
+  ];
+
+  # PX4's fork replaces upstream's plain POSIX clock_gettime() in time.c with
+  # PX4-Autopilot's own hrt_absolute_time(), declared in PX4-Autopilot's own
+  # (unvendored, not part of this repo) <drivers/drv_hrt.h>. That coupling
+  # only works when this submodule is compiled from inside a PX4-Autopilot
+  # checkout (which forwards its own include dirs into this project's build)
+  # - restore the plain POSIX time source so this library can stand on its
+  # own as an independent, linkable package. TODO: Upstream to PX4's fork,
+  # or gate it behind a PX4-Autopilot-provided define instead of
+  # UCLIENT_PLATFORM_POSIX so out-of-tree consumers aren't affected.
+  patches = [ ./posix-use-clock_gettime.patch ];
+
+  # microxrcedds_clientConfig.cmake transitively find_package()s microcdr,
+  # so anything that find_package(microxrcedds_client)s this package also
+  # needs microcdr on its own CMAKE_PREFIX_PATH - propagate it rather than
+  # keeping it a plain (non-propagated) buildInput.
+  propagatedBuildInputs = [ microcdr ];
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "eProsima Micro XRCE-DDS Client (PX4 fork), bridging uORB topics to DDS/ROS 2 for PX4-Autopilot's uxrce_dds_client module";
+    homepage = "https://github.com/PX4/Micro-XRCE-DDS-Client";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
diff --git a/pkgs/by-name/mi/micro-xrce-dds-client/posix-use-clock_gettime.patch b/pkgs/by-name/mi/micro-xrce-dds-client/posix-use-clock_gettime.patch
new file mode 100644
index 000000000000..be1d1df87746
--- /dev/null
+++ b/pkgs/by-name/mi/micro-xrce-dds-client/posix-use-clock_gettime.patch
@@ -0,0 +1,20 @@
+--- a/src/c/util/time.c	2026-10-30 13:30:37.381052886 -0400
++++ b/src/c/util/time.c	2026-10-30 13:30:54.407145531 -0400
+@@ -10,7 +10,7 @@
+ #endif /* ifdef WIN32 */
+ 
+ // PX4
+-#if defined(__PX4_NUTTX) || defined(__PX4_POSIX) || defined(UCLIENT_PLATFORM_NUTTX) || defined(UCLIENT_PLATFORM_POSIX)
++#if defined(__PX4_NUTTX) || defined(UCLIENT_PLATFORM_NUTTX)
+ 
+ #ifdef	__cplusplus
+ # define __BEGIN_DECLS	extern "C" {
+@@ -71,7 +71,7 @@
+     struct timespec ts;
+     z_impl_clock_gettime(CLOCK_REALTIME, &ts);
+     return (((int64_t)ts.tv_sec) * 1000000000) + ts.tv_nsec;
+-#elif defined(__PX4_NUTTX) || defined(__PX4_POSIX) || defined(UCLIENT_PLATFORM_NUTTX) || defined(UCLIENT_PLATFORM_POSIX)
++#elif defined(__PX4_NUTTX) || defined(UCLIENT_PLATFORM_NUTTX)
+ 
+     return (int64_t)(hrt_absolute_time() * 1000);
+ #else
