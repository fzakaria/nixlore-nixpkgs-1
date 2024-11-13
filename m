From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] gz-msgs: init
Date: Wed, 13 Nov 2024 09:09:09 +0000
Message-ID: <355629.patch.795ac5db6f4e@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/795ac5db6f4ef997140148da3d0850a446998f79
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gz-msgs/10.nix     |  0
 pkgs/development/libraries/gz-msgs/11.nix     | 17 ++++++
 pkgs/development/libraries/gz-msgs/5.nix      | 27 +++++++++
 pkgs/development/libraries/gz-msgs/8.nix      | 27 +++++++++
 pkgs/development/libraries/gz-msgs/9.nix      |  0
 .../development/libraries/gz-msgs/generic.nix | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 11 ++++
 7 files changed, 137 insertions(+)
 create mode 100644 pkgs/development/libraries/gz-msgs/10.nix
 create mode 100644 pkgs/development/libraries/gz-msgs/11.nix
 create mode 100644 pkgs/development/libraries/gz-msgs/5.nix
 create mode 100644 pkgs/development/libraries/gz-msgs/8.nix
 create mode 100644 pkgs/development/libraries/gz-msgs/9.nix
 create mode 100644 pkgs/development/libraries/gz-msgs/generic.nix

diff --git a/pkgs/development/libraries/gz-msgs/10.nix b/pkgs/development/libraries/gz-msgs/10.nix
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/libraries/gz-msgs/11.nix b/pkgs/development/libraries/gz-msgs/11.nix
new file mode 100644
index 000000000000..1a5ba42ef601
--- /dev/null
+++ b/pkgs/development/libraries/gz-msgs/11.nix
@@ -0,0 +1,17 @@
+{
+  callPackage,
+  fetchpatch,
+  gz-cmake_4,
+  gz-math_8,
+  gz-utils_3,
+}:
+
+(callPackage ./generic.nix {
+  gz-cmake = gz-cmake_4;
+  gz-math = gz-math_8;
+  gz-utils = gz-utils_3;
+})
+  {
+    version = "11.0.2";
+    hash = "sha256-PUhFOmVPRiOVWfOjAU8z8dcxKPdcoTrgRwDGXP/vsUs=";
+  }
diff --git a/pkgs/development/libraries/gz-msgs/5.nix b/pkgs/development/libraries/gz-msgs/5.nix
new file mode 100644
index 000000000000..708b3b949317
--- /dev/null
+++ b/pkgs/development/libraries/gz-msgs/5.nix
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
+    version = "5.11.0";
+    hash = "sha256-i2n8x6ubf7ibujfC8v8BcKyPRQTzLoyWMGoOEoKTBys=";
+  }
+).overrideAttrs
+  (finalAttrs: {
+    # Don't require Protobuf 3
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/gazebosim/gz-msgs/commit/0c0926c37042ac8f5aeb49ac36101acd3e084c6b.patch";
+        hash = "sha256-QnR1WtB4gbgyJKbQ4doMhfSjJBksEeQ3Us4y9KqCWeY=";
+      })
+    ];
+  })
diff --git a/pkgs/development/libraries/gz-msgs/8.nix b/pkgs/development/libraries/gz-msgs/8.nix
new file mode 100644
index 000000000000..b784953d125b
--- /dev/null
+++ b/pkgs/development/libraries/gz-msgs/8.nix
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
+    version = "8.7.0";
+    hash = "sha256-hG4UJfcq6DsyMqTWIcUQ15UCQNfdzTzwvJBpR9kmu84=";
+  }
+).overrideAttrs
+  (finalAttrs: {
+    # Don't require Protobuf 3
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/gazebosim/gz-msgs/commit/0c0926c37042ac8f5aeb49ac36101acd3e084c6b.patch";
+        hash = "sha256-QnR1WtB4gbgyJKbQ4doMhfSjJBksEeQ3Us4y9KqCWeY=";
+      })
+    ];
+  })
diff --git a/pkgs/development/libraries/gz-msgs/9.nix b/pkgs/development/libraries/gz-msgs/9.nix
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/libraries/gz-msgs/generic.nix b/pkgs/development/libraries/gz-msgs/generic.nix
new file mode 100644
index 000000000000..09127a460651
--- /dev/null
+++ b/pkgs/development/libraries/gz-msgs/generic.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  tinyxml-2,
+  protobuf,
+  gz-cmake,
+  gz-math,
+  gz-utils,
+  python3,
+}:
+
+{
+  version,
+  hash ? lib.fakeHash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gz-msgs";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "gz-msgs";
+    tag = "${
+      if lib.versionAtLeast finalAttrs.version "9.0.0" then "gz-msgs" else "ignition-msgs"
+    }${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
+    inherit hash;
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  # TODO: More propagated inputs. Is this necessary?
+  propagatedNativeBuildInputs = [ gz-cmake ];
+  propagatedBuildInputs = [
+    protobuf
+    gz-math
+    gz-utils
+    tinyxml-2
+    python3
+  ];
+
+  meta = {
+    homepage = "https://gazebosim.org/libs/msgs";
+    description = "Protobuf messages and functions for robot applications.";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      lopsided98
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e286cb24a64..e9d15b77e3c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3619,6 +3619,17 @@ with pkgs;
     gz-math_7
     gz-math_8;
 
+  inherit ({
+    ignition-msgs_5 = callPackage ../development/libraries/gz-msgs/5.nix { };
+    ignition-msgs_8 = callPackage ../development/libraries/gz-msgs/8.nix { };
+    gz-msgs_11 = callPackage ../development/libraries/gz-msgs/11.nix { };
+  })
+    ignition-msgs_5
+    ignition-msgs_8
+    gz-msgs_9
+    gz-msgs_10
+    gz-msgs_11;
+
   gzip = callPackage ../tools/compression/gzip { };
 
   pdisk = callPackage ../tools/system/pdisk {
