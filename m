From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] python312Packages.eth-bloom: init at 3.0.1
Date: Wed, 18 Sep 2024 08:02:05 +0000
Message-ID: <342749.patch.1eda237741f3@nixpkgs.nixlore.dev>
In-Reply-To: <342749@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749/commits/1eda237741f3d025d416a31adcd646ad7d87a500
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eth-bloom/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/eth-bloom/default.nix

diff --git a/pkgs/development/python-modules/eth-bloom/default.nix b/pkgs/development/python-modules/eth-bloom/default.nix
new file mode 100644
index 000000000000..1096563d9160
--- /dev/null
+++ b/pkgs/development/python-modules/eth-bloom/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  eth-hash,
+  hypothesis,
+  pytestCheckHook,
+  pytest-xdist,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "eth-bloom";
+  version = "3.0.1";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "ethereum";
+    repo = "eth-bloom";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-PmO4HFHAwoj3LQRVWQGndYSGwQ54c+/OkJqYPYtuVNk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ eth-hash ];
+
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+    pytest-xdist
+  ] ++ eth-hash.optional-dependencies.pycryptodome;
+
+  pythonImportsCheck = [ "eth_bloom" ];
+
+  meta = {
+    changelog = "https://github.com/ethereum/eth-bloom/blob/v${version}/CHANGELOG.rst";
+    description = "Implementation of the Ethereum bloom filter";
+    homepage = "https://github.com/ethereum/eth-bloom";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.FlorianFranzen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 771aef8ac86f..b1d09c6aab4b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4095,6 +4095,8 @@ self: super: with self; {
 
   eth-account = callPackage ../development/python-modules/eth-account { };
 
+  eth-bloom = callPackage ../development/python-modules/eth-bloom { };
+
   eth-hash = callPackage ../development/python-modules/eth-hash { };
 
   eth-keyfile = callPackage ../development/python-modules/eth-keyfile { };
