From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mockito: 1.5.5 -> 2.0.4
Date: Sat, 12 Dec 2026 02:57:01 +0000
Message-ID: <601144.patch.552a50e2f014@nixpkgs.nixlore.dev>
In-Reply-To: <601144@nixpkgs.nixlore.dev>
References: <601144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601144/commits/552a50e2f01442a112c421a516f9bf382bd88c09
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kaste/mockito-python/compare/1.5.5...2.0.4

Changelog: https://github.com/kaste/mockito-python/blob/2.0.4/CHANGES.txt
---
 .../python-modules/mockito/default.nix        | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mockito/default.nix b/pkgs/development/python-modules/mockito/default.nix
index 9c09c45ce42e..9f36f513d7a6 100644
--- a/pkgs/development/python-modules/mockito/default.nix
+++ b/pkgs/development/python-modules/mockito/default.nix
@@ -1,23 +1,29 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  hatch-vcs,
   hatchling,
   numpy,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mockito";
-  version = "1.5.5";
+  version = "2.0.4";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-SYJuOQHcgm0CBOk7Ftzhxh3enTqU6tycIJqw4TAoM5M=";
+  src = fetchFromGitHub {
+    owner = "kaste";
+    repo = "mockito-python";
+    tag = finalAttrs.version;
+    hash = "sha256-jDuqum1nLvA1CnFXyv+j4Znvni/jwyTLDzBNqUSnhvU=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
 
   nativeCheckInputs = [
     numpy
@@ -29,8 +35,8 @@ buildPythonPackage rec {
   meta = {
     description = "Spying framework";
     homepage = "https://github.com/kaste/mockito-python";
-    changelog = "https://github.com/kaste/mockito-python/blob/${version}/CHANGES.txt";
+    changelog = "https://github.com/kaste/mockito-python/blob/${finalAttrs.src.tag}/CHANGES.txt";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
