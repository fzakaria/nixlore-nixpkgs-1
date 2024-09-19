From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.jaraco-test: 5.4.0 -> 5.5.1
Date: Thu, 19 Sep 2024 00:30:48 +0000
Message-ID: <342916.patch.3339af8a4844@nixpkgs.nixlore.dev>
In-Reply-To: <342916@nixpkgs.nixlore.dev>
References: <342916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342916/commits/3339af8a4844f9ad48d42a609330caa2a0020fd1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaraco/jaraco.test/compare/refs/tags/v5.4.0...v5.5.1

Changelog: https://github.com/jaraco/jaraco.test/blob/v5.5.1/NEWS.rst
---
 .../python-modules/jaraco-test/default.nix        | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/jaraco-test/default.nix b/pkgs/development/python-modules/jaraco-test/default.nix
index ae018f6f8305..47510c9c4a6e 100644
--- a/pkgs/development/python-modules/jaraco-test/default.nix
+++ b/pkgs/development/python-modules/jaraco-test/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   pythonOlder,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools-scm,
   toml,
   jaraco-functools,
@@ -14,15 +14,16 @@
 
 buildPythonPackage rec {
   pname = "jaraco-test";
-  version = "5.4.0";
+  version = "5.5.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    pname = "jaraco.test";
-    inherit version;
-    hash = "sha256-29NDh4dYrcVER9YRXEYXia2zH8QHOyEpUCQwk7oxfsI=";
+  src = fetchFromGitHub {
+    owner = "jaraco";
+    repo = "jaraco.test";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-jbnU6PFVUd/eD9CWHyJvaTFkcZaIIwztkN9UbQZH1RU=";
   };
 
   build-system = [ setuptools-scm ];
@@ -47,7 +48,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Testing support by jaraco";
     homepage = "https://github.com/jaraco/jaraco.test";
-    changelog = "https://github.com/jaraco/jaraco.test/blob/v${version}/CHANGES.rst";
+    changelog = "https://github.com/jaraco/jaraco.test/blob/${src.rev}/NEWS.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ dotlambda ];
   };
