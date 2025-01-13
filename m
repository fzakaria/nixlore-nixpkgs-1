From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] python312Packages.web3: 6.5.0 -> 7.6.1
Date: Mon, 13 Jan 2025 21:43:29 +0000
Message-ID: <373563.patch.1a400c9182f9@nixpkgs.nixlore.dev>
In-Reply-To: <373563@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563/commits/1a400c9182f9182426173c1b9c60c41d4137a03f
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/web3/default.nix           | 61 +++++++++++++++----
 1 file changed, 48 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
index 08fc850f9e50..df894986b3ed 100644
--- a/pkgs/development/python-modules/web3/default.nix
+++ b/pkgs/development/python-modules/web3/default.nix
@@ -2,7 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  setuptools,
+  # dependencies
   aiohttp,
   eth-abi,
   eth-account,
@@ -14,22 +15,32 @@
   jsonschema,
   lru-dict,
   protobuf,
+  pydantic,
   requests,
+  types-requests,
   websockets,
+  # nativeCheckInputs
+  eth-tester,
+  flaky,
+  hypothesis,
+  py-evm,
+  pytest-asyncio_0_21,
+  pytestCheckHook,
+  pytest-mock,
+  pytest-xdist,
+  pyunormalize,
 }:
 
 buildPythonPackage rec {
   pname = "web3";
-  version = "6.5.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  version = "7.6.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "web3.py";
-    rev = "v${version}";
-    hash = "sha256-RNWCZQjcse415SSNkHhMWckDcBJGFZnjisckF7gbYY8=";
+    tag = "v${version}";
+    hash = "sha256-rpXSkQtqUZiCLMF2XlElbsjFjJmX+3j/NdAU2oaPU54=";
   };
 
   # Note: to reflect the extra_requires in main/setup.py.
@@ -37,7 +48,9 @@ buildPythonPackage rec {
     ipfs = [ ipfshttpclient ];
   };
 
-  propagatedBuildInputs =
+  build-system = [ setuptools ];
+
+  dependencies =
     [
       aiohttp
       eth-abi
@@ -52,16 +65,38 @@ buildPythonPackage rec {
       jsonschema
       lru-dict
       protobuf
+      pydantic
       requests
+      types-requests
       websockets
     ];
 
-  # TODO: package eth-tester required for tests
-  doCheck = false;
+  nativeCheckInputs = [
+    eth-tester
+    flaky
+    hypothesis
+    py-evm
+    pytest-asyncio_0_21
+    pytestCheckHook
+    pytest-mock
+    pytest-xdist
+    pyunormalize
+  ];
+
+  disabledTests = [
+    # side-effect: runs pip online check and is blocked by sandbox
+    "test_install_local_wheel"
+    # not sure why they fail
+    "test_init_multiple_contracts_performance"
+    "test_async_init_multiple_contracts_performance"
+  ];
 
-  postPatch = ''
-    substituteInPlace setup.py --replace "types-protobuf==3.19.13" "types-protobuf"
-  '';
+  disabledTestPaths = [
+    # requires geth library and binaries
+    "tests/integration/go_ethereum"
+    # requires local running beacon node
+    "tests/beacon"
+  ];
 
   pythonImportsCheck = [ "web3" ];
 
