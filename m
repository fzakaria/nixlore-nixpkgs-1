From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.calmjs: disable more argparse-related tests
Date: Mon, 03 Feb 2025 08:23:06 +0000
Message-ID: <379053.patch.b52b4c2e7ff9@nixpkgs.nixlore.dev>
In-Reply-To: <379053@nixpkgs.nixlore.dev>
References: <379053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379053/commits/b52b4c2e7ff916459a12bd9a647dcdd1df39eded
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/calmjs/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/calmjs/default.nix b/pkgs/development/python-modules/calmjs/default.nix
index 68761f6bbc95..17471b936443 100644
--- a/pkgs/development/python-modules/calmjs/default.nix
+++ b/pkgs/development/python-modules/calmjs/default.nix
@@ -5,12 +5,13 @@
   calmjs-types,
   calmjs-parse,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "calmjs";
   version = "3.4.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -18,6 +19,10 @@ buildPythonPackage rec {
     extension = "zip";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     calmjs-parse
     calmjs-types
@@ -28,6 +33,10 @@ buildPythonPackage rec {
   disabledTests = [
     # spacing changes in argparse output
     "test_integration_choices_in_list"
+    # formatting changes in argparse output
+    "test_sorted_case_insensitivity"
+    "test_sorted_simple_first"
+    "test_sorted_standard"
   ];
 
   # ModuleNotFoundError: No module named 'calmjs.types'
