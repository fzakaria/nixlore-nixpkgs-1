From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.aniso8601: refactor
Date: Fri, 10 Jan 2025 07:55:58 +0000
Message-ID: <372587.patch.cd84730ae601@nixpkgs.nixlore.dev>
In-Reply-To: <372587@nixpkgs.nixlore.dev>
References: <372587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372587/commits/cd84730ae6014f90a7fd571523c90ae54929b2e7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
- update disabled
---
 .../python-modules/aniso8601/default.nix      | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aniso8601/default.nix b/pkgs/development/python-modules/aniso8601/default.nix
index d29c26e2ce99..bfc8cb22c8ac 100644
--- a/pkgs/development/python-modules/aniso8601/default.nix
+++ b/pkgs/development/python-modules/aniso8601/default.nix
@@ -1,33 +1,38 @@
 {
   lib,
   buildPythonPackage,
-  python-dateutil,
   fetchPypi,
-  isPy3k,
-  mock,
   pytestCheckHook,
+  python-dateutil,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "aniso8601";
   version = "10.0.0";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-/x0PwjRmiMYsAVFUcTasMOMiiW7YrzFu92AsR9qUJs8=";
   };
 
-  propagatedBuildInputs = [ python-dateutil ];
+  build-system = [ setuptools ];
+
+  dependencies = [ python-dateutil ];
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ lib.optional (!isPy3k) mock;
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "aniso8601" ];
 
   meta = with lib; {
     description = "Python Parser for ISO 8601 strings";
     homepage = "https://bitbucket.org/nielsenb/aniso8601";
-    license = with licenses; [ bsd3 ];
+    changelog = "https://bitbucket.org/nielsenb/aniso8601/src/v${version}/CHANGELOG.rst";
+    license = licenses.bsd3;
     maintainers = with maintainers; [ fab ];
   };
 }
