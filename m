From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.fixtures: 4.2.2 -> 4.2.4.post1
Date: Tue, 01 Apr 2025 12:02:09 +0000
Message-ID: <395156.patch.42600396838f@nixpkgs.nixlore.dev>
In-Reply-To: <395156@nixpkgs.nixlore.dev>
References: <395156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395156/commits/42600396838fc1a477f8b9f57863eeb68e83cc94
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/testing-cabal/fixtures/blob/4.2.4.post1/NEWS

This commit was automatically generated using update-python-libraries.
---
 .../python-modules/fixtures/default.nix       | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/fixtures/default.nix b/pkgs/development/python-modules/fixtures/default.nix
index b9fdd6f3974a..3ce27e83f233 100644
--- a/pkgs/development/python-modules/fixtures/default.nix
+++ b/pkgs/development/python-modules/fixtures/default.nix
@@ -2,8 +2,8 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pbr,
-  setuptools,
+  hatchling,
+  hatch-vcs,
   testtools,
   mock,
   pytestCheckHook,
@@ -11,21 +11,19 @@
 
 buildPythonPackage rec {
   pname = "fixtures";
-  version = "4.2.2";
-  format = "pyproject";
+  version = "4.2.4.post1";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-r5Noc3+tb9UBY4ypnHgADD8/sD+kCmD56dOapk80K8E=";
+    hash = "sha256-A0xL0d6qYKW/y2CM5T2Z6Dkr9HyRplNgWuvdagUkjy4=";
   };
 
-  nativeBuildInputs = [
-    pbr
-    setuptools
+  build-system = [
+    hatchling
+    hatch-vcs
   ];
 
-  propagatedBuildInputs = [ pbr ];
-
   optional-dependencies = {
     streams = [ testtools ];
   };
@@ -37,7 +35,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Reusable state for writing clean tests and more";
-    homepage = "https://pypi.org/project/fixtures/";
+    homepage = "https://github.com/testing-cabal/fixtures";
     changelog = "https://github.com/testing-cabal/fixtures/blob/${version}/NEWS";
     license = lib.licenses.asl20;
   };
