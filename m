From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/74] libevents: init at 0-unstable-2026-10-27
Date: Fri, 30 May 2025 06:59:36 +0000
Message-ID: <412266.patch.467c2c99b21d@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/467c2c99b21d270bb6bb1aaa0b4acc934800b376
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C++ library for the MAVLink events protocol (health/arming check
descriptions, event parsing), used by QGroundControl's health/arming
check UI. Upstream's own CMake build already exports a proper
LibEvents::LibEvents target; the one patch here only adds installing
generated/events_generated.h, a public-API header upstream's install()
omits.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../libevents/install-generated-header.patch  | 13 ++++++
 pkgs/by-name/li/libevents/package.nix         | 44 +++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/li/libevents/install-generated-header.patch
 create mode 100644 pkgs/by-name/li/libevents/package.nix

diff --git a/pkgs/by-name/li/libevents/install-generated-header.patch b/pkgs/by-name/li/libevents/install-generated-header.patch
new file mode 100644
index 000000000000..b087c6d0157e
--- /dev/null
+++ b/pkgs/by-name/li/libevents/install-generated-header.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -48,6 +48,8 @@
+ 		EXPORT libevents
+ 		LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
+ 		PUBLIC_HEADER DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/libevents)
++install(FILES generated/events_generated.h
++		DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/libevents/generated)
+ install(EXPORT libevents
+ 		FILE libevents.cmake
+ 		DESTINATION lib/cmake/libevents
diff --git a/pkgs/by-name/li/libevents/package.nix b/pkgs/by-name/li/libevents/package.nix
new file mode 100644
index 000000000000..833dbd403e85
--- /dev/null
+++ b/pkgs/by-name/li/libevents/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libevents";
+  version = "0-unstable-2026-09-27";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  separateDebugInfo = true;
+
+  src = fetchFromGitHub {
+    owner = "mavlink";
+    repo = "libevents";
+    rev = "0ef305faa4cffdb09f01ca862ebfc108b7ff0cd5";
+    hash = "sha256-DcuY5Z3ZgsA+Je6NHVqOKaanP6FdYdetfG8qHKtZ/GM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/libs/cpp";
+
+  # Upstream installs common/, parse/ and protocol/ but not generated/, even
+  # though that header is part of the library's public API (consumers are
+  # expected to vendor the checkout directly). TODO: Upstream.
+  patches = [ ./install-generated-header.patch ];
+
+  cmakeFlags = [ (lib.cmakeBool "ENABLE_TESTING" false) ];
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "C++ library for the MAVLink events protocol (health/arming checks, event parsing)";
+    homepage = "https://github.com/mavlink/libevents";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
