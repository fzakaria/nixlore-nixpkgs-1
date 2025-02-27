From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.robotframework: 7.2.0 -> 7.2.2
Date: Thu, 27 Feb 2025 11:45:15 +0000
Message-ID: <385532.patch.a7927286853f@nixpkgs.nixlore.dev>
In-Reply-To: <385532@nixpkgs.nixlore.dev>
References: <385532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385532/commits/a7927286853fac9652022223a53645eb612a522c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/robotframework/default.nix            | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
index b13c8e6ce301..d0a0c0e9d54d 100644
--- a/pkgs/development/python-modules/robotframework/default.nix
+++ b/pkgs/development/python-modules/robotframework/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   setuptools,
   jsonschema,
@@ -10,16 +9,14 @@
 
 buildPythonPackage rec {
   pname = "robotframework";
-  version = "7.2";
+  version = "7.2.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "robotframework";
     repo = "robotframework";
     tag = "v${version}";
-    hash = "sha256-G+mmSeTLr6h0e2YCJOpbYaRNZ5M6PXWBYXdn9xGitkM=";
+    hash = "sha256-Kl+XjGTTiEesVi7aZJMBQQklw83ROrpaWziq+8puZKg=";
   };
 
   build-system = [ setuptools ];
@@ -27,7 +24,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [ jsonschema ];
 
   checkPhase = ''
+    runHook preCheck
     ${python.interpreter} utest/run.py
+    runHook postCheck
   '';
 
   meta = {
