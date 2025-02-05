From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.sphinx-versions: init at 1.1.3
Date: Wed, 05 Feb 2025 14:32:08 +0000
Message-ID: <379628.patch.a4b4baba7f6f@nixpkgs.nixlore.dev>
In-Reply-To: <379628@nixpkgs.nixlore.dev>
References: <379628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379628/commits/a4b4baba7f6fafd779c1f0cd6f965a8918ac9bcf
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 .../sphinx-versions/default.nix               | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-versions/default.nix

diff --git a/pkgs/development/python-modules/sphinx-versions/default.nix b/pkgs/development/python-modules/sphinx-versions/default.nix
new file mode 100644
index 000000000000..0a92136a0b80
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-versions/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  click,
+  colorclass,
+  sphinx,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-versions";
+  version = "1.1.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-9ROFEjET+d2Dfg4DHx0IqUN34oGwY4AGbi7teK4YmR8=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    click
+    colorclass
+    sphinx
+  ];
+
+  pythonImportsCheck = [
+    "sphinxcontrib.versioning"
+  ];
+
+  meta = {
+    description = "Sphinx extension that allows building versioned docs for self-hosting";
+    homepage = "https://pypi.org/project/sphinx-versions/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ booxter ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e352fb056d41..bd8d8db6fbad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15409,6 +15409,8 @@ self: super: with self; {
 
   sphinx-togglebutton = callPackage ../development/python-modules/sphinx-togglebutton { };
 
+  sphinx-versions = callPackage ../development/python-modules/sphinx-versions { };
+
   sphinxawesome-theme = callPackage ../development/python-modules/sphinxawesome-theme { };
 
   sphinxcontrib-actdiag = callPackage ../development/python-modules/sphinxcontrib-actdiag { };
