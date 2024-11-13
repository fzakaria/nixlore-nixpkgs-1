From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] gz-tools: init
Date: Wed, 13 Nov 2024 09:09:12 +0000
Message-ID: <355629.patch.3dcc85f1ef5d@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/3dcc85f1ef5dc2f16d6c18c537285a40dcee7869
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gz-tools/1.nix       |  9 ++++
 pkgs/development/tools/gz-tools/2.nix       | 13 ++++++
 pkgs/development/tools/gz-tools/generic.nix | 51 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  7 +++
 4 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/tools/gz-tools/1.nix
 create mode 100644 pkgs/development/tools/gz-tools/2.nix
 create mode 100644 pkgs/development/tools/gz-tools/generic.nix

diff --git a/pkgs/development/tools/gz-tools/1.nix b/pkgs/development/tools/gz-tools/1.nix
new file mode 100644
index 000000000000..fd9956643a1c
--- /dev/null
+++ b/pkgs/development/tools/gz-tools/1.nix
@@ -0,0 +1,9 @@
+{ callPackage, fetchpatch }:
+
+(callPackage ./generic.nix {
+  gz-cmake = null;
+})
+  {
+    version = "1.5.0";
+    hash = "sha256-HgYT7MARRnOdUuUllxRn9pl7tsWO5RDIFDObzJQgZpc=";
+  }
diff --git a/pkgs/development/tools/gz-tools/2.nix b/pkgs/development/tools/gz-tools/2.nix
new file mode 100644
index 000000000000..2d1b949e16d9
--- /dev/null
+++ b/pkgs/development/tools/gz-tools/2.nix
@@ -0,0 +1,13 @@
+{
+  callPackage,
+  fetchpatch,
+  gz-cmake_3,
+}:
+
+(callPackage ./generic.nix {
+  gz-cmake = gz-cmake_3;
+})
+  {
+    version = "2.0.1";
+    hash = "sha256-sV/T53oVk1fgjwqn/SRTaPTukt+vAlGGxGvTN8+G6Mo=";
+  }
diff --git a/pkgs/development/tools/gz-tools/generic.nix b/pkgs/development/tools/gz-tools/generic.nix
new file mode 100644
index 000000000000..db35fb4960fc
--- /dev/null
+++ b/pkgs/development/tools/gz-tools/generic.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ruby,
+  gz-cmake,
+}:
+
+{
+  version,
+  hash ? lib.fakeHash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gz-tools";
+  inherit version;
+
+  src = fetchFromGitHub rec {
+    owner = "gazebosim";
+    repo = "gz-tools";
+    tag = "${if lib.versionAtLeast finalAttrs.version "2.0.0" then "gz-tools" else "ignition-tools"}${
+      if lib.versions.major finalAttrs.version != "1" then lib.versions.major finalAttrs.version else ""
+    }_${finalAttrs.version}";
+    inherit hash;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    gz-cmake
+  ];
+  buildInputs = [
+    ruby
+  ];
+
+  postFixup = ''
+    patchShebangs --build $out
+  '';
+
+  meta = {
+    homepage = "https://bitbucket.org/ignitionrobotics/ign-tools";
+    description = "Ignition entry point for using all the suite of ignition tools";
+    mainProgram = if lib.versionAtLeast finalAttrs.version "2.0.0" then "gz" else "ign";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      lopsided98
+    ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0524e7524937..1f85c8b04445 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3650,6 +3650,13 @@ with pkgs;
     ignition-transport_8
     ignition-transport_11;
 
+  inherit ({
+    ignition-tools_1 = callPackage ../development/tools/gz-tools/1.nix { };
+    gz-tools_2 = callPackage ../development/tools/gz-tools/2.nix { };
+  })
+    ignition-tools_1
+    gz-tools_2;
+
   gzip = callPackage ../tools/compression/gzip { };
 
   pdisk = callPackage ../tools/system/pdisk {
