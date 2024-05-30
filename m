From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.tensorflow-metadata: 1.14.0 -> 1.16.1
Date: Thu, 30 May 2024 09:33:00 +0000
Message-ID: <315845.patch.8bbf8287d5bb@nixpkgs.nixlore.dev>
In-Reply-To: <315845@nixpkgs.nixlore.dev>
References: <315845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315845/commits/8bbf8287d5bb2a895d7070a96beda4af3794b79e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/tensorflow/metadata/compare/refs/tags/v1.14.0...v1.16.1

Changelog: https://github.com/tensorflow/metadata/releases/tag/v1.16.1
---
 .../tensorflow-metadata/build.patch           | 12 +++--
 .../tensorflow-metadata/default.nix           | 44 +++++++++++++------
 pkgs/top-level/python-packages.nix            |  4 +-
 3 files changed, 38 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow-metadata/build.patch b/pkgs/development/python-modules/tensorflow-metadata/build.patch
index 5b570bf72062..14469d1f60fa 100644
--- a/pkgs/development/python-modules/tensorflow-metadata/build.patch
+++ b/pkgs/development/python-modules/tensorflow-metadata/build.patch
@@ -1,15 +1,13 @@
 diff --git a/setup.py b/setup.py
-index 7a09b2f..94c5aa6 100644
+index 30ac370..a05812d 100644
 --- a/setup.py
 +++ b/setup.py
-@@ -137,8 +137,5 @@ setup(
-     long_description_content_type='text/markdown',
+@@ -141,8 +141,4 @@ setup(
      keywords='tensorflow metadata tfx',
      download_url='https://github.com/tensorflow/metadata/tags',
--    requires=[],
+     requires=[],
 -    cmdclass={
 -        'build': _BuildCommand,
 -        'bazel_build': _BazelBuildCommand,
--    })
-+    requires=[]
-+    )
+-    },
+ )
diff --git a/pkgs/development/python-modules/tensorflow-metadata/default.nix b/pkgs/development/python-modules/tensorflow-metadata/default.nix
index 14a1d00dc450..d97db3ed9c20 100644
--- a/pkgs/development/python-modules/tensorflow-metadata/default.nix
+++ b/pkgs/development/python-modules/tensorflow-metadata/default.nix
@@ -1,30 +1,41 @@
 {
-  absl-py,
+  lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # nativeBuildInputs
+  protobuf-core,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  absl-py,
   googleapis-common-protos,
   protobuf,
-  lib,
 }:
 
 buildPythonPackage rec {
   pname = "tensorflow-metadata";
-  version = "1.14.0";
-  format = "setuptools";
+  version = "1.16.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tensorflow";
     repo = "metadata";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ZfX25CaV+tZVdas+n7O6Gqv1GxOP1iwippIXxfhcOfg=";
+    hash = "sha256-MP5P4kFACT1guZVU3f9YrnKeQaUK0Tnu7edKRy4yvlM=";
   };
 
   patches = [ ./build.patch ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace 'protobuf>=3.13,<4' 'protobuf>=3.13'
-  '';
+  nativeBuildInputs = [
+    protobuf-core
+  ];
+
+  build-system = [
+    setuptools
+  ];
 
   # Default build pulls in Bazel + extra deps, given the actual build
   # is literally three lines (see below) - replace it with custom build.
@@ -34,7 +45,7 @@ buildPythonPackage rec {
     done
   '';
 
-  propagatedBuildInputs = [
+  dependencies = [
     absl-py
     googleapis-common-protos
     protobuf
@@ -43,12 +54,17 @@ buildPythonPackage rec {
   # has no tests
   doCheck = false;
 
-  pythonImportsCheck = [ "tensorflow_metadata" ];
+  pythonImportsCheck = [
+    "tensorflow_metadata"
+    "tensorflow_metadata.proto.v0"
+    "google.protobuf.runtime_version"
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Standard representations for metadata that are useful when training machine learning models with TensorFlow";
     homepage = "https://github.com/tensorflow/metadata";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ ndl ];
+    changelog = "https://github.com/tensorflow/metadata/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ndl ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f76e09765315..a36ca38d684e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15524,7 +15524,9 @@ self: super: with self; {
 
   tensorflow-estimator-bin = callPackage ../development/python-modules/tensorflow-estimator/bin.nix { };
 
-  tensorflow-metadata = callPackage ../development/python-modules/tensorflow-metadata { };
+  tensorflow-metadata = callPackage ../development/python-modules/tensorflow-metadata {
+    protobuf-core = pkgs.protobuf;
+  };
 
   tensorflow-probability = callPackage ../development/python-modules/tensorflow-probability { };
 
