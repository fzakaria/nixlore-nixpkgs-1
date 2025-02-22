From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.more-properties: cleanup & disable on python >= 3.13
Date: Sat, 22 Feb 2025 22:13:06 +0000
Message-ID: <384354.patch.34f82153758d@nixpkgs.nixlore.dev>
In-Reply-To: <384354@nixpkgs.nixlore.dev>
References: <384354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384354/commits/34f82153758d5a65a48dd386eef07bbf4efc3174
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../more-properties/default.nix               | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/more-properties/default.nix b/pkgs/development/python-modules/more-properties/default.nix
index 53e79468c66b..0a62ed9c4ac2 100644
--- a/pkgs/development/python-modules/more-properties/default.nix
+++ b/pkgs/development/python-modules/more-properties/default.nix
@@ -1,37 +1,43 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
+  pythonAtLeast,
   fetchFromGitHub,
+  setuptools,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "more-properties";
   version = "1.1.1";
+  pyproject = true;
 
-  # upstream requires >= 3.6 but only 3.7 includes dataclasses
-  disabled = pythonOlder "3.7";
-
-  format = "setuptools";
+  # All tests are failing with:
+  # AssertionError: None != 'The type of the None singleton.'
+  disabled = pythonAtLeast "3.13";
 
   src = fetchFromGitHub {
     owner = "madman-bob";
     repo = "python-more-properties";
-    rev = version;
+    tag = version;
     hash = "sha256-dKG97rw5IG19m7u3ZDBM2yGScL5cFaKBvGZxPVJaUTE=";
   };
 
   postPatch = ''
     mv pypi_upload/setup.py .
     substituteInPlace setup.py \
-      --replace "project_root = Path(__file__).parents[1]" "project_root = Path(__file__).parents[0]"
-
-    # dataclasses is included in Python 3.7
-    substituteInPlace requirements.txt \
-      --replace dataclasses ""
+      --replace-fail "project_root = Path(__file__).parents[1]" "project_root = Path(__file__).parents[0]"
   '';
 
+  build-system = [
+    setuptools
+  ];
+
+  pythonRemoveDeps = [
+    # dataclasses is included in Python since 3.7
+    "dataclasses"
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "more_properties" ];
