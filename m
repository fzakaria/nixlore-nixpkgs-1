From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.docrepr: init at 0.2.0
Date: Fri, 14 Mar 2025 00:57:59 +0000
Message-ID: <389702.patch.71478ab2895e@nixpkgs.nixlore.dev>
In-Reply-To: <389702@nixpkgs.nixlore.dev>
References: <389702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389702/commits/71478ab2895e0270d89307f7e2d2bae4c2dc4e52
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docrepr/default.nix        | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/docrepr/default.nix

diff --git a/pkgs/development/python-modules/docrepr/default.nix b/pkgs/development/python-modules/docrepr/default.nix
new file mode 100644
index 000000000000..e83741f91319
--- /dev/null
+++ b/pkgs/development/python-modules/docrepr/default.nix
@@ -0,0 +1,64 @@
+{
+  buildPythonPackage,
+  # fetchFromGitHub,
+  fetchPypi,
+  fetchpatch,
+  lib,
+
+  # Build dependencies
+  setuptools,
+
+  # Runtime dependencies
+  docutils,
+  jinja2,
+  sphinx,
+
+  # Test dependencies
+  ipython,
+  matplotlib,
+  numpy,
+  pillow,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "docrepr";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-OtYuzaoLerkNzZwpq8mMrn1h0JM58YOW1MpbirQci5A=";
+  };
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/spyder-ide/docrepr/compare/3fcb6430d9f5da8f547a30d08a36244ab31bc65c..a1afbd6c260530a07e92fdc19e72792c9d1dc38c.patch";
+      hash = "sha256-jwh48txPUxyx3AmaCyd7H3DP578ETYPt6zBpxtWcosg=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+  dependencies = [
+    docutils
+    jinja2
+    sphinx
+  ];
+
+  nativeCheckInputs = [
+    ipython
+    matplotlib
+    numpy
+    pillow
+    pytest-asyncio
+    pytestCheckHook
+  ];
+  pythonImportsCheck = [ "docrepr.sphinxify" ];
+
+  meta = {
+    changelog = "https://github.com/spyder-ide/docrepr/releases/tag/${version}";
+    homepage = "https://github.com/spyder-ide/docrepr";
+    description = "Renders Python docstrings to rich HTML";
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f9223a6204e..3128132a1e17 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3886,6 +3886,8 @@ self: super: with self; {
 
   docrep = callPackage ../development/python-modules/docrep { };
 
+  docrepr = callPackage ../development/python-modules/docrepr { };
+
   docutils = callPackage ../development/python-modules/docutils { };
 
   docx2python = callPackage ../development/python-modules/docx2python { };
