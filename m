From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.whey: follow contributing guidelines
Date: Thu, 23 Jan 2025 00:01:13 +0000
Message-ID: <375956.patch.53553b3cd71b@nixpkgs.nixlore.dev>
In-Reply-To: <375956@nixpkgs.nixlore.dev>
References: <375956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375956/commits/53553b3cd71bbcbe224b6451cf03fd98e993ced2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/whey/default.nix           | 46 +++++++++++++++----
 1 file changed, 36 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/whey/default.nix b/pkgs/development/python-modules/whey/default.nix
index 7c1aaec13e6c..61ef34e74ad6 100644
--- a/pkgs/development/python-modules/whey/default.nix
+++ b/pkgs/development/python-modules/whey/default.nix
@@ -1,30 +1,41 @@
 {
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   lib,
   setuptools,
   attrs,
   click,
   consolekit,
   dist-meta,
+  docutils,
   dom-toml,
   domdf-python-tools,
+  editables,
   handy-archives,
   natsort,
   packaging,
   pyproject-parser,
+  pytestCheckHook,
   shippinglabel,
 }:
+
 buildPythonPackage rec {
   pname = "whey";
   version = "0.1.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-l72fjczuuDXg/cDiqJ7roNVm4X+au+1u4AA8Szs1bNo=";
+  src = fetchFromGitHub {
+    owner = "repo-helper";
+    repo = "whey";
+    tag = "v${version}";
+    hash = "sha256-s2jZmuFj0gTWVTcXWcBhcu5RBuaf/qMS/xzIpIoG1ZE=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'setuptools!=61.*,<=67.1.0,>=40.6.0' setuptools
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -41,14 +52,29 @@ buildPythonPackage rec {
     shippinglabel
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"setuptools!=61.*,<=67.1.0,>=40.6.0"' '"setuptools"'
-  '';
+  pythonImportsCheck = [ "whey" ];
+
+  optional-dependencies = {
+    all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") optional-dependencies));
+    editable = [
+      editables
+    ];
+    readme = [
+      docutils
+      pyproject-parser
+    ] ++ pyproject-parser.optional-dependencies.readme;
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # missing dependency pyproject-examples
+  doCheck = false;
 
   meta = {
-    description = "A simple Python wheel builder for simple projects.";
-    homepage = "https://pypi.org/project/whey";
+    description = "Simple Python wheel builder for simple projects";
+    homepage = "https://github.com/repo-helper/whey";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tyberius-prime ];
   };
