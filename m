From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.mwtypes: modernize
Date: Mon, 29 Jul 2024 07:19:30 +0000
Message-ID: <330805.patch.97c4ed5f317d@nixpkgs.nixlore.dev>
In-Reply-To: <330805@nixpkgs.nixlore.dev>
References: <330805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330805/commits/97c4ed5f317db13149f0ecb5ef35dcc61d47cbe5
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mwtypes/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mwtypes/default.nix b/pkgs/development/python-modules/mwtypes/default.nix
index 8b52efa2b626..727d5e61821c 100644
--- a/pkgs/development/python-modules/mwtypes/default.nix
+++ b/pkgs/development/python-modules/mwtypes/default.nix
@@ -5,6 +5,7 @@
   jsonable,
   pytestCheckHook,
   fetchpatch2,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -26,7 +27,9 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [ jsonable ];
+  build-system = [ setuptools ];
+
+  dependencies = [ jsonable ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -35,10 +38,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "mwtypes" ];
 
-  meta = with lib; {
+  meta = {
     description = "Set of classes for working with MediaWiki data types";
     homepage = "https://github.com/mediawiki-utilities/python-mwtypes";
-    license = licenses.mit;
-    maintainers = with maintainers; [ GaetanLepage ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 }
