From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] gz-utils: init
Date: Wed, 13 Nov 2024 09:09:05 +0000
Message-ID: <355629.patch.c3f5188c752d@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/c3f5188c752d80886be1c86aed0a0191f215e4e4
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gz-utils/1.nix     | 12 ++++
 pkgs/development/libraries/gz-utils/2.nix     | 12 ++++
 pkgs/development/libraries/gz-utils/3.nix     | 12 ++++
 .../libraries/gz-utils/generic.nix            | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  9 +++
 5 files changed, 114 insertions(+)
 create mode 100644 pkgs/development/libraries/gz-utils/1.nix
 create mode 100644 pkgs/development/libraries/gz-utils/2.nix
 create mode 100644 pkgs/development/libraries/gz-utils/3.nix
 create mode 100644 pkgs/development/libraries/gz-utils/generic.nix

diff --git a/pkgs/development/libraries/gz-utils/1.nix b/pkgs/development/libraries/gz-utils/1.nix
new file mode 100644
index 000000000000..e45bbd598e40
--- /dev/null
+++ b/pkgs/development/libraries/gz-utils/1.nix
@@ -0,0 +1,12 @@
+{
+  callPackage,
+  ignition-cmake_2,
+}:
+
+(callPackage ./generic.nix {
+  gz-cmake = ignition-cmake_2;
+})
+  {
+    version = "1.5.1";
+    hash = "sha256-Ymlw1SBoSlHwxe/4E3jdMy8ECCFNy8YGboqTQi6UIs4=";
+  }
diff --git a/pkgs/development/libraries/gz-utils/2.nix b/pkgs/development/libraries/gz-utils/2.nix
new file mode 100644
index 000000000000..42643509129c
--- /dev/null
+++ b/pkgs/development/libraries/gz-utils/2.nix
@@ -0,0 +1,12 @@
+{
+  callPackage,
+  gz-cmake_3,
+}:
+
+(callPackage ./generic.nix {
+  gz-cmake = gz-cmake_3;
+})
+  {
+    version = "2.2.0";
+    hash = "sha256-dNoDOZtk/zseHuOM5mOPHkXKU7wqxxKrFnh7e09bjRA=";
+  }
diff --git a/pkgs/development/libraries/gz-utils/3.nix b/pkgs/development/libraries/gz-utils/3.nix
new file mode 100644
index 000000000000..3dcd390e496f
--- /dev/null
+++ b/pkgs/development/libraries/gz-utils/3.nix
@@ -0,0 +1,12 @@
+{
+  callPackage,
+  gz-cmake_4,
+}:
+
+(callPackage ./generic.nix {
+  gz-cmake = gz-cmake_4;
+})
+  {
+    version = "3.0.0";
+    hash = "sha256-maq0iGCGbrjVGwBNNIYYSAKXxszwlAJS4FLrGNxsA5c=";
+  }
diff --git a/pkgs/development/libraries/gz-utils/generic.nix b/pkgs/development/libraries/gz-utils/generic.nix
new file mode 100644
index 000000000000..c7c09de76145
--- /dev/null
+++ b/pkgs/development/libraries/gz-utils/generic.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  cli11,
+  cppcheck,
+  doxygen,
+  gz-cmake,
+  spdlog,
+  python3,
+}:
+
+{
+  version,
+  hash ? lib.fakeHash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gz-utils";
+  inherit version;
+
+  src = fetchFromGitHub rec {
+    owner = "gazebosim";
+    repo = "gz-utils";
+    tag = "${
+      if lib.versionAtLeast finalAttrs.version "2.0.0" then "gz-utils" else "ignition-utils"
+    }${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
+    inherit hash;
+  };
+
+  buildInputs = [
+    cli11
+    python3
+  ];
+  nativeBuildInputs = [
+    cmake
+    gz-cmake
+    doxygen
+    cppcheck
+  ];
+
+  propagatedBuildInputs = [ spdlog ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" true)
+    (lib.cmakeFeature "CMAKE_POLICY_DEFAULT_CMP0177" "NEW")
+  ];
+
+  # TODO: It looks like this isn't being run?
+  checkPhase = ''
+    runHook preCheck
+
+    make test
+
+    runHook postCheck
+  '';
+
+  meta = {
+    homepage = "https://gazebosim.org/libs/utils";
+    description = "Classes and functions for robot applications";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      lopsided98
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a95d404ce499..b714eb2aa8cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3588,6 +3588,15 @@ with pkgs;
     gz-cmake_3
     gz-cmake_4;
 
+  inherit ({
+    ignition-utils_1 = callPackage ../development/libraries/gz-utils/1.nix { };
+    gz-utils_2 = callPackage ../development/libraries/gz-utils/2.nix { };
+    gz-utils_3 = callPackage ../development/libraries/gz-utils/3.nix { };
+  })
+    ignition-utils_1
+    gz-utils_2
+    gz-utils_3;
+
   gzip = callPackage ../tools/compression/gzip { };
 
   pdisk = callPackage ../tools/system/pdisk {
