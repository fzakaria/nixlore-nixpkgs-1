From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.pytest-variables: init at 3.1.0
Date: Tue, 29 Oct 2024 20:52:55 +0000
Message-ID: <352189.patch.9b2793b6ef23@nixpkgs.nixlore.dev>
In-Reply-To: <352189@nixpkgs.nixlore.dev>
References: <352189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352189/commits/9b2793b6ef23e0583af0ef10e16077067fd5c548
X-GitHub-Login: fabaff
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
index 1593aecb821f..25207c9c143e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12657,6 +12657,8 @@ self: super: with self; {
 
   pytest-unordered = callPackage ../development/python-modules/pytest-unordered { };
 
+  pytest-variables = callPackage ../development/python-modules/pytest-variables { };
+
   pytest-vcr = callPackage ../development/python-modules/pytest-vcr { };
 
   pytest-virtualenv = callPackage ../development/python-modules/pytest-virtualenv { };
