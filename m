From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.particle: small cleanup
Date: Fri, 13 Sep 2024 09:35:43 +0000
Message-ID: <341541.patch.83819b55ab54@nixpkgs.nixlore.dev>
In-Reply-To: <341541@nixpkgs.nixlore.dev>
References: <341541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341541/commits/83819b55ab540c7454ccfbac301e31879717e9c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/particle/default.nix        | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/particle/default.nix b/pkgs/development/python-modules/particle/default.nix
index af028c79e5bb..112b733ed284 100644
--- a/pkgs/development/python-modules/particle/default.nix
+++ b/pkgs/development/python-modules/particle/default.nix
@@ -16,7 +16,7 @@
 buildPythonPackage rec {
   pname = "particle";
   version = "0.25.1";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
@@ -32,12 +32,12 @@ buildPythonPackage rec {
       --replace '"--benchmark-disable",' ""
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     hatch-vcs
     hatchling
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     attrs
     deprecated
     hepunits
@@ -51,13 +51,17 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "particle" ];
 
-  disabledTestPaths = [ "tests/particle/test_performance.py" ];
+  disabledTestPaths = [
+    # Requires pytest-benchmark and pytest-cov which we want to avoid using, as
+    # it doesn't really test functionality.
+    "tests/particle/test_performance.py"
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Package to deal with particles, the PDG particle data table and others";
     homepage = "https://github.com/scikit-hep/particle";
     changelog = "https://github.com/scikit-hep/particle/releases/tag/v${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ doronbehar ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ doronbehar ];
   };
 }
