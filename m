From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.sphinxcontrib-images: init at 0.9.4
Date: Wed, 05 Feb 2025 14:32:07 +0000
Message-ID: <379628.patch.c3baf3170158@nixpkgs.nixlore.dev>
In-Reply-To: <379628@nixpkgs.nixlore.dev>
References: <379628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379628/commits/c3baf31701580e0fc875940affc639aa1182599e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 .../sphinxcontrib-images/default.nix          | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinxcontrib-images/default.nix

diff --git a/pkgs/development/python-modules/sphinxcontrib-images/default.nix b/pkgs/development/python-modules/sphinxcontrib-images/default.nix
new file mode 100644
index 000000000000..d4c230949184
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxcontrib-images/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  requests,
+  sphinx,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinxcontrib-images";
+  version = "0.9.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-9sI30EMHk+ZdkdvdsTsfsmos+DgECp3utSESlp+8Sks=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    requests
+    sphinx
+  ];
+
+  pythonImportsCheck = [
+    "sphinxcontrib.images"
+  ];
+
+  meta = {
+    description = "Sphinx extension for thumbnails";
+    homepage = "https://pypi.org/project/sphinxcontrib-images/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ booxter ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 77f785dbc475..e352fb056d41 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15375,6 +15375,8 @@ self: super: with self; {
 
   sphinx-comments = callPackage ../development/python-modules/sphinx-comments { };
 
+  sphinxcontrib-images = callPackage ../development/python-modules/sphinxcontrib-images { };
+
   sphinx-design = callPackage ../development/python-modules/sphinx-design { };
 
   sphinx-external-toc = callPackage ../development/python-modules/sphinx-external-toc { };
