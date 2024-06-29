From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] jschon: init at 0.11.1
Date: Sat, 29 Jun 2024 09:45:00 +0000
Message-ID: <323333.patch.423ffc00cba5@nixpkgs.nixlore.dev>
In-Reply-To: <323333@nixpkgs.nixlore.dev>
References: <323333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323333/commits/423ffc00cba5b59b210ff0054e73266c1289c21e
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jschon/default.nix         | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/jschon/default.nix

diff --git a/pkgs/development/python-modules/jschon/default.nix b/pkgs/development/python-modules/jschon/default.nix
new file mode 100644
index 000000000000..400dad5fe71d
--- /dev/null
+++ b/pkgs/development/python-modules/jschon/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  rfc3986,
+  setuptools,
+
+  # for tests
+  pytestCheckHook,
+  tox,
+  coverage,
+  hypothesis,
+  pytest-benchmark,
+  pytest-httpserver,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "jschon";
+  pyproject = true;
+  version = "0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "marksparkza";
+    repo = "jschon";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-uOvEIEUEILsoLuV5U9AJCQAlT4iHQhsnSt65gfCiW0k=";
+    fetchSubmodules = true;
+  };
+
+  dependencies = [
+    setuptools
+    rfc3986
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    tox
+    coverage
+    hypothesis
+    pytest-benchmark
+    pytest-httpserver
+    requests
+  ];
+
+  pythonImportsCheck = [ "jschon" ];
+
+  meta = with lib; {
+    description = "Object-oriented JSON Schema implementation for Python";
+    homepage = "https://github.com/marksparkza/jschon";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 17bc295d63f0..825334d5b399 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6204,6 +6204,8 @@ self: super: with self; {
 
   jschema-to-python = callPackage ../development/python-modules/jschema-to-python { };
 
+  jschon = callPackage ../development/python-modules/jschon { };
+
   jsmin = callPackage ../development/python-modules/jsmin { };
 
   json5 = callPackage ../development/python-modules/json5 { };
