From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] python312Packages.eth-account: 0.9.0 -> 0.13.4
Date: Mon, 13 Jan 2025 21:43:20 +0000
Message-ID: <373563.patch.63b42ea0e745@nixpkgs.nixlore.dev>
In-Reply-To: <373563@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563/commits/63b42ea0e745ec1066260cc7fecb54350da6158a
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eth-account/default.nix    | 49 ++++++++++++++-----
 1 file changed, 36 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/eth-account/default.nix b/pkgs/development/python-modules/eth-account/default.nix
index 7be6722f233b..918100ec7f57 100644
--- a/pkgs/development/python-modules/eth-account/default.nix
+++ b/pkgs/development/python-modules/eth-account/default.nix
@@ -2,33 +2,42 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
+  # dependencies
   bitarray,
+  ckzg,
   eth-abi,
   eth-keyfile,
   eth-keys,
   eth-rlp,
   eth-utils,
-  websockets,
   hexbytes,
-  pythonOlder,
   rlp,
+  websockets,
+  # nativeCheckInputs
+  hypothesis,
+  pydantic,
+  pytestCheckHook,
+  pytest-xdist,
 }:
 
 buildPythonPackage rec {
   pname = "eth-account";
-  version = "0.9.0";
-  format = "setuptools";
-  disabled = pythonOlder "3.7";
+  version = "0.13.4";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "eth-account";
-    rev = "v${version}";
-    hash = "sha256-Ps/vzJv0W1+wy1mSJaqRNNU6CoCMchReHIocB9kPrGs=";
+    tag = "v${version}";
+    hash = "sha256-Y55WCgWJd2AaDNKbyBe9oi1soT19RdUjQWy5884Pcq8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     bitarray
+    ckzg
     eth-abi
     eth-keyfile
     eth-keys
@@ -39,15 +48,29 @@ buildPythonPackage rec {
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
     description = "Account abstraction library for web3.py";
     homepage = "https://github.com/ethereum/eth-account";
-    license = licenses.mit;
-    maintainers = [ ];
+    changelog = "https://github.com/ethereum/eth-account/blob/v${version}/docs/release_notes.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hellwolf ];
   };
 }
