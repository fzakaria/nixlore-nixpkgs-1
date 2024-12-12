From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.deal-solver: use pytest-cov-stub and pytest-xdist
Date: Thu, 12 Dec 2024 04:30:47 +0000
Message-ID: <364460.patch.6a3ec2ff7560@nixpkgs.nixlore.dev>
In-Reply-To: <364460@nixpkgs.nixlore.dev>
References: <364460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364460/commits/6a3ec2ff756073e91d6abad3f7e37cb887c9fb9d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deal-solver/default.nix    | 23 ++++++++-----------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/deal-solver/default.nix b/pkgs/development/python-modules/deal-solver/default.nix
index 0bed1e57a7dd..41baa4b8f1fe 100644
--- a/pkgs/development/python-modules/deal-solver/default.nix
+++ b/pkgs/development/python-modules/deal-solver/default.nix
@@ -1,13 +1,15 @@
 {
   lib,
+  astroid,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   flit-core,
-  z3-solver,
-  astroid,
-  pytestCheckHook,
   hypothesis,
+  pytest-cov-stub,
+  pytest-xdist,
+  pytestCheckHook,
+  pythonOlder,
+  z3-solver,
 }:
 
 buildPythonPackage rec {
@@ -29,23 +31,16 @@ buildPythonPackage rec {
   # z3 does not provide a dist-info, so python-runtime-deps-check will fail
   pythonRemoveDeps = [ "z3-solver" ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "\"--cov=deal_solver\"," "" \
-      --replace "\"--cov-report=html\"," "" \
-      --replace "\"--cov-report=xml\"," "" \
-      --replace "\"--cov-report=term-missing:skip-covered\"," "" \
-      --replace "\"--cov-fail-under=100\"," ""
-  '';
-
   dependencies = [
     z3-solver
     astroid
   ] ++ z3-solver.requiredPythonModules;
 
   nativeCheckInputs = [
-    pytestCheckHook
     hypothesis
+    pytest-cov-stub
+    pytest-xdist
+    pytestCheckHook
   ];
 
   pythonImportsCheck = [ "deal_solver" ];
