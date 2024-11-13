From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] gz-common: init
Date: Wed, 13 Nov 2024 09:09:08 +0000
Message-ID: <355629.patch.1cbda22b584a@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/1cbda22b584aeac64b3981deb174809c115ed458
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gz-common/3.nix    | 27 ++++++++
 pkgs/development/libraries/gz-common/4.nix    | 28 ++++++++
 pkgs/development/libraries/gz-common/5.nix    | 19 ++++++
 pkgs/development/libraries/gz-common/6.nix    | 19 ++++++
 .../libraries/gz-common/generic.nix           | 66 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 11 ++++
 6 files changed, 170 insertions(+)
 create mode 100644 pkgs/development/libraries/gz-common/3.nix
 create mode 100644 pkgs/development/libraries/gz-common/4.nix
 create mode 100644 pkgs/development/libraries/gz-common/5.nix
 create mode 100644 pkgs/development/libraries/gz-common/6.nix
 create mode 100644 pkgs/development/libraries/gz-common/generic.nix

diff --git a/pkgs/development/libraries/gz-common/3.nix b/pkgs/development/libraries/gz-common/3.nix
new file mode 100644
index 000000000000..e7d4ac321ecd
--- /dev/null
+++ b/pkgs/development/libraries/gz-common/3.nix
@@ -0,0 +1,27 @@
+{
+  callPackage,
+  fetchpatch,
+  ignition-cmake_2,
+  ignition-math_6,
+}:
+
+(
+  (callPackage ./generic.nix {
+    gz-cmake = ignition-cmake_2;
+    gz-math = ignition-math_6;
+    gz-utils = null;
+  })
+  {
+    version = "3.16.0";
+    hash = "sha256-lK3c+aB+46/Pid9vO/gxUh6zicPHf4u2llvwW6KD0Ec=";
+  }
+).overrideAttrs
+  (finalAttrs: {
+    # Fix missing cstdint include
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/gazebosim/gz-common/commit/1243852c4bd8525ffc760a620e7d97f94cc2375c.patch";
+        hash = "sha256-Smk1EWcBB520kFmyrs+nka8Fj7asedhqagMDfq2liwY=";
+      })
+    ];
+  })
diff --git a/pkgs/development/libraries/gz-common/4.nix b/pkgs/development/libraries/gz-common/4.nix
new file mode 100644
index 000000000000..498bcbfea1fe
--- /dev/null
+++ b/pkgs/development/libraries/gz-common/4.nix
@@ -0,0 +1,28 @@
+{
+  callPackage,
+  fetchpatch,
+  ignition-cmake_2,
+  ignition-math_6,
+  ignition-utils_1,
+}:
+
+(
+  (callPackage ./generic.nix {
+    gz-cmake = ignition-cmake_2;
+    gz-math = ignition-math_6;
+    gz-utils = ignition-utils_1;
+  })
+  {
+    version = "4.7.0";
+    hash = "sha256-y8qp0UVXxSJm0aJeUD64+aG+gfNEboInW7F6tvHYTPI=";
+  }
+).overrideAttrs
+  (finalAttrs: {
+    # Fix missing cstdint include
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/gazebosim/gz-common/commit/1243852c4bd8525ffc760a620e7d97f94cc2375c.patch";
+        hash = "sha256-Smk1EWcBB520kFmyrs+nka8Fj7asedhqagMDfq2liwY=";
+      })
+    ];
+  })
diff --git a/pkgs/development/libraries/gz-common/5.nix b/pkgs/development/libraries/gz-common/5.nix
new file mode 100644
index 000000000000..f8d68074f0b3
--- /dev/null
+++ b/pkgs/development/libraries/gz-common/5.nix
@@ -0,0 +1,19 @@
+{
+  callPackage,
+  fetchpatch,
+  gz-cmake_4,
+  gz-math_8,
+  gz-utils_3,
+}:
+
+(
+  (callPackage ./generic.nix {
+    gz-cmake = gz-cmake_4;
+    gz-math = gz-math_8;
+    gz-utils = gz-utils_3;
+  })
+  {
+    version = "5.7.0";
+    hash = "sha256-Oo4dGN2vsVaElKf/KYjjJq6tlYLRPr0/uh6urGxvDdc=";
+  }
+)
diff --git a/pkgs/development/libraries/gz-common/6.nix b/pkgs/development/libraries/gz-common/6.nix
new file mode 100644
index 000000000000..7e32f3488437
--- /dev/null
+++ b/pkgs/development/libraries/gz-common/6.nix
@@ -0,0 +1,19 @@
+{
+  callPackage,
+  fetchpatch,
+  gz-cmake_4,
+  gz-math_8,
+  gz-utils_3,
+}:
+
+(
+  (callPackage ./generic.nix {
+    gz-cmake = gz-cmake_4;
+    gz-math = gz-math_8;
+    gz-utils = gz-utils_3;
+  })
+  {
+    version = "6.0.1";
+    hash = "sha256-gVyqzyvdGxXKRm0mpiR1nIYvceWwUDMmp85bHTEpZOE=";
+  }
+)
diff --git a/pkgs/development/libraries/gz-common/generic.nix b/pkgs/development/libraries/gz-common/generic.nix
new file mode 100644
index 000000000000..bbfb575bf164
--- /dev/null
+++ b/pkgs/development/libraries/gz-common/generic.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  gz-cmake,
+  gz-math,
+  gz-utils,
+  libuuid,
+  tinyxml-2,
+  freeimage,
+  gts,
+  ffmpeg,
+}:
+
+{
+  version,
+  hash ? lib.fakeHash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gz-common";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "gz-common";
+    tag = "${
+      if lib.versionAtLeast finalAttrs.version "5.0.0" then "gz-common" else "ignition-common"
+    }${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
+    inherit hash;
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    gz-math
+    gz-utils
+    tinyxml-2
+    gts
+    freeimage # >:(
+    ffmpeg
+  ];
+
+  # TODO: Do these really need to be propagated?
+  propagatedNativeBuildInputs = [ gz-cmake ];
+  propagatedBuildInputs = [ libuuid ];
+
+  meta = {
+    homepage = "https://gazebosim.org/libs/common/";
+    description = "Miscellaneous libraries for Gazebo";
+    longDescription = ''
+      Gazebo Common, a component of Gazebo, provides a set of libraries that cover many different use cases.
+      An audio-visual library supports processing audio and video files,
+      a graphics library can load a variety 3D mesh file formats into a generic in-memory representation,
+      and the core library of Gazebo Common contains functionality that spans Base64 encoding/decoding to thread pools.
+    '';
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      lopsided98
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90ca21df994c..5e286cb24a64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3588,6 +3588,17 @@ with pkgs;
     gz-cmake_3
     gz-cmake_4;
 
+  inherit ({
+    ignition-common_3 = callPackage ../development/libraries/gz-common/3.nix { };
+    ignition-common_4 = callPackage ../development/libraries/gz-common/4.nix { };
+    gz-common_5 = callPackage ../development/libraries/gz-common/5.nix { };
+    gz-common_6 = callPackage ../development/libraries/gz-common/6.nix { };
+  })
+    ignition-common_3
+    ignition-common_4
+    gz-common_5
+    gz-common_6;
+
   inherit ({
     ignition-utils_1 = callPackage ../development/libraries/gz-utils/1.nix { };
     gz-utils_2 = callPackage ../development/libraries/gz-utils/2.nix { };
