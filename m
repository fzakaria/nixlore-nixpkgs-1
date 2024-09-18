From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] python312Packages.trie: init at 3.0.1
Date: Wed, 18 Sep 2024 08:02:06 +0000
Message-ID: <342749.patch.76e9ed6522c5@nixpkgs.nixlore.dev>
In-Reply-To: <342749@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749/commits/76e9ed6522c5ab32db25864c06eab2b2e7f82758
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trie/default.nix           | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/trie/default.nix

diff --git a/pkgs/development/python-modules/trie/default.nix b/pkgs/development/python-modules/trie/default.nix
new file mode 100644
index 000000000000..5b7cc3ddf945
--- /dev/null
+++ b/pkgs/development/python-modules/trie/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  eth-hash,
+  eth-utils,
+  hexbytes,
+  hypothesis,
+  pytestCheckHook,
+  pytest-xdist,
+  rlp,
+  setuptools,
+  sortedcontainers,
+}:
+
+buildPythonPackage rec {
+  pname = "trie";
+  version = "3.0.1";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "ethereum";
+    repo = "py-trie";
+    rev = "refs/tags/v${version}";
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
+  # some core tests require fixture submodule and execution spec
+  disabledTests = [ "test_fixtures_exist" ];
+  disabledTestPaths = [ "tests/core/test_iter.py" ];
+
+  pythonImportsCheck = [ "trie" ];
+
+  meta = with lib; {
+    description = "Python library which implements the Ethereum Trie structure";
+    homepage = "https://github.com/ethereum/py-trie";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b1d09c6aab4b..99078101174c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15831,6 +15831,8 @@ self: super: with self; {
 
   trezor = callPackage ../development/python-modules/trezor { };
 
+  trie = callPackage ../development/python-modules/trie { };
+
   trimesh = callPackage ../development/python-modules/trimesh { };
 
   trino-python-client = callPackage ../development/python-modules/trino-python-client { };
