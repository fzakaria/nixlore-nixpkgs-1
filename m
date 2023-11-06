From: "Luis-Hebendanz" <consulting@qube.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.deal: Fixing typeguard version mismatch. Added older typeguard3 package.
Date: Mon, 06 Nov 2023 16:12:10 +0000
Message-ID: <265872.patch.b59438a5a3b4@nixpkgs.nixlore.dev>
In-Reply-To: <265872@nixpkgs.nixlore.dev>
References: <265872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265872/commits/b59438a5a3b4d50e117081d41ed6f8833f65934d
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deal/default.nix           |  4 +-
 .../python-modules/typeguard3/default.nix     | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 71 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/typeguard3/default.nix

diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
index 0333bb37ce3b..34fe8ae6ad40 100644
--- a/pkgs/development/python-modules/deal/default.nix
+++ b/pkgs/development/python-modules/deal/default.nix
@@ -12,7 +12,7 @@
 , vaa
 , deal-solver
 , pygments
-, typeguard
+, typeguard3
 , urllib3
 , flake8
 }:
@@ -47,7 +47,7 @@ buildPythonPackage rec {
     astroid
     deal-solver
     pygments
-    typeguard
+    typeguard3
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/typeguard3/default.nix b/pkgs/development/python-modules/typeguard3/default.nix
new file mode 100644
index 000000000000..1f09a64b6e38
--- /dev/null
+++ b/pkgs/development/python-modules/typeguard3/default.nix
@@ -0,0 +1,67 @@
+{ buildPythonPackage
+, fetchPypi
+, pythonOlder
+, lib
+, setuptools
+, setuptools-scm
+, pytestCheckHook
+, typing-extensions
+, sphinxHook
+, sphinx-autodoc-typehints
+, sphinx-rtd-theme
+, glibcLocales
+}:
+
+buildPythonPackage rec {
+  pname = "typeguard";
+  version = "3.0.2";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-/uUpf9so+Onvy4FCte4hngI3VQnNd+qdJwta+CY1jVo=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  nativeBuildInputs = [
+    glibcLocales
+    setuptools
+    setuptools-scm
+    sphinxHook
+    sphinx-autodoc-typehints
+    sphinx-rtd-theme
+  ];
+
+  propagatedBuildInputs = [
+    typing-extensions
+  ];
+
+  env.LC_ALL = "en_US.utf-8";
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # mypy tests aren't passing with latest mypy
+    "tests/mypy"
+  ];
+
+  disabledTests = [
+    # not compatible with python3.10
+    "test_typed_dict"
+  ];
+
+  meta = with lib; {
+    description = "This library provides run-time type checking for functions defined with argument type annotations";
+    homepage = "https://github.com/agronholm/typeguard";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c76f4ea814d6..81f259ca8258 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14320,6 +14320,8 @@ self: super: with self; {
 
   typeguard = callPackage ../development/python-modules/typeguard { };
 
+  typeguard3 = callPackage ../development/python-modules/typeguard3 { };
+
   typepy = callPackage ../development/python-modules/typepy { };
 
   typer = callPackage ../development/python-modules/typer { };
