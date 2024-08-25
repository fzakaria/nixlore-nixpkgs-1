From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyton312Packages.sphinx-autodoc2: init at 0.5.0
Date: Sun, 25 Aug 2024 16:19:11 +0000
Message-ID: <337284.patch.a44e0fe3dc9f@nixpkgs.nixlore.dev>
In-Reply-To: <337284@nixpkgs.nixlore.dev>
References: <337284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337284/commits/a44e0fe3dc9f51fbd384bb367b72754d1a4a8234
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-autodoc2/default.nix               | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-autodoc2/default.nix

diff --git a/pkgs/development/python-modules/sphinx-autodoc2/default.nix b/pkgs/development/python-modules/sphinx-autodoc2/default.nix
new file mode 100644
index 000000000000..9442a660bc38
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-autodoc2/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  flit-core,
+
+  astroid,
+  typing-extensions,
+  typer,
+
+  pytestCheckHook,
+  pytest-regressions,
+  sphinx,
+  defusedxml,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-autodoc2";
+  version = "0.5.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "sphinx-extensions2";
+    repo = "sphinx-autodoc2";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Wu079THK1mHVilD2Fx9dIzuIOOYOXpo/EMxVczNutCI=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [
+    astroid
+    typing-extensions
+
+    # cli deps
+    typer
+  ] ++ typer.optional-dependencies.standard;
+
+  preCheck = ''
+    # make sphinx_path an alias of pathlib.Path, since sphinx_path was removed in Sphinx v7.2.0
+    substituteInPlace tests/test_render.py --replace-fail \
+        'from sphinx.testing.util import path as sphinx_path' \
+        'sphinx_path = Path'
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-regressions
+    sphinx
+    defusedxml
+  ];
+
+  disabledTests = [
+    # some generated files differ in newer versions of Sphinx
+    "test_sphinx_build_directives"
+  ];
+
+  pythonImportsCheck = [ "autodoc2" ];
+
+  meta = {
+    changelog = "https://github.com/sphinx-extensions2/sphinx-autodoc2/releases/tag/v${version}";
+    homepage = "https://github.com/sphinx-extensions2/sphinx-autodoc2";
+    description = "Sphinx extension that automatically generates API documentation for your Python packages";
+    license = lib.licenses.mit;
+    mainProgram = "autodoc2";
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1f291567bd9a..3492016354ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14950,6 +14950,8 @@ self: super: with self; {
 
   sphinx-autodoc-typehints = callPackage ../development/python-modules/sphinx-autodoc-typehints { };
 
+  sphinx-autodoc2 = callPackage ../development/python-modules/sphinx-autodoc2 { };
+
   sphinx-basic-ng = callPackage ../development/python-modules/sphinx-basic-ng { };
 
   sphinx-copybutton = callPackage ../development/python-modules/sphinx-copybutton { };
