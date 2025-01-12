From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] python312Packages.zarr: 2.18.7 -> 3.0.2
Date: Sun, 12 Jan 2025 17:52:33 +0000
Message-ID: <373248.patch.2b522565f7b3@nixpkgs.nixlore.dev>
In-Reply-To: <373248@nixpkgs.nixlore.dev>
References: <373248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373248/commits/2b522565f7b3c3369197e58592beb14c63e8c1f0
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zarr/default.nix           | 49 ++++++++++++++-----
 1 file changed, 36 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
index a203a9b2254c..922344ec781e 100644
--- a/pkgs/development/python-modules/zarr/default.nix
+++ b/pkgs/development/python-modules/zarr/default.nix
@@ -5,50 +5,73 @@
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
+  typing-extensions,
 
   # tests
   pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+  hypothesis,
+  aiohttp,
+  fsspec,
+  moto,
+  requests,
 }:
 
 buildPythonPackage rec {
   pname = "zarr";
-  version = "2.18.7";
+  version = "3.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.11";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-srj2bxTaxK9msYDSM4gZmBuYH3Dhlsmmbmv6qeWVcvU=";
+    hash = "sha256-A2stq/+p8BSMrVenvmxp2XYfazuDO2G30pwu6Kg2tGw=";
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
-  ]
-  ++ numcodecs.optional-dependencies.msgpack;
+    typing-extensions
+  ] ++ numcodecs.optional-dependencies.crc32c;
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  optional-dependencies = {
+    remote = [ fsspec ];
+  };
 
-  pythonImportsCheck = [ "zarr" ];
+  nativeCheckInputs =
+    [
+      pytestCheckHook
+      pytest-asyncio
+      pytest-cov-stub
+      hypothesis
+      aiohttp
+      moto
+      requests
+    ]
+    ++ moto.optional-dependencies.s3
+    ++ moto.optional-dependencies.server
+    ++ optional-dependencies.remote;
 
-  # FIXME remove once zarr's reverse dependencies support v3
-  passthru.skipBulkUpdate = true;
+  pythonImportsCheck = [ "zarr" ];
 
   meta = {
     description = "Implementation of chunked, compressed, N-dimensional arrays for Python";
