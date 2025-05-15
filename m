From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.moreorless: modernize
Date: Thu, 15 May 2025 03:00:36 +0000
Message-ID: <407235.patch.68001ad1fcba@nixpkgs.nixlore.dev>
In-Reply-To: <407235@nixpkgs.nixlore.dev>
References: <407235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407235/commits/68001ad1fcba1252242a2b6ef54974f9853503de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/moreorless/default.nix       | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/moreorless/default.nix b/pkgs/development/python-modules/moreorless/default.nix
index b5d3d8c3c091..d2ab01a2c18f 100644
--- a/pkgs/development/python-modules/moreorless/default.nix
+++ b/pkgs/development/python-modules/moreorless/default.nix
@@ -5,16 +5,13 @@
   fetchFromGitHub,
   parameterized,
   pytestCheckHook,
-  pythonOlder,
   setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "moreorless";
   version = "0.5.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.8";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thatch";
@@ -23,9 +20,9 @@ buildPythonPackage rec {
     hash = "sha256-VCvvPxDWriaeKeRaj/YbPLPfNL7fipGwCydr6K0HMjc=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [ click ];
+  dependencies = [ click ];
 
   nativeCheckInputs = [
     parameterized
@@ -36,14 +33,16 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [
     "moreorless/tests/click.py"
+    "moreorless/tests/combined.py"
     "moreorless/tests/general.py"
     "moreorless/tests/patch.py"
   ];
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/thatch/moreorless/releases/tag/${src.tag}";
     description = "Wrapper to make difflib.unified_diff more fun to use";
     homepage = "https://github.com/thatch/moreorless/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
