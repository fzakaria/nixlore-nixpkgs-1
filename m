From: "JulianFP" <julian@partanengroup.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sphinx-jsonschema: init at 1.19.1
Date: Tue, 29 Oct 2024 12:29:25 +0000
Message-ID: <352098.patch.eda3fb95bd5c@nixpkgs.nixlore.dev>
In-Reply-To: <352098@nixpkgs.nixlore.dev>
References: <352098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352098/commits/eda3fb95bd5ca8e380b9fbce410eae2af2deeccf
X-GitHub-Login: JulianFP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-jsonschema/default.nix             | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-jsonschema/default.nix

diff --git a/pkgs/development/python-modules/sphinx-jsonschema/default.nix b/pkgs/development/python-modules/sphinx-jsonschema/default.nix
new file mode 100644
index 000000000000..33ea03bfe9fe
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-jsonschema/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  docutils,
+  requests,
+  jsonpointer,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-jsonschema";
+  version = "1.19.1";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "sphinx-jsonschema";
+    sha256 = "sha256-sjhf4ces8udZFSrv7QyxfJIGRbKnXJk0AAycUo59U8E=";
+  };
+
+  propagatedBuildInputs = [
+    docutils
+    requests
+    jsonpointer
+    pyyaml
+  ];
+
+  meta = {
+    description = "A Sphinx extension to display a JSON Schema";
+    homepage = "https://github.com/lnoor/sphinx-jsonschema";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      JulianFP
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e386f2980ce1..f7401d637825 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14801,6 +14801,8 @@ self: super: with self; {
 
   sphinx-intl = callPackage ../development/python-modules/sphinx-intl { };
 
+  sphinx-jsonschema = callPackage ../development/python-modules/sphinx-jsonschema { };
+
   sphinx-jupyterbook-latex = callPackage ../development/python-modules/sphinx-jupyterbook-latex { };
 
   sphinx-multitoc-numbering = callPackage ../development/python-modules/sphinx-multitoc-numbering { };
