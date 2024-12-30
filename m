From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] python312Packages.zope-deferredimport: refactor
Date: Mon, 30 Dec 2024 09:22:58 +0000
Message-ID: <369331.patch.35156fa65ca7@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/35156fa65ca7e08833103e6c8cf207cd08e90ef9
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zope-deferredimport/default.nix           | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/zope-deferredimport/default.nix b/pkgs/development/python-modules/zope-deferredimport/default.nix
index 7cc6f18d5e3d..7f79f55b32b9 100644
--- a/pkgs/development/python-modules/zope-deferredimport/default.nix
+++ b/pkgs/development/python-modules/zope-deferredimport/default.nix
@@ -2,14 +2,15 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   zope-proxy,
-  zope-testrunner,
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "zope-deferredimport";
   version = "5.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "zope.deferredimport";
@@ -17,19 +18,22 @@ buildPythonPackage rec {
     hash = "sha256-Orvw4YwfF2WRTs0dQbVJ5NBFshso5AZfsMHeCtc2ssM=";
   };
 
-  propagatedBuildInputs = [ zope-proxy ];
+  build-system = [ setuptools ];
 
-  nativeCheckInputs = [ zope-testrunner ];
+  dependencies = [ zope-proxy ];
 
-  checkPhase = ''
-    zope-testrunner --test-path=src []
-  '';
+  pythonImportsCheck = [ "zope.deferredimport" ];
 
-  doCheck = false;
+  nativeCheckInputs = [ unittestCheckHook ];
 
-  meta = with lib; {
+  unittestFlagsArray = [ "src/zope/deferredimport" ];
+
+  pythonNamespaces = [ "zope" ];
+
+  meta = {
     description = "Allows you to perform imports names that will only be resolved when used in the code";
     homepage = "https://github.com/zopefoundation/zope.deferredimport";
-    license = licenses.zpl21;
+    changelog = "https://github.com/zopefoundation/zope.deferredimport/blob/${version}/CHANGES.rst";
+    license = lib.licenses.zpl21;
   };
 }
