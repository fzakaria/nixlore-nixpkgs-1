From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] python312Packages.py-evm: init at 0.10.1-beta.2
Date: Wed, 18 Sep 2024 08:02:07 +0000
Message-ID: <342749.patch.852771e1d7f7@nixpkgs.nixlore.dev>
In-Reply-To: <342749@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749/commits/852771e1d7f7fff58b726827d60b2100f82a2c14
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-evm/default.nix         | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-evm/default.nix

diff --git a/pkgs/development/python-modules/py-evm/default.nix b/pkgs/development/python-modules/py-evm/default.nix
new file mode 100644
index 000000000000..36c088f9ba82
--- /dev/null
+++ b/pkgs/development/python-modules/py-evm/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  cached-property,
+  ckzg,
+  eth-bloom,
+  eth-hash,
+  eth-keys,
+  eth-typing,
+  eth-utils,
+  factory-boy,
+  hypothesis,
+  lru-dict,
+  pydantic,
+  pytestCheckHook,
+  pytest-xdist,
+  py-ecc,
+  rlp,
+  trie,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "py-evm";
+  version = "0.10.1-beta.2";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "ethereum";
+    repo = "py-evm";
+    rev = "refs/tags/v${version}";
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
+  # side-effect: runs pip online check and is blocked by sandbox
+  disabledTests = [ "test_install_local_wheel" ];
+
+  # json-fixtures require fixture submodule and execution spec
+  disabledTestPaths = [ "tests/json-fixtures" ];
+
+  pythonImportsCheck = [ "eth" ];
+
+  meta = {
+    description = "A Python implementation of the Ethereum Virtual Machine.";
+    homepage = "https://github.com/ethereum/py-evm";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.FlorianFranzen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 99078101174c..bfbc970f0ae4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9115,6 +9115,8 @@ self: super: with self; {
 
   py-eth-sig-utils = callPackage ../development/python-modules/py-eth-sig-utils { };
 
+  py-evm = callPackage ../development/python-modules/py-evm { };
+
   py-expression-eval = callPackage ../development/python-modules/py-expression-eval { };
 
   py-machineid = callPackage ../development/python-modules/py-machineid { };
