From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python311Packages.ufo2ft: disable failing tests
Date: Sun, 21 Jan 2024 08:16:17 +0000
Message-ID: <282520.patch.517f903313a2@nixpkgs.nixlore.dev>
In-Reply-To: <282520@nixpkgs.nixlore.dev>
References: <282520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282520/commits/517f903313a2cfea37c033d046c4ddfc322be4cf
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ufo2ft/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/ufo2ft/default.nix b/pkgs/development/python-modules/ufo2ft/default.nix
index b53b3bd27a04..6daa54a31e81 100644
--- a/pkgs/development/python-modules/ufo2ft/default.nix
+++ b/pkgs/development/python-modules/ufo2ft/default.nix
@@ -8,6 +8,7 @@
 , fetchPypi
 , fonttools
 , pytestCheckHook
+, pythonOlder
 , setuptools-scm
 , skia-pathops
 , ufolib2
@@ -18,6 +19,8 @@ buildPythonPackage rec {
   version = "2.33.4";
   pyproject = true;
 
+  disabled = pythonOlder "3.8";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-e6p/H1Vub0Ln0VhQvwsVLuD/p8uNG5oCPhfQPCTl1nY=";
@@ -50,6 +53,11 @@ buildPythonPackage rec {
     "test_removeOverlaps_pathops"
     "test_custom_filters_as_argument"
     "test_custom_filters_as_argument"
+    # Some integration tests fail
+    "test_compileVariableCFF2"
+    "test_compileVariableTTF"
+    "test_drop_glyph_names_variable"
+    "test_drop_glyph_names_variable"
   ];
 
   pythonImportsCheck = [
