From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.translate-toolkit: 3.15.1 -> 3.15.2
Date: Fri, 25 Apr 2025 15:05:58 +0000
Message-ID: <401781.patch.b1d4b4b53e32@nixpkgs.nixlore.dev>
In-Reply-To: <401781@nixpkgs.nixlore.dev>
References: <401781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401781/commits/b1d4b4b53e325b883b5148667319d165407eb59e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://docs.translatehouse.org/projects/translate-toolkit/en/latest/releases/3.15.2.html
---
 .../translate-toolkit/default.nix             | 63 +++++++++++--------
 1 file changed, 37 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/translate-toolkit/default.nix b/pkgs/development/python-modules/translate-toolkit/default.nix
index 91d65d77ee00..3bbc202e25c5 100644
--- a/pkgs/development/python-modules/translate-toolkit/default.nix
+++ b/pkgs/development/python-modules/translate-toolkit/default.nix
@@ -1,73 +1,84 @@
 {
   lib,
-  fetchPypi,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
   setuptools-scm,
-  lxml,
+
+  # dependencies
   cwcwidth,
-  pytestCheckHook,
+  lxml,
+
+  # tests
+  aeidon,
+  charset-normalizer,
+  cheroot,
+  fluent-syntax,
+  gettext,
   iniparse,
-  vobject,
   mistletoe,
   phply,
   pyparsing,
+  pytestCheckHook,
   ruamel-yaml,
-  cheroot,
-  fluent-syntax,
-  aeidon,
-  charset-normalizer,
   syrupy,
-  gettext,
+  vobject,
 }:
 
 buildPythonPackage rec {
   pname = "translate-toolkit";
-  version = "3.15.1";
+  version = "3.15.2";
 
   pyproject = true;
-  build-system = [ setuptools-scm ];
 
-  src = fetchPypi {
-    pname = "translate_toolkit";
-    inherit version;
-    hash = "sha256-Omapbrcv6+A5fGb34xLdlmoh3QAXN1+5VxoCRdyX9mM=";
+  src = fetchFromGitHub {
+    owner = "translate";
+    repo = "translate";
+    tag = version;
+    hash = "sha256-HZ00ds3MUrtLb6WjxpCch8CPvOuadHJXZsJRQdqge0M=";
   };
 
+  build-system = [ setuptools-scm ];
+
   dependencies = [
-    lxml
     cwcwidth
+    lxml
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    aeidon
+    charset-normalizer
+    cheroot
+    fluent-syntax
+    gettext
     iniparse
-    vobject
     mistletoe
     phply
     pyparsing
+    pytestCheckHook
     ruamel-yaml
-    cheroot
-    fluent-syntax
-    aeidon
-    charset-normalizer
     syrupy
-    gettext
+    vobject
   ];
 
   disabledTests = [
     # Probably breaks because of nix sandbox
     "test_timezones"
+
     # Requires network
     "test_xliff_conformance"
   ];
 
   pythonImportsCheck = [ "translate" ];
 
-  meta = with lib; {
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
     description = "Useful localization tools for building localization & translation systems";
     homepage = "https://toolkit.translatehouse.org/";
     changelog = "https://docs.translatehouse.org/projects/translate-toolkit/en/latest/releases/${version}.html";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ erictapen ];
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ erictapen ];
   };
 }
