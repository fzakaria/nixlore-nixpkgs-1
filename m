From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] gz-cmake: init
Date: Wed, 13 Nov 2024 09:09:04 +0000
Message-ID: <355629.patch.98d49cdc4217@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/98d49cdc42172deaebcf358c5c816285c656d1e2
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gz-cmake/0.nix     | 15 +++++++
 pkgs/development/libraries/gz-cmake/2.nix     |  6 +++
 pkgs/development/libraries/gz-cmake/3.nix     |  6 +++
 pkgs/development/libraries/gz-cmake/4.nix     |  6 +++
 .../libraries/gz-cmake/generic.nix            | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 11 +++++
 6 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/libraries/gz-cmake/0.nix
 create mode 100644 pkgs/development/libraries/gz-cmake/2.nix
 create mode 100644 pkgs/development/libraries/gz-cmake/3.nix
 create mode 100644 pkgs/development/libraries/gz-cmake/4.nix
 create mode 100644 pkgs/development/libraries/gz-cmake/generic.nix

diff --git a/pkgs/development/libraries/gz-cmake/0.nix b/pkgs/development/libraries/gz-cmake/0.nix
new file mode 100644
index 000000000000..8e1b77ff3eb5
--- /dev/null
+++ b/pkgs/development/libraries/gz-cmake/0.nix
@@ -0,0 +1,15 @@
+{ callPackage, fetchpatch }:
+
+((callPackage ./generic.nix { }) {
+  version = "0.6.1";
+  hash = "sha256-DwIzyLC51zQpoqZC2yJ5RMuODkQVSPROOXnUpIccdJE=";
+}).overrideAttrs
+  (finalAttrs: {
+    # Fix pkgconfig with absolute CMAKE_INSTALL_*DIR
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/gazebosim/gz-cmake/commit/fe3100f11073a82a8faf63eb629de9f77fe2b331.patch";
+        hash = "sha256-fgSAOZoQmZt/nAx2eBDyC+4+0m++crlZ2BGRH4UcuQY=";
+      })
+    ];
+  })
diff --git a/pkgs/development/libraries/gz-cmake/2.nix b/pkgs/development/libraries/gz-cmake/2.nix
new file mode 100644
index 000000000000..b5956f565592
--- /dev/null
+++ b/pkgs/development/libraries/gz-cmake/2.nix
@@ -0,0 +1,6 @@
+{ callPackage, fetchpatch }:
+
+(callPackage ./generic.nix { }) {
+  version = "2.17.2";
+  hash = "sha256-aEEUPbh1MX0VYz53p0wQAKWIoXUgf9lGhc6q0JUX9Sg=";
+}
diff --git a/pkgs/development/libraries/gz-cmake/3.nix b/pkgs/development/libraries/gz-cmake/3.nix
new file mode 100644
index 000000000000..24a6f4692b34
--- /dev/null
+++ b/pkgs/development/libraries/gz-cmake/3.nix
@@ -0,0 +1,6 @@
+{ callPackage }:
+
+(callPackage ./generic.nix { }) {
+  version = "3.5.3";
+  hash = "sha256-fnN3Fmp7F5W0JixJUEp2v/OnXzmRidS5ujmSYxIRWto=";
+}
diff --git a/pkgs/development/libraries/gz-cmake/4.nix b/pkgs/development/libraries/gz-cmake/4.nix
new file mode 100644
index 000000000000..af0911e40ff7
--- /dev/null
+++ b/pkgs/development/libraries/gz-cmake/4.nix
@@ -0,0 +1,6 @@
+{ callPackage }:
+
+(callPackage ./generic.nix { }) {
+  version = "4.0.0";
+  hash = "sha256-r1XQqx+JqH+ITZIaixgZjA/9weyPq8+LQ1N2ZsIdOK4=";
+}
diff --git a/pkgs/development/libraries/gz-cmake/generic.nix b/pkgs/development/libraries/gz-cmake/generic.nix
new file mode 100644
index 000000000000..b0ac1d5db557
--- /dev/null
+++ b/pkgs/development/libraries/gz-cmake/generic.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  pkg-config,
+}:
+
+{
+  version,
+  hash ? lib.fakeHash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gz-cmake";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "gz-cmake";
+    tag = "${if lib.versionAtLeast finalAttrs.version "3.0.0" then "gz-cmake" else "ignition-cmake"}${
+      if lib.versions.major finalAttrs.version != "0" then lib.versions.major finalAttrs.version else ""
+    }_${finalAttrs.version}";
+    inherit hash;
+  };
+
+  nativeBuildInputs = [ cmake ];
+  # pkg-config is needed to use some CMake modules in this package
+  # TODO: Does this really need to be propagated?
+  propagatedBuildInputs = [ pkg-config ];
+
+  meta = {
+    homepage = "https://gazebosim.org/libs/cmake";
+    description = "A set of CMake modules that are used by the C++-based Gazebo projects. ";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      lopsided98
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 045bd2c268f3..a95d404ce499 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3577,6 +3577,17 @@ with pkgs;
 
   gyroflow = callPackage ../applications/video/gyroflow { };
 
+  inherit ({
+    ignition-cmake_0 = callPackage ../development/libraries/gz-cmake/0.nix { };
+    ignition-cmake_2 = callPackage ../development/libraries/gz-cmake/2.nix { };
+    gz-cmake_3 = callPackage ../development/libraries/gz-cmake/3.nix { };
+    gz-cmake_4 = callPackage ../development/libraries/gz-cmake/4.nix { };
+  })
+    ignition-cmake_0
+    ignition-cmake_2
+    gz-cmake_3
+    gz-cmake_4;
+
   gzip = callPackage ../tools/compression/gzip { };
 
   pdisk = callPackage ../tools/system/pdisk {
