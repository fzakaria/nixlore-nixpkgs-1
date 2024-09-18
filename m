From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] python312Packages.eth-account: 0.9.0 -> 13.3.0
Date: Wed, 18 Sep 2024 08:02:04 +0000
Message-ID: <342749.patch.4bb19284a54f@nixpkgs.nixlore.dev>
In-Reply-To: <342749@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749/commits/4bb19284a54f10e30b6eda7542c6dba3f262b8d1
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eth-account/default.nix    | 47 ++++++++++++++-----
 1 file changed, 36 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/eth-account/default.nix b/pkgs/development/python-modules/eth-account/default.nix
index 7be6722f233b..a0af4449e779 100644
--- a/pkgs/development/python-modules/eth-account/default.nix
+++ b/pkgs/development/python-modules/eth-account/default.nix
@@ -2,7 +2,9 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
   bitarray,
+  ckzg,
   eth-abi,
   eth-keyfile,
   eth-keys,
@@ -10,25 +12,34 @@
   eth-utils,
   websockets,
   hexbytes,
-  pythonOlder,
+  hypothesis,
+  pydantic,
+  pytestCheckHook,
+  pytest-xdist,
   rlp,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "eth-account";
-  version = "0.9.0";
-  format = "setuptools";
-  disabled = pythonOlder "3.7";
+  version = "0.13.3";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "eth-account";
-    rev = "v${version}";
-    hash = "sha256-Ps/vzJv0W1+wy1mSJaqRNNU6CoCMchReHIocB9kPrGs=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-657l7M7euUGXXKTrQyB/kVA4miyePr310enhkaSBJss=";
   };
 
+  build-system = [ setuptools ];
+
   propagatedBuildInputs = [
     bitarray
+    ckzg
     eth-abi
     eth-keyfile
     eth-keys
@@ -39,15 +50,29 @@ buildPythonPackage rec {
     websockets
   ];
 
-  # require buildinga npm project
-  doCheck = false;
+  nativeCheckInputs = [
+    hypothesis
+    pydantic
+    pytestCheckHook
+    pytest-xdist
+  ];
+
+  disabledTests = [
+    # requires local nodejs install
+    "test_messages_where_all_3_sigs_match"
+    "test_messages_where_eth_account_matches_ethers_but_not_metamask"
+    "test_messages_where_eth_account_matches_metamask_but_not_ethers"
+    # disable flaky fuzzing test
+    "test_compatibility"
+  ];
 
   pythonImportsCheck = [ "eth_account" ];
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/ethereum/eth-account/blob/v${version}/docs/release_notes.rst";
     description = "Account abstraction library for web3.py";
     homepage = "https://github.com/ethereum/eth-account";
-    license = licenses.mit;
-    maintainers = [ ];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.FlorianFranzen ];
   };
 }
