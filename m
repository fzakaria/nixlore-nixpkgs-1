From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] python313Packages.zarr: 3.0.4 -> 3.1.0
Date: Sun, 12 Jan 2025 17:52:39 +0000
Message-ID: <373248.patch.c80fbada5c2b@nixpkgs.nixlore.dev>
In-Reply-To: <373248@nixpkgs.nixlore.dev>
References: <373248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373248/commits/c80fbada5c2b46202e122207f9562fb3f1d21cb1
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zarr-developers/zarr-python/releases/tag/v3.1.0
---
 .../python-modules/zarr/default.nix           | 44 ++++++++++++-------
 1 file changed, 28 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
index 2b15240576d6..5ee06ae09ca3 100644
--- a/pkgs/development/python-modules/zarr/default.nix
+++ b/pkgs/development/python-modules/zarr/default.nix
@@ -25,18 +25,21 @@
   fsspec,
   moto,
   requests,
+  tomlkit,
+  uv,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "zarr";
-  version = "3.0.4";
+  version = "3.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-br5tZdH26vteu45DT8bld7DQwDOv6/G7XNHv1GeU05g=";
+    hash = "sha256-rOWxEdxp1TFcsWVd/Q+BbFrPl5jSrZL0O2CKUsjIrCs=";
   };
 
   build-system = [
@@ -51,25 +54,28 @@ buildPythonPackage rec {
     fasteners
     numcodecs
     typing-extensions
-  ] ++ numcodecs.optional-dependencies.crc32c;
+  ]
+  ++ numcodecs.optional-dependencies.crc32c;
 
   optional-dependencies = {
     remote = [ fsspec ];
   };
 
-  nativeCheckInputs =
-    [
-      pytestCheckHook
-      pytest-asyncio
-      pytest-cov-stub
-      hypothesis
-      aiohttp
-      moto
-      requests
-    ]
-    ++ moto.optional-dependencies.s3
-    ++ moto.optional-dependencies.server
-    ++ optional-dependencies.remote;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+    hypothesis
+    aiohttp
+    moto
+    requests
+    tomlkit
+    uv
+    writableTmpDirAsHomeHook
+  ]
+  ++ moto.optional-dependencies.s3
+  ++ moto.optional-dependencies.server
+  ++ optional-dependencies.remote;
   pytestFlagsArray = [
     # Don't measure the time it takes for hypothesis related tests to succeed.
     # See https://github.com/astropy/astropy/issues/17649 for a similar
@@ -77,6 +83,12 @@ buildPythonPackage rec {
     # https://github.com/zarr-developers/zarr-python/blob/v3.0.4/tests/conftest.py#L182C1-L187C2
     "--hypothesis-profile=ci"
   ];
+  disabledTests = [
+    # 3 tests that require multiple Python versions to co-exist
+    "test_scripts_can_run"
+    "test_roundtrip_v2"
+    "test_roundtrip_v3"
+  ];
 
   pythonImportsCheck = [ "zarr" ];
 
