From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-codspeed: init at 3.0.0
Date: Tue, 26 Nov 2024 22:32:39 +0000
Message-ID: <359443.patch.b247f03fcd48@nixpkgs.nixlore.dev>
In-Reply-To: <359443@nixpkgs.nixlore.dev>
References: <359443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359443/commits/b247f03fcd48bed10a4ec54b3e321bbb9d39f0d5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pytest plugin to create CodSpeed benchmarks

https://github.com/CodSpeedHQ/pytest-codspeed
---
 .../pytest-codspeed/default.nix               | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-codspeed/default.nix

diff --git a/pkgs/development/python-modules/pytest-codspeed/default.nix b/pkgs/development/python-modules/pytest-codspeed/default.nix
new file mode 100644
index 000000000000..f8c88f44065f
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-codspeed/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  cffi,
+  fetchFromGitHub,
+  filelock,
+  hatchling,
+  importlib-metadata,
+  pytest-benchmark,
+  pytest-cov-stub,
+  pytest-xdist,
+  pytest,
+  pytestCheckHook,
+  rich,
+  semver,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-codspeed";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CodSpeedHQ";
+    repo = "pytest-codspeed";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-06U7S0hRb0J4hO48DaKMQk8Uzl2rUi1thQ4lGorfqpU=";
+  };
+
+  build-system = [ hatchling ];
+
+  buildInput = [ pytest ];
+
+  dependencies = [
+    cffi
+    filelock
+    importlib-metadata
+    rich
+    setuptools
+  ];
+
+  optional-dependencies = {
+    compat = [
+      pytest-benchmark
+      pytest-xdist
+    ];
+  };
+
+  nativeCheckInputs = [
+    semver
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pytest_codspeed" ];
+
+  meta = {
+    description = "Pytest plugin to create CodSpeed benchmarks";
+    homepage = "https://github.com/CodSpeedHQ/pytest-codspeed";
+    changelog = "https://github.com/CodSpeedHQ/pytest-codspeed/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62a1df04f4d3..3571dd9e4dcb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12640,6 +12640,8 @@ self: super: with self; {
 
   pytest-click = callPackage ../development/python-modules/pytest-click { };
 
+  pytest-codspeed = callPackage ../development/python-modules/pytest-codspeed { };
+
   pytest-console-scripts = callPackage ../development/python-modules/pytest-console-scripts { };
 
   pytest-cov = callPackage ../development/python-modules/pytest-cov { };
