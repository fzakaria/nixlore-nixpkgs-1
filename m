From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.celery: refactor
Date: Tue, 06 Aug 2024 18:37:22 +0000
Message-ID: <332791.patch.5e45f14c9b2b@nixpkgs.nixlore.dev>
In-Reply-To: <332791@nixpkgs.nixlore.dev>
References: <332791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332791/commits/5e45f14c9b2b607f9de3f1fff8e0282bbc9c3954
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove superfluous comments
---
 .../python-modules/celery/default.nix         | 68 ++++++++-----------
 1 file changed, 27 insertions(+), 41 deletions(-)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index 9e52b75e59af..578539f9582e 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -1,39 +1,31 @@
 {
-  stdenv,
   lib,
-  buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
-
-  # build-system
-  setuptools,
-
-  # dependencies
+  stdenv,
   billiard,
-  kombu,
-  vine,
-  click,
+  buildPythonPackage,
   click-didyoumean,
-  click-repl,
   click-plugins,
-  tzdata,
-  python-dateutil,
-
-  # optional-dependencies
+  click-repl,
+  click,
+  fetchPypi,
   google-cloud-storage,
+  kombu,
   moto,
   msgpack,
+  nixosTests,
   pymongo,
-  pyyaml,
-
-  # tests
   pytest-celery,
   pytest-click,
   pytest-subtests,
   pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
-  nixosTests,
+  python-dateutil,
+  pythonOlder,
+  pyyaml,
+  setuptools,
+  tzdata,
+  vine,
 }:
 
 buildPythonPackage rec {
@@ -62,28 +54,22 @@ buildPythonPackage rec {
     vine
   ];
 
-  optional-dependencies = {
+  passthru.optional-dependencies = {
     gcs = [ google-cloud-storage ];
     mongodb = [ pymongo ];
     msgpack = [ msgpack ];
     yaml = [ pyyaml ];
   };
 
-  nativeCheckInputs =
-    [
-      moto
-      pytest-celery
-      pytest-click
-      pytest-subtests
-      pytest-timeout
-      pytest-xdist
-      pytestCheckHook
-    ]
-    # based on https://github.com/celery/celery/blob/main/requirements/test.txt
-    ++ optional-dependencies.yaml
-    ++ optional-dependencies.msgpack
-    ++ optional-dependencies.mongodb
-    ++ optional-dependencies.gcs;
+  nativeCheckInputs = [
+    moto
+    pytest-celery
+    pytest-click
+    pytest-subtests
+    pytest-timeout
+    pytest-xdist
+    pytestCheckHook
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
   disabledTestPaths = [
     # test_eventlet touches network
@@ -91,7 +77,7 @@ buildPythonPackage rec {
     # test_multi tries to create directories under /var
     "t/unit/bin/test_multi.py"
     "t/unit/apps/test_multi.py"
-    # requires moto<5
+    # Test requires moto<5
     "t/unit/backends/test_s3.py"
   ];
 
@@ -102,13 +88,13 @@ buildPythonPackage rec {
       # seems to only fail on higher core counts
       # AssertionError: assert 3 == 0
       "test_setup_security_disabled_serializers"
-      # fails with pytest-xdist
+      # Tests fail with pytest-xdist
       "test_itercapture_limit"
       "test_stamping_headers_in_options"
       "test_stamping_with_replace"
     ]
     ++ lib.optionals stdenv.isDarwin [
-      # too many open files on hydra
+      # Too many open files on hydra
       "test_cleanup"
       "test_with_autoscaler_file_descriptor_safety"
       "test_with_file_descriptor_safety"
@@ -122,10 +108,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Distributed task queue";
-    mainProgram = "celery";
     homepage = "https://github.com/celery/celery/";
     changelog = "https://github.com/celery/celery/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "celery";
   };
 }
