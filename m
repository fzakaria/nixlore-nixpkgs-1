From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyquil: 4.10.1 -> 4.13.0
Date: Thu, 18 Jul 2024 18:04:45 +0000
Message-ID: <328236.patch.68dc9db3cc1f@nixpkgs.nixlore.dev>
In-Reply-To: <328236@nixpkgs.nixlore.dev>
References: <328236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328236/commits/68dc9db3cc1f00acd9b3298370d7b960ce45613d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rigetti/pyquil/compare/refs/tags/v4.10.1...v4.13.0

Changelog: https://github.com/rigetti/pyquil/blob/v4.13.0/CHANGELOG.md
---
 .../development/python-modules/pyquil/default.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pyquil/default.nix b/pkgs/development/python-modules/pyquil/default.nix
index 3c3fc7253c8d..657215e62ed2 100644
--- a/pkgs/development/python-modules/pyquil/default.nix
+++ b/pkgs/development/python-modules/pyquil/default.nix
@@ -4,7 +4,6 @@
   deprecated,
   fetchFromGitHub,
   ipython,
-  lark,
   matplotlib-inline,
   nest-asyncio,
   networkx,
@@ -20,25 +19,22 @@
   rpcq,
   scipy,
   syrupy,
-  tenacity,
   types-deprecated,
-  types-python-dateutil,
-  types-retry,
   typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "pyquil";
-  version = "4.10.1";
+  version = "4.13.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "rigetti";
     repo = "pyquil";
     rev = "refs/tags/v${version}";
-    hash = "sha256-mXcuvZauldoKmTZzFJ6TGgETxpqhXsXYBTCZpwc1I7Q=";
+    hash = "sha256-tfneoRtBOHPHWqeajpr+m0jDhtcl6+ReQNl2kt3ymUc=";
   };
 
   pythonRelaxDeps = [
@@ -46,6 +42,7 @@ buildPythonPackage rec {
     "networkx"
     "packaging"
     "qcs-sdk-python"
+    "rpcq"
   ];
 
   build-system = [ poetry-core ];
@@ -53,7 +50,6 @@ buildPythonPackage rec {
 
   dependencies = [
     deprecated
-    lark
     matplotlib-inline
     networkx
     numpy
@@ -61,10 +57,7 @@ buildPythonPackage rec {
     qcs-sdk-python
     rpcq
     scipy
-    tenacity
     types-deprecated
-    types-python-dateutil
-    types-retry
     typing-extensions
   ];
 
