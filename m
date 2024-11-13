From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] gz-math: init
Date: Wed, 13 Nov 2024 09:09:06 +0000
Message-ID: <355629.patch.ef0e2a6badaa@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/ef0e2a6badaa4f3e5b068004efc29a426f7b977c
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gz-math/4.nix      | 13 +++++
 pkgs/development/libraries/gz-math/6.nix      | 13 +++++
 pkgs/development/libraries/gz-math/7.nix      | 14 ++++++
 pkgs/development/libraries/gz-math/8.nix      | 14 ++++++
 .../development/libraries/gz-math/generic.nix | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 11 +++++
 6 files changed, 114 insertions(+)
 create mode 100644 pkgs/development/libraries/gz-math/4.nix
 create mode 100644 pkgs/development/libraries/gz-math/6.nix
 create mode 100644 pkgs/development/libraries/gz-math/7.nix
 create mode 100644 pkgs/development/libraries/gz-math/8.nix
 create mode 100644 pkgs/development/libraries/gz-math/generic.nix

diff --git a/pkgs/development/libraries/gz-math/4.nix b/pkgs/development/libraries/gz-math/4.nix
new file mode 100644
index 000000000000..923c53ea597b
--- /dev/null
+++ b/pkgs/development/libraries/gz-math/4.nix
@@ -0,0 +1,13 @@
+{
+  callPackage,
+  ignition-cmake_0,
+}:
+
+(callPackage ./generic.nix {
+  gz-cmake = ignition-cmake_0;
+  gz-utils = null;
+})
+  {
+    version = "4.0.0";
+    hash = "sha256-GDydOD/n8Ip6cVCBsLhgzweCgRVQjJCwVqIbV1lvfKM=";
+  }
diff --git a/pkgs/development/libraries/gz-math/6.nix b/pkgs/development/libraries/gz-math/6.nix
new file mode 100644
index 000000000000..3704f853bb6a
--- /dev/null
+++ b/pkgs/development/libraries/gz-math/6.nix
@@ -0,0 +1,13 @@
+{
+  callPackage,
+  ignition-cmake_2,
+}:
+
+(callPackage ./generic.nix {
+  gz-cmake = ignition-cmake_2;
+  gz-utils = null;
+})
+  {
+    version = "6.15.1";
+    hash = "sha256-G6m7mg0xlnXknznLhFPbN/f80DUnWlFksfLAH6339Io=";
+  }
diff --git a/pkgs/development/libraries/gz-math/7.nix b/pkgs/development/libraries/gz-math/7.nix
new file mode 100644
index 000000000000..c799125fc6ed
--- /dev/null
+++ b/pkgs/development/libraries/gz-math/7.nix
@@ -0,0 +1,14 @@
+{
+  callPackage,
+  gz-cmake_3,
+  gz-utils_2,
+}:
+
+(callPackage ./generic.nix {
+  gz-cmake = gz-cmake_3;
+  gz-utils = gz-utils_2;
+})
+  {
+    version = "7.5.1";
+    hash = "sha256-RxCZiU0h0skVPBSn+PMtkdwEabmTKl+0PYDpl9SQoq8=";
+  }
diff --git a/pkgs/development/libraries/gz-math/8.nix b/pkgs/development/libraries/gz-math/8.nix
new file mode 100644
index 000000000000..71e4577fb26f
--- /dev/null
+++ b/pkgs/development/libraries/gz-math/8.nix
@@ -0,0 +1,14 @@
+{
+  callPackage,
+  gz-cmake_4,
+  gz-utils_3,
+}:
+
+(callPackage ./generic.nix {
+  gz-cmake = gz-cmake_4;
+  gz-utils = gz-utils_3;
+})
+  {
+    version = "8.0.0";
+    hash = "sha256-3+846hhsaBaiFLIURlXQx6Z1+VYfp9UZgjdl96JvrRw=";
+  }
diff --git a/pkgs/development/libraries/gz-math/generic.nix b/pkgs/development/libraries/gz-math/generic.nix
new file mode 100644
index 000000000000..48a1405139c1
--- /dev/null
+++ b/pkgs/development/libraries/gz-math/generic.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gz-cmake,
+  gz-utils,
+  eigen,
+  python3,
+}:
+
+{
+  version,
+  hash ? lib.fakeHash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gz-math";
+  inherit version;
+
+  src = fetchFromGitHub rec {
+    owner = "gazebosim";
+    repo = "gz-math";
+    tag = "${
+      if lib.versionAtLeast finalAttrs.version "7.0.0" then "gz-math" else "ignition-math"
+    }${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
+    inherit hash;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    gz-cmake
+  ];
+  buildInputs = [
+    gz-utils
+    eigen
+  ] ++ lib.optional (lib.versionAtLeast version "8.0.0") python3;
+
+  meta = {
+    homepage = "https://gazebosim.org/libs/math";
+    description = "General purpose math library for robot applications. ";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      lopsided98
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b714eb2aa8cd..608455b7257a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3597,6 +3597,17 @@ with pkgs;
     gz-utils_2
     gz-utils_3;
 
+  inherit ({
+    ignition-math_4 = callPackage ../development/libraries/gz-math/4.nix { };
+    ignition-math_6 = callPackage ../development/libraries/gz-math/6.nix { };
+    gz-math_7 = callPackage ../development/libraries/gz-math/7.nix { };
+    gz-math_8 = callPackage ../development/libraries/gz-math/8.nix { };
+  })
+    ignition-math_4
+    ignition-math_6
+    gz-math_7
+    gz-math_8;
+
   gzip = callPackage ../tools/compression/gzip { };
 
   pdisk = callPackage ../tools/system/pdisk {
