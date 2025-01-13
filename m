From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] python312Packages.eth-tester: init at 0.12.0-beta.2
Date: Mon, 13 Jan 2025 21:43:24 +0000
Message-ID: <373563.patch.933ec3144359@nixpkgs.nixlore.dev>
In-Reply-To: <373563@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563/commits/933ec31443591e97c492232100478a8507deee3b
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eth-tester/default.nix     | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/eth-tester/default.nix

diff --git a/pkgs/development/python-modules/eth-tester/default.nix b/pkgs/development/python-modules/eth-tester/default.nix
new file mode 100644
index 000000000000..7d2210c5450b
--- /dev/null
+++ b/pkgs/development/python-modules/eth-tester/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  # dependencies
+  eth-abi,
+  eth-account,
+  eth-keys,
+  eth-utils,
+  pydantic,
+  rlp,
+  semantic-version,
+  # nativeCheckInputs
+  py-evm,
+  pytestCheckHook,
+  pytest-xdist,
+}:
+
+buildPythonPackage rec {
+  pname = "eth-tester";
+  version = "0.12.0-beta.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ethereum";
+    repo = "eth-tester";
+    tag = "v${version}";
+    hash = "sha256-ox7adsqD0MPZFcxBhino8cgwYYEWrBnD+ugPQOuOO2U=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    eth-abi
+    eth-account
+    eth-keys
+    eth-utils
+    pydantic
+    rlp
+    semantic-version
+  ];
+
+  nativeCheckInputs = [
+    py-evm
+    pytestCheckHook
+    pytest-xdist
+  ];
+
+  pythonImportsCheck = [ "eth_tester" ];
+
+  meta = {
+    description = "Tool suite for testing ethereum applications";
+    homepage = "https://github.com/ethereum/eth-tester";
+    changelog = "https://github.com/ethereum/eth-tester/blob/v${version}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hellwolf ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abfaf70da0ab..57e70a20c110 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4268,6 +4268,8 @@ self: super: with self; {
 
   eth-rlp = callPackage ../development/python-modules/eth-rlp { };
 
+  eth-tester = callPackage ../development/python-modules/eth-tester { };
+
   eth-typing = callPackage ../development/python-modules/eth-typing { };
 
   eth-utils = callPackage ../development/python-modules/eth-utils { };
