From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] python312Packages.eth-tester: init at 0.12.0-beta.1
Date: Wed, 18 Sep 2024 08:02:08 +0000
Message-ID: <342749.patch.9c7260a90d0e@nixpkgs.nixlore.dev>
In-Reply-To: <342749@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749/commits/9c7260a90d0e33bf2ce7628d1e0ed6cae08c3c6b
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eth-tester/default.nix     | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/eth-tester/default.nix

diff --git a/pkgs/development/python-modules/eth-tester/default.nix b/pkgs/development/python-modules/eth-tester/default.nix
new file mode 100644
index 000000000000..a2c51218b9a4
--- /dev/null
+++ b/pkgs/development/python-modules/eth-tester/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch2,
+  pythonOlder,
+  eth-abi,
+  eth-account,
+  eth-keys,
+  eth-utils,
+  pydantic,
+  pytestCheckHook,
+  pytest-xdist,
+  py-evm,
+  rlp,
+  semantic-version,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "eth-tester";
+  version = "0.12.0-beta.1";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "ethereum";
+    repo = "eth-tester";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-+ioPVADdslAUgmsaiA8hXYWxl0oAcpOPzl/fnwq1f8M=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      # Under review: https://github.com/ethereum/eth-tester/pull/298
+      name = "fix-estimate_gas.patch";
+      url = "https://github.com/ethereum/eth-tester/commit/c05cd11d33206ba752d4a44fae57311a6933c27f.patch";
+      hash = "sha256-GbZurgrlKV8fvHKqwL6zjfYyTZ2OWMu6YXMMMboIdN0=";
+    })
+  ];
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
+    pytestCheckHook
+    pytest-xdist
+    py-evm
+  ];
+
+  pythonImportsCheck = [ "eth_tester" ];
+
+  meta = {
+    changelog = "https://github.com/ethereum/eth-tester/blob/v${version}/CHANGELOG.rst";
+    description = "Tool suite for testing ethereum applications";
+    homepage = "https://github.com/ethereum/eth-tester";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.FlorianFranzen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bfbc970f0ae4..9e2c0f6ef420 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4105,6 +4105,8 @@ self: super: with self; {
 
   eth-rlp = callPackage ../development/python-modules/eth-rlp { };
 
+  eth-tester = callPackage ../development/python-modules/eth-tester { };
+
   eth-typing = callPackage ../development/python-modules/eth-typing { };
 
   eth-utils = callPackage ../development/python-modules/eth-utils { };
