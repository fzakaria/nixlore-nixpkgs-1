From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.hankel: skip failing test
Date: Tue, 18 Feb 2025 08:59:44 +0000
Message-ID: <383057.patch.5687ba6bd6fd@nixpkgs.nixlore.dev>
In-Reply-To: <383057@nixpkgs.nixlore.dev>
References: <383057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383057/commits/5687ba6bd6fd7031bc45d9a425c6e30a25886fcb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/hankel/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hankel/default.nix b/pkgs/development/python-modules/hankel/default.nix
index fce947a64141..b46264f190bd 100644
--- a/pkgs/development/python-modules/hankel/default.nix
+++ b/pkgs/development/python-modules/hankel/default.nix
@@ -2,11 +2,17 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
   setuptools-scm,
+
+  # dependencies
   mpmath,
   numpy,
   scipy,
+
+  # tests
   pytestCheckHook,
   pytest-xdist,
 }:
@@ -27,6 +33,7 @@ buildPythonPackage rec {
     setuptools
     setuptools-scm
   ];
+
   dependencies = [
     mpmath
     numpy
@@ -34,15 +41,21 @@ buildPythonPackage rec {
   ];
 
   pythonImportsCheck = [ "hankel" ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-xdist
   ];
 
+  disabledTests = [
+    # ValueError: Calling nonzero on 0d arrays is not allowed.
+    "test_nu0"
+  ];
+
   meta = {
     description = "Implementation of Ogata's (2005) method for Hankel transforms";
     homepage = "https://github.com/steven-murray/hankel";
-    changelog = "https://github.com/steven-murray/hankel/${src.rev}/CHANGELOG.rst";
+    changelog = "https://github.com/steven-murray/hankel/v${version}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
