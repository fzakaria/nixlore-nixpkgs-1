From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python312Packages.pytest-variables: init at 3.1.0
Date: Sat, 07 Dec 2024 23:48:11 +0000
Message-ID: <362977.patch.aad07c463b67@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977/commits/aad07c463b67f372da65eb34429075b6d73501ce
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plugin for providing variables to pytest tests/fixtures

https://github.com/pytest-dev/pytest-variables
---
 .../pytest-variables/default.nix              | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-variables/default.nix

diff --git a/pkgs/development/python-modules/pytest-variables/default.nix b/pkgs/development/python-modules/pytest-variables/default.nix
new file mode 100644
index 000000000000..39cc09643e15
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-variables/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  pytest,
+  hjson,
+  toml,
+  pytestCheckHook,
+  pyyaml,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-variables";
+  version = "3.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "pytest-dev";
+    repo = "pytest-variables";
+    rev = "refs/tags/${version}";
+    hash = "sha256-adKoE3td12JtF2f6/1/+TlSIy4i6gRDmeeWalsE6B/w=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  buildInput = [ pytest ];
+
+  optional-dependencies = {
+    hjson = [ hjson ];
+    toml = [ toml ];
+    yaml = [ pyyaml ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "pytest_variables" ];
+
+  meta = {
+    description = "Plugin for providing variables to pytest tests/fixtures";
+    homepage = "https://github.com/pytest-dev/pytest-variables";
+    changelog = "https://github.com/pytest-dev/pytest-variables/blob/${src.rev}/CHANGES.rst";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85525c2c1501..e7e76e85c172 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12919,6 +12919,8 @@ self: super: with self; {
 
   pytest-unordered = callPackage ../development/python-modules/pytest-unordered { };
 
+  pytest-variables = callPackage ../development/python-modules/pytest-variables { };
+
   pytest-vcr = callPackage ../development/python-modules/pytest-vcr { };
 
   pytest-virtualenv = callPackage ../development/python-modules/pytest-virtualenv { };
