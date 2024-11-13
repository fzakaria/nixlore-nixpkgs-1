From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] gz-fuel-tools: init
Date: Wed, 13 Nov 2024 09:09:10 +0000
Message-ID: <355629.patch.4b7f382ba806@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/4b7f382ba806178bbd632a8b12056668b687bb96
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gz-fuel-tools/10.nix            | 16 +++++
 .../development/libraries/gz-fuel-tools/4.nix | 16 +++++
 .../development/libraries/gz-fuel-tools/7.nix | 16 +++++
 .../development/libraries/gz-fuel-tools/8.nix | 16 +++++
 .../development/libraries/gz-fuel-tools/9.nix | 16 +++++
 .../libraries/gz-fuel-tools/generic.nix       | 58 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 13 +++++
 7 files changed, 151 insertions(+)
 create mode 100644 pkgs/development/libraries/gz-fuel-tools/10.nix
 create mode 100644 pkgs/development/libraries/gz-fuel-tools/4.nix
 create mode 100644 pkgs/development/libraries/gz-fuel-tools/7.nix
 create mode 100644 pkgs/development/libraries/gz-fuel-tools/8.nix
 create mode 100644 pkgs/development/libraries/gz-fuel-tools/9.nix
 create mode 100644 pkgs/development/libraries/gz-fuel-tools/generic.nix

