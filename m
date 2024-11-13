From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] gz-transport: init
Date: Wed, 13 Nov 2024 09:09:11 +0000
Message-ID: <355629.patch.6ba16cd91997@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/6ba16cd9199761f83991608f6e57c74750767854
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/gz-transport/11.nix | 18 +++++
 pkgs/development/libraries/gz-transport/8.nix | 30 +++++++++
 .../libraries/gz-transport/generic.nix        | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 ++
 4 files changed, 120 insertions(+)
 create mode 100644 pkgs/development/libraries/gz-transport/11.nix
 create mode 100644 pkgs/development/libraries/gz-transport/8.nix
 create mode 100644 pkgs/development/libraries/gz-transport/generic.nix

diff --git a/pkgs/development/libraries/gz-transport/11.nix b/pkgs/development/libraries/gz-transport/11.nix
new file mode 100644
index 000000000000..9d7e3105cc72
--- /dev/null
+++ b/pkgs/development/libraries/gz-transport/11.nix
@@ -0,0 +1,18 @@
+{
+  callPackage,
+  ignition-cmake_2,
+  ignition-math_6,
+  ignition-msgs_8,
+  ignition-utils_1,
+}:
+
+(callPackage ./generic.nix {
+  gz-cmake = ignition-cmake_2;
+  gz-math = ignition-math_6;
+  gz-msgs = ignition-msgs_8;
+  gz-utils = ignition-utils_1;
+})
+  {
+    version = "11.4.1";
+    hash = "sha256-wQ/ugKYopWgSaa6tqPrp8oQexPpnA6fa28L383OGNXM=";
+  }
diff --git a/pkgs/development/libraries/gz-transport/8.nix b/pkgs/development/libraries/gz-transport/8.nix
new file mode 100644
index 000000000000..23ad705bdf0d
--- /dev/null
+++ b/pkgs/development/libraries/gz-transport/8.nix
@@ -0,0 +1,30 @@
+{
+  callPackage,
+  fetchpatch,
+  ignition-cmake_2,
+  ignition-math_6,
+  ignition-msgs_5,
+  ignition-utils_1,
+}:
+
+(
+  (callPackage ./generic.nix {
+    gz-cmake = ignition-cmake_2;
+    gz-math = ignition-math_6;
+    gz-msgs = ignition-msgs_5;
+    gz-utils = ignition-utils_1;
+  })
+  {
+    version = "8.4.0";
+    hash = "sha256-ca11gJkGzK8AiFQc+0F98968yrnvzS4lHjWYA/JF5g8=";
+  }
+).overrideAttrs
+  (finalAttrs: {
+    # Fix compatibility with protobuf 22
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/gazebosim/gz-transport/commit/3d68f46329ec6e4efe20c5125caceae83d4f8e45.patch";
+        hash = "sha256-23qSKsMSVL4sXFQrTggyUmxBJm/6RsKsB5EI09GRNKQ=";
+      })
+    ];
+  })
diff --git a/pkgs/development/libraries/gz-transport/generic.nix b/pkgs/development/libraries/gz-transport/generic.nix
new file mode 100644
index 000000000000..46f9c9d80227
--- /dev/null
+++ b/pkgs/development/libraries/gz-transport/generic.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  gz-cmake,
+  gz-math,
+  gz-msgs,
+  gz-utils,
+  protobuf,
+  libuuid,
+  sqlite,
+  libsodium,
+  cppzmq,
+  zeromq,
+}:
+
+{
+  version,
+  hash ? lib.fakeHash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gz-transport";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "gz-transport";
+    tag = "${
+      if lib.versionAtLeast finalAttrs.version "12.0.0" then "gz-transport" else "ignition-transport"
+    }${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
+    inherit hash;
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    gz-math
+    sqlite
+    libsodium
+    gz-utils
+  ];
+
+  # TODO: More propagated inputs. How many of these are necessary?
+  propagatedNativeBuildInputs = [ gz-cmake ];
+  propagatedBuildInputs = [
+    protobuf
+    cppzmq
+    zeromq
+    libuuid
+    gz-msgs
+  ];
+
+  meta = {
+    homepage = "https://gazebosim.org/libs/transport/";
+    description = "Provides fast and efficient asyncronous message passing, services, and data logging.";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      lopsided98
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9a59fc9983e..0524e7524937 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3643,6 +3643,13 @@ with pkgs;
     gz-msgs_10
     gz-msgs_11;
 
+  inherit ({
+    ignition-transport_8 = callPackage ../development/libraries/gz-transport/8.nix { };
+    ignition-transport_11 = callPackage ../development/libraries/gz-transport/11.nix { };
+  })
+    ignition-transport_8
+    ignition-transport_11;
+
   gzip = callPackage ../tools/compression/gzip { };
 
   pdisk = callPackage ../tools/system/pdisk {
