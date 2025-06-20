From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.throttler: modernize
Date: Fri, 20 Jun 2025 23:16:05 +0000
Message-ID: <418575.patch.06789523430e@nixpkgs.nixlore.dev>
In-Reply-To: <418575@nixpkgs.nixlore.dev>
References: <418575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418575/commits/06789523430eacf69af5587e712be67f78535567
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/throttler/default.nix      | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/throttler/default.nix b/pkgs/development/python-modules/throttler/default.nix
index 1c1273c1899d..08bc01676832 100644
--- a/pkgs/development/python-modules/throttler/default.nix
+++ b/pkgs/development/python-modules/throttler/default.nix
@@ -3,17 +3,14 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  aiohttp,
-  flake8,
-  pytest,
   pytest-asyncio,
-  pytest-cov,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "throttler";
   version = "1.2.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uburuntu";
@@ -22,12 +19,10 @@ buildPythonPackage rec {
     hash = "sha256-fE35zPjBUn4e1VRkkIUMtYJ/+LbnUxnxyfnU+UEPwr4=";
   };
 
+  build-system = [ setuptools ];
+
   checkInputs = [
-    aiohttp
-    flake8
-    pytest
     pytest-asyncio
-    pytest-cov
     pytestCheckHook
   ];
 
@@ -38,10 +33,11 @@ buildPythonPackage rec {
     "tests/test_execution_timer.py"
   ];
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/uburuntu/throttler/releases/tag/${src.tag}";
     description = "Zero-dependency Python package for easy throttling with asyncio support";
     homepage = "https://github.com/uburuntu/throttler";
-    license = licenses.mit;
-    maintainers = with maintainers; [ renatoGarcia ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ renatoGarcia ];
   };
 }
