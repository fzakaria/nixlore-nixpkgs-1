From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.web3: 7.6.1 -> 7.8.0
Date: Fri, 14 Feb 2025 14:30:03 +0000
Message-ID: <382069.patch.05d5ff4d55a0@nixpkgs.nixlore.dev>
In-Reply-To: <382069@nixpkgs.nixlore.dev>
References: <382069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382069/commits/05d5ff4d55a0307007f18ae50ea6eb5afe6b0e29
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ethereum/web3.py/compare/refs/tags/v7.6.1...v7.8.0
---
 .../python-modules/web3/default.nix           | 49 +++++++++++++------
 1 file changed, 34 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
index df894986b3ed..282de6e5824a 100644
--- a/pkgs/development/python-modules/web3/default.nix
+++ b/pkgs/development/python-modules/web3/default.nix
@@ -2,7 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
+
   # dependencies
   aiohttp,
   eth-abi,
@@ -11,7 +14,6 @@
   eth-typing,
   eth-utils,
   hexbytes,
-  ipfshttpclient,
   jsonschema,
   lru-dict,
   protobuf,
@@ -19,37 +21,40 @@
   requests,
   types-requests,
   websockets,
-  # nativeCheckInputs
+
+  # optional-dependencies
+  ipfshttpclient,
+
+  # tests
   eth-tester,
   flaky,
   hypothesis,
   py-evm,
   pytest-asyncio_0_21,
-  pytestCheckHook,
   pytest-mock,
   pytest-xdist,
+  pytestCheckHook,
   pyunormalize,
 }:
 
 buildPythonPackage rec {
   pname = "web3";
-  version = "7.6.1";
+  version = "7.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "web3.py";
     tag = "v${version}";
-    hash = "sha256-rpXSkQtqUZiCLMF2XlElbsjFjJmX+3j/NdAU2oaPU54=";
-  };
-
-  # Note: to reflect the extra_requires in main/setup.py.
-  optional-dependencies = {
-    ipfs = [ ipfshttpclient ];
+    hash = "sha256-Rk12QZK47oF0ri1+kCquW4vaqPPPO5UPYOhq4StR1+U=";
   };
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "websockets"
+  ];
+
   dependencies =
     [
       aiohttp
@@ -71,39 +76,53 @@ buildPythonPackage rec {
       websockets
     ];
 
+  # Note: to reflect the extra_requires in main/setup.py.
+  optional-dependencies = {
+    ipfs = [ ipfshttpclient ];
+  };
+
   nativeCheckInputs = [
     eth-tester
     flaky
     hypothesis
     py-evm
     pytest-asyncio_0_21
-    pytestCheckHook
     pytest-mock
     pytest-xdist
+    pytestCheckHook
     pyunormalize
   ];
 
   disabledTests = [
     # side-effect: runs pip online check and is blocked by sandbox
     "test_install_local_wheel"
+
     # not sure why they fail
-    "test_init_multiple_contracts_performance"
     "test_async_init_multiple_contracts_performance"
+    "test_init_multiple_contracts_performance"
+
+    # AssertionError: assert '/build/geth.ipc' == '/tmp/geth.ipc
+    "test_get_dev_ipc_path"
+
+    # Require network access
+    "test_websocket_provider_timeout"
   ];
 
   disabledTestPaths = [
     # requires geth library and binaries
     "tests/integration/go_ethereum"
+
     # requires local running beacon node
     "tests/beacon"
   ];
 
   pythonImportsCheck = [ "web3" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python interface for interacting with the Ethereum blockchain and ecosystem";
     homepage = "https://web3py.readthedocs.io/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hellwolf ];
+    changelog = "https://web3py.readthedocs.io/en/stable/release_notes.html";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hellwolf ];
   };
 }
