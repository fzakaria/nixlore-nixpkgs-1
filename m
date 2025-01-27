From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3Packages.zarr: 2.18.3 -> 3.0.1
Date: Mon, 27 Jan 2025 09:03:07 +0000
Message-ID: <377253.patch.d63c6c918669@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/d63c6c91866921a7c64a0d6a15a75a8f5b459351
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zarr-developers/zarr-python/releases/tag/v3.0.1
---
 .../python-modules/zarr/default.nix           | 35 ++++++++++++++++---
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
index cc38c78b3c48..2524c320b184 100644
--- a/pkgs/development/python-modules/zarr/default.nix
+++ b/pkgs/development/python-modules/zarr/default.nix
@@ -5,43 +5,68 @@
   pythonOlder,
 
   # build-system
-  setuptools-scm,
+  hatchling,
+  hatch-vcs,
 
   # dependencies
   asciitree,
+  donfig,
   numpy,
   fasteners,
   numcodecs,
 
   # tests
+  aiohttp,
+  botocore,
+  fsspec,
+  hypothesis,
+  pytest-asyncio,
   pytestCheckHook,
+  requests,
+  rich,
 }:
 
 buildPythonPackage rec {
   pname = "zarr";
-  version = "2.18.3";
+  version = "3.0.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-JYDYy23YRiF3GhDTHE13fcqKJ3BqGomyn0LS034t9c4=";
+    hash = "sha256-AzhZxWA9ycKeU69JTt4ktC8bdh0rtiVGaZCjuKmvt5I=";
   };
 
   build-system = [
-    setuptools-scm
+    hatchling
+    hatch-vcs
   ];
 
   dependencies = [
     asciitree
+    donfig
     numpy
     fasteners
     numcodecs
-  ] ++ numcodecs.optional-dependencies.msgpack;
+  ] ++ numcodecs.optional-dependencies.crc32c;
 
   nativeCheckInputs = [
+    aiohttp
+    botocore
+    fsspec
+    hypothesis
+    pytest-asyncio
     pytestCheckHook
+    requests
+    rich
+  ];
+
+  disabledTests = [
+    # flaky
+    "test_vindex"
+    "test_zarr_hierarchy"
+    "test_zarr_store"
   ];
 
   pythonImportsCheck = [ "zarr" ];
