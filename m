From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.typeguard: cleanup
Date: Thu, 12 Dec 2024 04:12:11 +0000
Message-ID: <364453.patch.5d3ea7b3e454@nixpkgs.nixlore.dev>
In-Reply-To: <364453@nixpkgs.nixlore.dev>
References: <364453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364453/commits/5d3ea7b3e4545b1105b29740fabec8326a303fee
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typeguard/default.nix       | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/typeguard/default.nix b/pkgs/development/python-modules/typeguard/default.nix
index 472b5b882f8a..54c22c7d1d1a 100644
--- a/pkgs/development/python-modules/typeguard/default.nix
+++ b/pkgs/development/python-modules/typeguard/default.nix
@@ -54,25 +54,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "typeguard" ];
 
-  disabledTestPaths = [
-    # mypy tests aren't passing with latest mypy
-    "tests/mypy"
-  ];
-
-  disabledTests = [
-    # AssertionError: 'type of argument "x" must be ' != 'None'
-    "TestPrecondition::test_precondition_ok_and_typeguard_fails"
-    # AttributeError: 'C' object has no attribute 'x'
-    "TestInvariant::test_invariant_ok_and_typeguard_fails"
-    # AttributeError: 'D' object has no attribute 'x'
-    "TestInheritance::test_invariant_ok_and_typeguard_fails"
-  ];
-
-  meta = with lib; {
+  meta = {
     description = "This library provides run-time type checking for functions defined with argument type annotations";
     homepage = "https://github.com/agronholm/typeguard";
     changelog = "https://github.com/agronholm/typeguard/releases/tag/${version}";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
