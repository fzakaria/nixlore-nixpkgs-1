From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] python312Packages.trie: init at 3.0.1
Date: Mon, 13 Jan 2025 21:43:22 +0000
Message-ID: <373563.patch.956ce9ad733d@nixpkgs.nixlore.dev>
In-Reply-To: <373563@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563/commits/956ce9ad733d507ada9fc4367ae47e1c1fbc18e8
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trie/default.nix           | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/trie/default.nix

diff --git a/pkgs/development/python-modules/trie/default.nix b/pkgs/development/python-modules/trie/default.nix
new file mode 100644
index 000000000000..261cc26df341
--- /dev/null
+++ b/pkgs/development/python-modules/trie/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  # dependencies
+  eth-hash,
+  eth-utils,
+  hexbytes,
+  rlp,
+  sortedcontainers,
+  # nativeCheckInputs
+  hypothesis,
+  pytestCheckHook,
+  pytest-xdist,
+}:
+
+buildPythonPackage rec {
+  pname = "trie";
+  version = "3.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ethereum";
+    repo = "py-trie";
+    tag = "v${version}";
+    hash = "sha256-kG/5ijckiEOfB5y1c3Yqudqnb1MDbPD25YZZM+H13Lw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    eth-hash
+    eth-utils
+    hexbytes
+    rlp
+    sortedcontainers
+  ];
+
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+    pytest-xdist
+  ] ++ eth-hash.optional-dependencies.pycryptodome;
+
+  disabledTests = [
+    # some core tests require fixture submodule and execution spec
+    "test_fixtures_exist"
+    "test_bin_trie_update_value"
+    "test_branch_updates"
+  ];
+  disabledTestPaths = [ "tests/core/test_iter.py" ];
+
+  pythonImportsCheck = [ "trie" ];
+
+  meta = {
+    description = "Python library which implements the Ethereum Trie structure";
+    homepage = "https://github.com/ethereum/py-trie";
+    changelog = "https://github.com/ethereum/py-trie/blob/v${version}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hellwolf ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aea2fba97117..048e8dba91fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16457,6 +16457,8 @@ self: super: with self; {
 
   trezor = callPackage ../development/python-modules/trezor { };
 
+  trie = callPackage ../development/python-modules/trie { };
+
   trimesh = callPackage ../development/python-modules/trimesh { };
 
   trino-python-client = callPackage ../development/python-modules/trino-python-client { };
