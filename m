From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.clize: refactor
Date: Sun, 11 Aug 2024 14:00:15 +0000
Message-ID: <333913.patch.f28c82563ce1@nixpkgs.nixlore.dev>
In-Reply-To: <333913@nixpkgs.nixlore.dev>
References: <333913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333913/commits/f28c82563ce1c8dfb365ac2b8508649502920b0f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clize/default.nix            | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/clize/default.nix b/pkgs/development/python-modules/clize/default.nix
index fdd26fa0fd5e..2de988250dbb 100644
--- a/pkgs/development/python-modules/clize/default.nix
+++ b/pkgs/development/python-modules/clize/default.nix
@@ -6,18 +6,18 @@
   fetchPypi,
   od,
   pygments,
-  pytestCheckHook,
-  pythonOlder,
   python-dateutil,
+  pythonOlder,
   repeated-test,
   setuptools-scm,
   sigtools,
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "clize";
   version = "5.0.2";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -26,23 +26,23 @@ buildPythonPackage rec {
     hash = "sha256-BH9aRHNgJxirG4VnKn4VMDOHF41agcJ13EKd+sHstRA=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     attrs
     docutils
     od
     sigtools
   ];
 
-  passthru.optional-dependencies = {
+  optional-dependencies = {
     datetime = [ python-dateutil ];
   };
 
   nativeCheckInputs = [
-    pytestCheckHook
-    python-dateutil
     pygments
+    unittestCheckHook
+    python-dateutil
     repeated-test
   ];
 
@@ -51,6 +51,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Command-line argument parsing for Python";
     homepage = "https://github.com/epsy/clize";
+    changelog = "https://github.com/epsy/clize/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = [ ];
   };
