From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.docx2python: 2.11.0 -> 3.0.0
Date: Sat, 17 Aug 2024 20:57:59 +0000
Message-ID: <335461.patch.dda31ff46eca@nixpkgs.nixlore.dev>
In-Reply-To: <335461@nixpkgs.nixlore.dev>
References: <335461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335461/commits/dda31ff46eca3fd6b0b54f7bc0f23595ce33ec8c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docx2python/default.nix    | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/docx2python/default.nix b/pkgs/development/python-modules/docx2python/default.nix
index 5ee6990ff93b..9986f2e4fd77 100644
--- a/pkgs/development/python-modules/docx2python/default.nix
+++ b/pkgs/development/python-modules/docx2python/default.nix
@@ -3,14 +3,15 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
-  poetry-core,
+  setuptools-scm,
+  paragraphs,
   lxml,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "docx2python";
-  version = "2.11.0";
+  version = "3.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,22 +20,25 @@ buildPythonPackage rec {
     owner = "ShayHill";
     repo = "docx2python";
     rev = "refs/tags/${version}";
-    hash = "sha256-SavRYnNbESRQh9Elk8qCt/qdI2x+sYZJFMYy+Gojg2k=";
+    hash = "sha256-ucLDdfmLAWcGunOKvh8tBQknXTPI1qOqyXgVGjQOGoQ=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [ lxml ];
+  dependencies = [
+    paragraphs
+    lxml
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "docx2python" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/ShayHill/docx2python";
     description = "Extract docx headers, footers, (formatted) text, footnotes, endnotes, properties, and images";
     changelog = "https://github.com/ShayHill/docx2python/blob/${src.rev}/CHANGELOG.md";
-    maintainers = [ ];
-    license = licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    license = lib.licenses.mit;
   };
 }
