From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.ipydatawidgets: deselect tests with disabledTestPaths and __structuredAttrs = true
Date: Sun, 13 Jul 2025 08:57:04 +0000
Message-ID: <424782.patch.405b36a5e337@nixpkgs.nixlore.dev>
In-Reply-To: <424782@nixpkgs.nixlore.dev>
References: <424782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424782/commits/405b36a5e337b369289b83652310d28e95565db3
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/ipydatawidgets/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ipydatawidgets/default.nix b/pkgs/development/python-modules/ipydatawidgets/default.nix
index bf3ff8800aab..80539b22e3e0 100644
--- a/pkgs/development/python-modules/ipydatawidgets/default.nix
+++ b/pkgs/development/python-modules/ipydatawidgets/default.nix
@@ -13,6 +13,8 @@
 }:
 
 buildPythonPackage rec {
+  __structuredAttrs = true;
+
   pname = "ipydatawidgets";
   version = "4.3.5";
   format = "setuptools";
@@ -43,12 +45,12 @@ buildPythonPackage rec {
   # Tests bind ports
   __darwinAllowLocalNetworking = true;
 
-  pytestFlagsArray = [
+  disabledTestPaths = [
     # https://github.com/vidartf/ipydatawidgets/issues/62
-    "--deselect=ipydatawidgets/tests/test_ndarray_trait.py::test_dtype_coerce"
+    "ipydatawidgets/tests/test_ndarray_trait.py::test_dtype_coerce"
 
     # https://github.com/vidartf/ipydatawidgets/issues/63
-    "--deselect=examples/test.ipynb::Cell\\\ 3"
+    "examples/test.ipynb::Cell 3"
   ];
 
   meta = {