diff --git a/pkgs/development/libraries/gz-fuel-tools/10.nix b/pkgs/development/libraries/gz-fuel-tools/10.nix
new file mode 100644
index 000000000000..b027da2df223
--- /dev/null
+++ b/pkgs/development/libraries/gz-fuel-tools/10.nix
@@ -0,0 +1,16 @@
+{
+  callPackage,
+  gz-cmake_4,
+  gz-common_6,
+  gz-msgs_11,
+}:
+
+(callPackage ./generic.nix {
+  gz-cmake = gz-cmake_4;
+  gz-common = gz-common_6;
+  gz-msgs = gz-msgs_11;
+})
+  {
+    version = "10.0.0";
+    hash = "sha256-9WskZnci7D09aW32lzmdtlhRBM+hcmhG6iNgf3OC1js=";
+  }
diff --git a/pkgs/development/libraries/gz-fuel-tools/4.nix b/pkgs/development/libraries/gz-fuel-tools/4.nix
new file mode 100644
index 000000000000..95a874ba5f07
--- /dev/null
+++ b/pkgs/development/libraries/gz-fuel-tools/4.nix
@@ -0,0 +1,16 @@
+{
+  callPackage,
+  ignition-cmake_2,
+  ignition-common_3,
+  ignition-msgs_5,
+}:
+
+(callPackage ./generic.nix {
+  gz-cmake = ignition-cmake_2;
+  gz-common = ignition-common_3;
+  gz-msgs = ignition-msgs_5;
+})
+  {
+    version = "4.8.3";
+    hash = "sha256-Fa/xKb5J37OM0p8HB+Iu1cA47BbPBYZkO4z8XhSB5oc=";
+  }
diff --git a/pkgs/development/libraries/gz-fuel-tools/7.nix b/pkgs/development/libraries/gz-fuel-tools/7.nix
new file mode 100644
index 000000000000..7f6fc03a5c2b
--- /dev/null
+++ b/pkgs/development/libraries/gz-fuel-tools/7.nix
@@ -0,0 +1,16 @@
+{
+  callPackage,
+  ignition-cmake_2,
+  ignition-common_4,
+  ignition-msgs_8,
+}:
+
+(callPackage ./generic.nix {
+  gz-cmake = ignition-cmake_2;
+  gz-common = ignition-common_4;
+  gz-msgs = ignition-msgs_8;
+})
+  {
+    version = "7.2.2";
+    hash = "sha256-SgU7OuD6OoSvC2UJyZUFjc6IOMY7tukGGg5Ef5pGCPY=";
+  }
diff --git a/pkgs/development/libraries/gz-fuel-tools/8.nix b/pkgs/development/libraries/gz-fuel-tools/8.nix
new file mode 100644
index 000000000000..60cf43bf11fd
--- /dev/null
+++ b/pkgs/development/libraries/gz-fuel-tools/8.nix
@@ -0,0 +1,16 @@
+{
+  callPackage,
+  gz-cmake_3,
+  gz-common_5,
+  gz-msgs_9,
+}:
+
+# TODO: Incomplete, untested
+(callPackage ./generic.nix {
+  gz-cmake = gz-cmake_3;
+  gz-common = gz-common_5;
+  gz-msgs = gz-msgs_9;
+})
+  {
+    version = "8.2.0";
+  }
diff --git a/pkgs/development/libraries/gz-fuel-tools/9.nix b/pkgs/development/libraries/gz-fuel-tools/9.nix
new file mode 100644
index 000000000000..412d4bb67e32
--- /dev/null
+++ b/pkgs/development/libraries/gz-fuel-tools/9.nix
@@ -0,0 +1,16 @@
+{
+  callPackage,
+  gz-cmake_3,
+  gz-common_5,
+  gz-msgs_10,
+}:
+
+# TODO: Incomplete, untested
+(callPackage ./generic.nix {
+  gz-cmake = gz-cmake_3;
+  gz-common = gz-common_5;
+  gz-msgs = gz-msgs_10;
+})
+  {
+    version = "9.1.0";
+  }
diff --git a/pkgs/development/libraries/gz-fuel-tools/generic.nix b/pkgs/development/libraries/gz-fuel-tools/generic.nix
new file mode 100644
index 000000000000..eaf1be235d59
--- /dev/null
+++ b/pkgs/development/libraries/gz-fuel-tools/generic.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gz-cmake,
+  gz-common,
+  gz-msgs,
+  tinyxml-2,
+  curl,
+  jsoncpp,
+  libyaml,
+  libzip,
+}:
+
+{
+  version,
+  hash ? lib.fakeHash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gz-fuel-tools";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "gz-fuel-tools";
+    tag = "${
+      if lib.versionAtLeast finalAttrs.version "8.0.0" then "gz-fuel-tools" else "ignition-fuel-tools"
+    }${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
+    inherit hash;
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  # TODO: This is a *lot* of propagated inputs. Is this **really** necessary?
+  propagatedNativeBuildInputs = [ gz-cmake ];
+  propagatedBuildInputs = [
+    gz-common
+    tinyxml-2
+    curl
+    jsoncpp
+    libyaml
+    libzip
+    gz-msgs
+  ];
+
+  meta = {
+    homepage = "https://gazebosim.org/libs/fuel_tools";
+    description = "Classes and tools for interacting with Gazebo Fuel";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      lopsided98
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9d15b77e3c5..a9a59fc9983e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3599,6 +3599,19 @@ with pkgs;
     gz-common_5
     gz-common_6;
 
+  inherit ({
+    ignition-fuel-tools_4 = callPackage ../development/libraries/gz-fuel-tools/4.nix { };
+    ignition-fuel-tools_7 = callPackage ../development/libraries/gz-fuel-tools/7.nix { };
+    gz-fuel-tools_8 = callPackage ../development/libraries/gz-fuel-tools/8.nix { };
+    gz-fuel-tools_9 = callPackage ../development/libraries/gz-fuel-tools/9.nix { };
+    gz-fuel-tools_10 = callPackage ../development/libraries/gz-fuel-tools/10.nix { };
+  })
+    ignition-fuel-tools_4
+    ignition-fuel-tools_7
+    gz-fuel-tools_8
+    gz-fuel-tools_9
+    gz-fuel-tools_10;
+
   inherit ({
     ignition-utils_1 = callPackage ../development/libraries/gz-utils/1.nix { };
     gz-utils_2 = callPackage ../development/libraries/gz-utils/2.nix { };
