From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.thespian: refactor
Date: Tue, 11 Feb 2025 14:58:33 +0000
Message-ID: <381185.patch.68168ba73cc1@nixpkgs.nixlore.dev>
In-Reply-To: <381185@nixpkgs.nixlore.dev>
References: <381185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381185/commits/68168ba73cc170342f6c2c5f7985e7aa0cc75a66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/thespian/default.nix       | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/thespian/default.nix b/pkgs/development/python-modules/thespian/default.nix
index b8b4759e0d1d..bc097cec7aec 100644
--- a/pkgs/development/python-modules/thespian/default.nix
+++ b/pkgs/development/python-modules/thespian/default.nix
@@ -1,13 +1,14 @@
 {
-  fetchPypi,
-  buildPythonPackage,
   lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
-  version = "4.0.0";
-  format = "setuptools";
   pname = "thespian";
+  version = "4.0.0";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -15,16 +16,25 @@ buildPythonPackage rec {
     hash = "sha256-92krWgkXCmH7Qa0Q+0cY2KKwKjDeJYLA8I0DtSmoRog=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   # Do not run the test suite: it takes a long time and uses
   # significant system resources, including requiring localhost
   # network operations.  Thespian tests are performed via its Travis
   # CI configuration and do not need to be duplicated here.
   doCheck = false;
 
-  meta = with lib; {
+  pythonImportsCheck = [
+    "thespian"
+    "thespian.actors"
+  ];
+
+  meta = {
     description = "Python Actor concurrency library";
     homepage = "http://thespianpy.com/";
-    license = licenses.mit;
-    maintainers = [ maintainers.kquick ];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kquick ];
   };
 }
