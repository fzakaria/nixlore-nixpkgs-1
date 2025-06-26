From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyopnsense: modernize
Date: Thu, 26 Jun 2025 04:48:44 +0000
Message-ID: <420115.patch.7fd06b8ef36a@nixpkgs.nixlore.dev>
In-Reply-To: <420115@nixpkgs.nixlore.dev>
References: <420115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420115/commits/7fd06b8ef36af5c68c94892131ddc59d7e1eb2ce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyopnsense/default.nix        | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyopnsense/default.nix b/pkgs/development/python-modules/pyopnsense/default.nix
index a59440c9298d..ffd2409b8bf8 100644
--- a/pkgs/development/python-modules/pyopnsense/default.nix
+++ b/pkgs/development/python-modules/pyopnsense/default.nix
@@ -6,7 +6,6 @@
   mock,
   pbr,
   pytestCheckHook,
-  pythonOlder,
   requests,
   testtools,
 }:
@@ -14,17 +13,16 @@
 buildPythonPackage rec {
   pname = "pyopnsense";
   version = "0.4.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-3DKlVrOtMa55gTu557pgojRpdgrO5pEZ3L+9gKoW9yg=";
   };
 
-  propagatedBuildInputs = [
-    pbr
+  build-system = [ pbr ];
+
+  dependencies = [
     requests
   ];
 
@@ -37,11 +35,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyopnsense" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python client for the OPNsense API";
     homepage = "https://github.com/mtreinish/pyopnsense";
     changelog = "https://github.com/mtreinish/pyopnsense/releases/tag/${version}";
-    license = with licenses; [ gpl3Plus ];
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
