From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] python312Packages.py-evm: init at 0.10.1-beta.2
Date: Mon, 13 Jan 2025 21:43:23 +0000
Message-ID: <373563.patch.6c7026adcaa0@nixpkgs.nixlore.dev>
In-Reply-To: <373563@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563/commits/6c7026adcaa00f24726d61df40317e7309ffe1ec
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-evm/default.nix         | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-evm/default.nix

diff --git a/pkgs/development/python-modules/py-evm/default.nix b/pkgs/development/python-modules/py-evm/default.nix
new file mode 100644
index 000000000000..73ae873bcfca
--- /dev/null
+++ b/pkgs/development/python-modules/py-evm/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  # dependencies
+  cached-property,
+  ckzg,
+  eth-bloom,
+  eth-keys,
+  eth-typing,
+  eth-utils,
+  lru-dict,
+  pydantic,
+  py-ecc,
+  rlp,
+  trie,
+  # nativeCheckInputs
+  factory-boy,
+  hypothesis,
+  pytestCheckHook,
+  pytest-xdist,
+  eth-hash,
+}:
+
+buildPythonPackage rec {
+  pname = "py-evm";
+  version = "0.10.1-beta.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ethereum";
+    repo = "py-evm";
+    tag = "v${version}";
+    hash = "sha256-2BWMen/6ZcL1/SgGP0XcrTC63+LEjZO7Ogb3anhavsE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cached-property
+    ckzg
+    eth-bloom
+    eth-keys
+    eth-typing
+    eth-utils
+    lru-dict
+    py-ecc
+    rlp
+    trie
+  ];
+
+  nativeCheckInputs = [
+    factory-boy
+    hypothesis
+    pytestCheckHook
+    pytest-xdist
+  ] ++ eth-hash.optional-dependencies.pycryptodome;
+
+  disabledTests = [
+    # side-effect: runs pip online check and is blocked by sandbox
+    "test_install_local_wheel"
+  ];
+
+  disabledTestPaths = [
+    # json-fixtures require fixture submodule and execution spec
+    "tests/json-fixtures"
+  ];
+
+  pythonImportsCheck = [ "eth" ];
+
+  meta = {
+    description = "A Python implementation of the Ethereum Virtual Machine.";
+    homepage = "https://github.com/ethereum/py-evm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hellwolf ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 048e8dba91fc..abfaf70da0ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9476,6 +9476,8 @@ self: super: with self; {
 
   py-eth-sig-utils = callPackage ../development/python-modules/py-eth-sig-utils { };
 
+  py-evm = callPackage ../development/python-modules/py-evm { };
+
   py-expression-eval = callPackage ../development/python-modules/py-expression-eval { };
 
   py-improv-ble-client = callPackage ../development/python-modules/py-improv-ble-client { };
