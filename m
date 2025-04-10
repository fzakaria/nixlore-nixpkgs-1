From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.mkdocs-drawio-file: init at 1.5.2
Date: Thu, 10 Apr 2025 14:04:08 +0000
Message-ID: <397684.patch.0f8763657980@nixpkgs.nixlore.dev>
In-Reply-To: <397684@nixpkgs.nixlore.dev>
References: <397684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397684/commits/0f8763657980721d000f72631d3d91159d9da489
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-drawio-file/default.nix            | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-drawio-file/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-drawio-file/default.nix b/pkgs/development/python-modules/mkdocs-drawio-file/default.nix
new file mode 100644
index 000000000000..5746e7601df3
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-drawio-file/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  beautifulsoup4,
+  jinja2,
+  lxml,
+  mkdocs,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-drawio-file";
+  version = "1.5.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "mkdocs_drawio_file";
+    inherit version;
+    hash = "sha256-5OPaG98m7ycxtEUyAYWunomHwq+r10VBnzza3kYtHhE=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  pythonRelaxDeps = [
+    "lxml"
+  ];
+
+  dependencies = [
+    beautifulsoup4
+    jinja2
+    lxml
+    mkdocs
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "mkdocs_drawio_file"
+  ];
+
+  # No tests available
+  doCheck = false;
+
+  meta = {
+    description = "Embedding files of Diagrams.net (Draw.io) into MkDocs";
+    homepage = "https://github.com/onixpro/mkdocs-drawio-file/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd9b64f66fbd..2b2af8277fcf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8789,6 +8789,8 @@ self: super: with self; {
 
   mkdocs-drawio-exporter = callPackage ../development/python-modules/mkdocs-drawio-exporter { };
 
+  mkdocs-drawio-file = callPackage ../development/python-modules/mkdocs-drawio-file { };
+
   mkdocs-exclude = callPackage ../development/python-modules/mkdocs-exclude { };
 
   mkdocs-get-deps = callPackage ../development/python-modules/mkdocs-get-deps { };
