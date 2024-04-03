From: "Chris Pattison" <chpattison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.arxiv-latex-cleaner: init at 1.0.5
Date: Wed, 03 Apr 2024 03:18:38 +0000
Message-ID: <301137.patch.28a9476fbc2a@nixpkgs.nixlore.dev>
In-Reply-To: <301137@nixpkgs.nixlore.dev>
References: <301137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301137/commits/28a9476fbc2a3e9141dad819d3279268c8cb40d7
X-GitHub-Login: ChrisPattison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../arxiv-latex-cleaner/default.nix           | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/arxiv-latex-cleaner/default.nix

diff --git a/pkgs/development/python-modules/arxiv-latex-cleaner/default.nix b/pkgs/development/python-modules/arxiv-latex-cleaner/default.nix
new file mode 100644
index 000000000000..4b4e51080e8c
--- /dev/null
+++ b/pkgs/development/python-modules/arxiv-latex-cleaner/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+, setuptools-scm
+, pythonOlder
+, pythonRelaxDepsHook
+, fetchFromGitHub
+, pytestCheckHook
+, absl-py
+, pillow
+, pyyaml
+, regex
+}:
+
+buildPythonPackage rec {
+  pname = "arxiv-latex-cleaner";
+  version = "1.0.5";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "google-research";
+    repo = "arxiv-latex-cleaner";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Yxp8XtlISVZfEjCEJ/EXsIGMCHDPOwPcjkJxECeXvYk=";
+  };
+
+  nativeBuildInputs = [
+    setuptools-scm
+    pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = [
+    absl-py
+    pillow
+    pyyaml
+    regex
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonRelaxDeps = [ "absl_py" ];
+
+  pythonImportsCheck = [ "arxiv_latex_cleaner" ];
+
+  meta = {
+    description = "This tool allows you to easily clean the LaTeX code of your paper to submit to arXiv.";
+    homepage = "https://github.com/google-research/arxiv-latex-cleaner";
+    downloadPage = "https://github.com/google-research/arxiv-latex-cleaner/releases";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ chrispattison ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9a87744e2d5..03f47db9e403 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1,3 +1,4 @@
+
 # This file contains the Python packages set.
 # Each attribute is a Python library or a helper function.
 # Expressions for Python libraries are supposed to be in `pkgs/development/python-modules/<name>/default.nix`.
@@ -765,6 +766,8 @@ self: super: with self; {
 
   arviz = callPackage ../development/python-modules/arviz { };
 
+  arxiv-latex-cleaner = callPackage ../development/python-modules/arxiv-latex-cleaner { };
+
   arxiv2bib = callPackage ../development/python-modules/arxiv2bib { };
 
   asana = callPackage ../development/python-modules/asana { };
