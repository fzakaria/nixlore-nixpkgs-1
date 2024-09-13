From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.htmldate: 1.8.1 -> 1.9.0
Date: Fri, 13 Sep 2024 11:37:16 +0000
Message-ID: <341567.patch.9e20ce8848a3@nixpkgs.nixlore.dev>
In-Reply-To: <341567@nixpkgs.nixlore.dev>
References: <341567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341567/commits/9e20ce8848a34bb8827da9b8601ba05457cf5007
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adbar/htmldate/compare/refs/tags/v1.8.1...v1.9.0

Changelog: https://github.com/adbar/htmldate/blob/v1.9.0/CHANGELOG.md
---
 .../python-modules/htmldate/default.nix       | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/htmldate/default.nix b/pkgs/development/python-modules/htmldate/default.nix
index 7ba14ca5e714..3f504f7729b6 100644
--- a/pkgs/development/python-modules/htmldate/default.nix
+++ b/pkgs/development/python-modules/htmldate/default.nix
@@ -5,7 +5,7 @@
   charset-normalizer,
   dateparser,
   faust-cchardet,
-  fetchPypi,
+  fetchFromGitHub,
   lxml,
   pytestCheckHook,
   python-dateutil,
@@ -16,14 +16,16 @@
 
 buildPythonPackage rec {
   pname = "htmldate";
-  version = "1.8.1";
+  version = "1.9.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-yvFobPdcYd0fBh7eXXpG51mxXV+Zh82OE8jEI3URJj0=";
+  src = fetchFromGitHub {
+    owner = "adbar";
+    repo = "htmldate";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-sddPlVaYenR8sQG/ronkYIcVH5nyQzcjF8rfeMr5I78=";
   };
 
   build-system = [ setuptools ];
@@ -34,7 +36,7 @@ buildPythonPackage rec {
     lxml
     python-dateutil
     urllib3
-  ] ++ lib.optionals (pythonOlder "3.7") [ backports-datetime-fromisoformat ];
+  ];
 
   passthru.optional-dependencies = {
     speed =
@@ -55,11 +57,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # disable tests that require an internet connection
   disabledTests = [
+    # Tests that require an internet connection
     "test_input"
     "test_cli"
     "test_download"
+    "test_readme_examples"
   ];
 
   pythonImportsCheck = [ "htmldate" ];
