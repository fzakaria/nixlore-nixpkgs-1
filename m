From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/25] python312Packages.zope-cachedescriptors: refactor
Date: Mon, 30 Dec 2024 09:23:00 +0000
Message-ID: <369331.patch.50a847bbd244@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/50a847bbd2442f76536ef65f7131ad5be1c0743d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope-cachedescriptors/default.nix   | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zope-cachedescriptors/default.nix b/pkgs/development/python-modules/zope-cachedescriptors/default.nix
index 73aef8961525..30c6fcc2fe1d 100644
--- a/pkgs/development/python-modules/zope-cachedescriptors/default.nix
+++ b/pkgs/development/python-modules/zope-cachedescriptors/default.nix
@@ -9,8 +9,7 @@
 buildPythonPackage rec {
   pname = "zope-cachedescriptors";
   version = "5.0";
-
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "zope.cachedescriptors";
@@ -18,7 +17,9 @@ buildPythonPackage rec {
     hash = "sha256-MVe+hm/Jck0Heotb9sP8IcOKQUerZk5yRiLf5fr/BIo=";
   };
 
-  propagatedBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
+
+  dependencies = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -26,9 +27,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "zope.cachedescriptors" ];
 
+  pythonNamespaces = [ "zope" ];
+
   meta = {
     description = "Method and property caching decorators";
     homepage = "https://github.com/zopefoundation/zope.cachedescriptors";
+    changelog = "https://github.com/zopefoundation/zope.cachedescriptors/blob/${version}/CHANGES.rst";
     license = lib.licenses.zpl21;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
