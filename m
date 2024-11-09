From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/34] python3Packages.pytest-kwparametrize: init at 0.0.3
Date: Sat, 09 Nov 2024 20:02:19 +0000
Message-ID: <354836.patch.0a3bf46af331@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/0a3bf46af3314a073727bd2eca9bb02eaa19aa80
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-kwparametrize/default.nix          | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-kwparametrize/default.nix

diff --git a/pkgs/development/python-modules/pytest-kwparametrize/default.nix b/pkgs/development/python-modules/pytest-kwparametrize/default.nix
new file mode 100644
index 000000000000..204c8b3452e3
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-kwparametrize/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytest,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-kwparametrize";
+  version = "0.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "akaihola";
+    repo = "pytest-kwparametrize";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-khTe4Qi5e8yIDBwVl+rsME3IE3ig+cDzM5ZN8hX0SUE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pytest
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pytest_kwparametrize" ];
+
+  meta = {
+    changelog = "https://github.com/akaihola/pytest-kwparametrize/releases/tag/v${version}";
+    description = "Alternate syntax for @pytest.mark.parametrize with test cases as dictionaries and default value fallbacks";
+    homepage = "https://github.com/akaihola/pytest-kwparametrize";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c211de563e0a..e20af97b1d01 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12884,6 +12884,8 @@ self: super: with self; {
 
   pytest-jupyter = callPackage ../development/python-modules/pytest-jupyter { };
 
+  pytest-kwparametrize = callPackage ../development/python-modules/pytest-kwparametrize { };
+
   pytest-lazy-fixture = callPackage ../development/python-modules/pytest-lazy-fixture { };
 
   pytest-lazy-fixtures = callPackage ../development/python-modules/pytest-lazy-fixtures { };
