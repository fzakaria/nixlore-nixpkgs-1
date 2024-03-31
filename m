From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xz-sourceEquivalence: init
Date: Sun, 31 Mar 2024 20:22:51 +0000
Message-ID: <300542.patch.fdb304d61d9f@nixpkgs.nixlore.dev>
In-Reply-To: <300542@nixpkgs.nixlore.dev>
References: <300542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300542/commits/fdb304d61d9fa23f337bca62c024f8be0afe7505
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an attempt to provide source equivalence checks to our most
critical packages.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/build-support/testers/default.nix             |  2 ++
 .../testers/sourceEquivalence/tester.nix           | 14 ++++++++++++++
 pkgs/tools/compression/xz/default.nix              | 12 +++++++++++-
 pkgs/top-level/all-packages.nix                    | 11 +++++++++++
 4 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/testers/sourceEquivalence/tester.nix

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 362622d9b7ee..ff0fab6c5147 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -147,4 +147,6 @@
   hasPkgConfigModules = callPackage ./hasPkgConfigModules/tester.nix { };
 
   testMetaPkgConfig = callPackage ./testMetaPkgConfig/tester.nix { };
+
+  sourceEquivalence = callPackage ./sourceEquivalence/tester.nix { };
 }
diff --git a/pkgs/build-support/testers/sourceEquivalence/tester.nix b/pkgs/build-support/testers/sourceEquivalence/tester.nix
new file mode 100644
index 000000000000..adcab1d9d163
--- /dev/null
+++ b/pkgs/build-support/testers/sourceEquivalence/tester.nix
@@ -0,0 +1,14 @@
+{ lib, runCommand, dos2unix }:
+
+{ gitSource
+, src
+, testName ? "check-source-equivalence-${gitSource.name}-vs-${src.name}"
+}:
+
+runCommand testName {
+} ''
+  touch "$out"
+  mkdir -p tested/
+  tar xvf ${src} -C tested/ &>/dev/null
+  diff --brief --recursive --new-file --unified ${gitSource} tested/xz-5.6.1
+''
diff --git a/pkgs/tools/compression/xz/default.nix b/pkgs/tools/compression/xz/default.nix
index 480eff197088..14b2280152f2 100644
--- a/pkgs/tools/compression/xz/default.nix
+++ b/pkgs/tools/compression/xz/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl
+{ lib, stdenv, fetchurl, fetchgit
 , enableStatic ? stdenv.hostPlatform.isStatic
 , writeScript
 , testers
@@ -53,6 +53,16 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
     };
+    tests.source-equivalence = testers.sourceEquivalence {
+      # No, this is not an exception to the header note.
+      # This is a test post-bootstrap, thus, it's not a problem.
+      gitSource = fetchgit {
+        url = "https://git.tukaani.org/xz.git";
+        rev = "v${finalAttrs.version}";
+        hash = lib.fakeHash;
+      };
+      src = finalAttrs.src;
+    };
   };
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5efcdbfc1edc..df7497fba460 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10599,6 +10599,17 @@ with pkgs;
 
   xz = callPackage ../tools/compression/xz { };
 
+  xz-sourceEquivalence = testers.sourceEquivalence {
+    # No, this is not an exception to the header note.
+    # This is a test post-bootstrap, thus, it's not a problem.
+    gitSource = fetchgit {
+      url = "https://git.tukaani.org/xz.git";
+      rev = "v${xz.version}";
+      hash = "sha256-alrSXZ0KWVlti6crmdxf/qMdrvZsY5yigcV9j6GIZ6c=";
+    };
+    src = xz.src;
+  };
+
   lz4 = callPackage ../tools/compression/lz4 { };
 
   lzbench = callPackage ../tools/compression/lzbench { };
