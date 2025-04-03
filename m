From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python313Packages.hdate: 0.11.1 -> 1.0.3
Date: Thu, 03 Apr 2025 21:34:56 +0000
Message-ID: <395862.patch.5e54c8d235b2@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/5e54c8d235b2b0cffab8d80db8676ac4079dc6ec
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-libhdate/py-libhdate/compare/refs/tags/v0.11.1...v1.0.3

Changelog: https://github.com/py-libhdate/py-libhdate/blob/v1.0.3/CHANGELOG.md
---
 .../python-modules/hdate/default.nix          | 30 ++++++++++++-------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/hdate/default.nix b/pkgs/development/python-modules/hdate/default.nix
index 689f0c586686..5a91b644479f 100644
--- a/pkgs/development/python-modules/hdate/default.nix
+++ b/pkgs/development/python-modules/hdate/default.nix
@@ -3,24 +3,25 @@
   astral,
   buildPythonPackage,
   fetchFromGitHub,
+  hypothesis,
+  num2words,
   pdm-backend,
+  pytest-timeout,
+  pytest-xdist,
   pytestCheckHook,
-  pythonOlder,
-  pytz,
+  syrupy,
 }:
 
 buildPythonPackage rec {
   pname = "hdate";
-  version = "0.11.1";
+  version = "1.0.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "py-libhdate";
     repo = "py-libhdate";
     tag = "v${version}";
-    hash = "sha256-Il20aKOPQi4J4hWQEMEQOnLdBSHCOu214YE6pxeYbfI=";
+    hash = "sha256-J2ZbfzQdQSlnwcygwapDKkvZIx2VrlaaRe244V8Zt5c=";
   };
 
   pythonRelaxDeps = [
@@ -32,11 +33,20 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    astral
-    pytz
+    num2words
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  optional-dependencies = {
+    astral = [ astral ];
+  };
+
+  nativeCheckInputs = [
+    hypothesis
+    pytest-timeout
+    pytest-xdist
+    pytestCheckHook
+    syrupy
+  ];
 
   pytestFlagsArray = [ "tests" ];
 
@@ -45,7 +55,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python module for Jewish/Hebrew date and Zmanim";
     homepage = "https://github.com/py-libhdate/py-libhdate";
-    changelog = "https://github.com/py-libhdate/py-libhdate/releases/tag/v${version}";
+    changelog = "https://github.com/py-libhdate/py-libhdate/blob/${src.tag}/CHANGELOG.md";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ fab ];
   };
