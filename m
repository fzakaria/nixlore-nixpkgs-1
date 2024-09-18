From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Wed, 18 Sep 2024 08:02:10 +0000
Message-ID: <342749.patch.8f58e62c1fd1@nixpkgs.nixlore.dev>
In-Reply-To: <342749@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749/commits/8f58e62c1fd168a5fa45d38c23fa66cf9f66a0f9
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/web3/default.nix           | 56 +++++++++++++++----
 1 file changed, 45 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
index 49415d090f5c..d3275123b4e0 100644
--- a/pkgs/development/python-modules/web3/default.nix
+++ b/pkgs/development/python-modules/web3/default.nix
@@ -7,29 +7,42 @@
   eth-abi,
   eth-account,
   eth-hash,
+  eth-tester,
   eth-typing,
   eth-utils,
+  flaky,
   hexbytes,
+  hypothesis,
   ipfshttpclient,
   jsonschema,
   lru-dict,
   protobuf,
+  pydantic,
+  pytestCheckHook,
+  pytest-asyncio_0_21,
+  pytest-mock,
+  pytest-xdist,
+  pyunormalize,
+  py-evm,
   requests,
+  setuptools,
+  types-requests,
   websockets,
 }:
 
 buildPythonPackage rec {
   pname = "web3";
-  version = "6.5.0";
-  format = "setuptools";
+  version = "7.2.0";
 
-  disabled = pythonOlder "3.7";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "web3.py";
-    rev = "v${version}";
-    hash = "sha256-RNWCZQjcse415SSNkHhMWckDcBJGFZnjisckF7gbYY8=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-CMzcVlQKZ/ooWyYriRb/cTBE//Dkkgkn0gu0Y4ZMSrQ=";
   };
 
   # Note: to reflect the extra_requires in main/setup.py.
@@ -37,7 +50,9 @@ buildPythonPackage rec {
     ipfs = [ ipfshttpclient ];
   };
 
-  propagatedBuildInputs =
+  build-system = [ setuptools ];
+
+  dependencies =
     [
       aiohttp
       eth-abi
@@ -52,16 +67,35 @@ buildPythonPackage rec {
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
+    pytestCheckHook
+    eth-tester
+    flaky
+    hypothesis
+    pytest-asyncio_0_21
+    pytest-mock
+    pytest-xdist
+    pyunormalize
+    py-evm
+  ];
+
+  disabledTests = [
+    # side-effect: runs pip online check and is blocked by sandbox
+    "test_install_local_wheel"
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
 
