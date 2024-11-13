From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] sdformat: init
Date: Wed, 13 Nov 2024 09:09:07 +0000
Message-ID: <355629.patch.cd814f690701@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/cd814f690701686ed0679cab4adc8f5a67788a46
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sdformat/13.nix    | 16 +++++
 pkgs/development/libraries/sdformat/9.nix     | 15 +++++
 .../libraries/sdformat/generic.nix            | 58 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 +++
 4 files changed, 96 insertions(+)
 create mode 100644 pkgs/development/libraries/sdformat/13.nix
 create mode 100644 pkgs/development/libraries/sdformat/9.nix
 create mode 100644 pkgs/development/libraries/sdformat/generic.nix

diff --git a/pkgs/development/libraries/sdformat/13.nix b/pkgs/development/libraries/sdformat/13.nix
new file mode 100644
index 000000000000..a36027000166
--- /dev/null
+++ b/pkgs/development/libraries/sdformat/13.nix
@@ -0,0 +1,16 @@
+{
+  callPackage,
+  gz-cmake_3,
+  gz-utils_2,
+  gz-math_7,
+}:
+
+(callPackage ./generic.nix {
+  gz-cmake = gz-cmake_3;
+  gz-utils = gz-utils_2;
+  gz-math = gz-math_7;
+})
+  {
+    version = "13.8.0";
+    hash = "sha256-cqg03I/hd4Pxlawk0wojsWUAScw0NxagHWHvWbEj1Yk=";
+  }
diff --git a/pkgs/development/libraries/sdformat/9.nix b/pkgs/development/libraries/sdformat/9.nix
new file mode 100644
index 000000000000..bf944fb7dfe3
--- /dev/null
+++ b/pkgs/development/libraries/sdformat/9.nix
@@ -0,0 +1,15 @@
+{
+  callPackage,
+  ignition-cmake_2,
+  ignition-math_6,
+}:
+
+(callPackage ./generic.nix {
+  gz-cmake = ignition-cmake_2;
+  gz-utils = null;
+  gz-math = ignition-math_6;
+})
+  {
+    version = "9.10.1";
+    hash = "sha256-noHdo5SmTEq+Ws+2GmFVvP8y6QfNzl/g82qs56fEOog=";
+  }
diff --git a/pkgs/development/libraries/sdformat/generic.nix b/pkgs/development/libraries/sdformat/generic.nix
new file mode 100644
index 000000000000..67d20e36aeba
--- /dev/null
+++ b/pkgs/development/libraries/sdformat/generic.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gz-cmake,
+  ruby,
+  gz-math,
+  gz-utils,
+  tinyxml-2,
+  tinyxml,
+  urdfdom,
+}:
+
+{
+  version,
+  hash ? lib.fakeHash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sdformat";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "sdformat";
+    tag = "sdformat${lib.versions.major version}_${version}";
+    inherit hash;
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    cmake
+    gz-cmake
+    ruby
+  ];
+  buildInputs = [
+    gz-math
+    gz-utils
+    urdfdom
+  ];
+  propagatedBuildInputs = [
+    gz-math
+    (if lib.versionAtLeast version "10.0.0" then tinyxml-2 else tinyxml)
+  ];
+
+  meta = {
+    homepage = "http://sdformat.org/";
+    description = "Simulation Description Format (SDF) parser and description files";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      lopsided98
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 608455b7257a..90ca21df994c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4997,6 +4997,13 @@ with pkgs;
 
   scfbuild = python3.pkgs.callPackage ../tools/misc/scfbuild { };
 
+  inherit ({
+    sdformat_13 = callPackage ../development/libraries/sdformat/13.nix { };
+    sdformat_9 = callPackage ../development/libraries/sdformat/9.nix { };
+  })
+    sdformat_13
+    sdformat_9;
+
   securefs = darwin.apple_sdk_11_0.callPackage ../tools/filesystems/securefs { };
 
   segger-jlink-headless = callPackage ../by-name/se/segger-jlink/package.nix { headless = true; };
