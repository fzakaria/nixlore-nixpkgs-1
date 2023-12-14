From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pylatex: init at 1.4.2
Date: Thu, 14 Dec 2023 14:20:28 +0000
Message-ID: <274232.patch.342ffbe393c1@nixpkgs.nixlore.dev>
In-Reply-To: <274232@nixpkgs.nixlore.dev>
References: <274232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274232/commits/342ffbe393c1590dcef2aca3df6b18f783cc70f3
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylatex/default.nix        | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylatex/default.nix

diff --git a/pkgs/development/python-modules/pylatex/default.nix b/pkgs/development/python-modules/pylatex/default.nix
new file mode 100644
index 000000000000..4521245c4de3
--- /dev/null
+++ b/pkgs/development/python-modules/pylatex/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, ordered-set
+, quantities
+, matplotlib
+, texlive
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "PyLaTeX";
+  version = "1.4.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "bb7b21bec57ecdba3f6f44c856ebebdf6549fd6e80661bd44fd5094236729242";
+  };
+
+  propagatedBuildInputs = [
+    ordered-set
+    quantities
+  ];
+
+  checkInputs = [
+    matplotlib
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    texlive.combined.scheme-full
+  ];
+
+  # One test doesn't work because a file is missing from the PyPI tarball. See:
+  # https://github.com/JelteF/PyLaTeX/pull/379
+  disabledTestPaths = [
+    "tests/test_pictures.py"
+  ];
+
+  meta = with lib; {
+    description = "Python library for creating and compiling LaTeX files or snippets";
+    homepage = "https://github.com/JelteF/PyLaTeX";
+    downloadPage = "https://pypi.org/project/PyLaTeX/#files";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jluttine ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebf97327f53f..d14f4cf184a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10457,6 +10457,8 @@ self: super: with self; {
 
   pylast = callPackage ../development/python-modules/pylast { };
 
+  pylatex = callPackage ../development/python-modules/pylatex { };
+
   pylatexenc = callPackage ../development/python-modules/pylatexenc { };
 
   pylaunches = callPackage ../development/python-modules/pylaunches { };
