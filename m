From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/25] python312Packages.zc-lockfile: refactor
Date: Mon, 30 Dec 2024 09:23:04 +0000
Message-ID: <369331.patch.2d90fabc7972@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/2d90fabc797281f3b2ca22d7e20a21cacc5d2f1e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zc-lockfile/default.nix    | 25 ++++++++++++++-----
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/zc-lockfile/default.nix b/pkgs/development/python-modules/zc-lockfile/default.nix
index 2d7c5dc0c87e..d09983531126 100644
--- a/pkgs/development/python-modules/zc-lockfile/default.nix
+++ b/pkgs/development/python-modules/zc-lockfile/default.nix
@@ -1,14 +1,16 @@
 {
+  lib,
   buildPythonPackage,
   fetchPypi,
-  mock,
+  setuptools,
+  pytestCheckHook,
   zope-testing,
-  lib,
 }:
 
 buildPythonPackage rec {
   pname = "zc-lockfile";
   version = "3.0.post1";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "zc.lockfile";
@@ -16,13 +18,24 @@ buildPythonPackage rec {
     hash = "sha256-rbLubZ5qIzPJEXjcssm5aldEx47bdxLceEp9dWSOgew=";
   };
 
-  buildInputs = [ mock ];
-  propagatedBuildInputs = [ zope-testing ];
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "zc.lockfile" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    zope-testing
+  ];
+
+  pytestFlagsArray = [ "src/zc/lockfile/tests.py" ];
+
+  pythonNamespaces = [ "zc" ];
 
-  meta = with lib; {
+  meta = {
     description = "Inter-process locks";
     homepage = "https://www.python.org/pypi/zc.lockfile";
-    license = licenses.zpl20;
+    changelog = "https://github.com/zopefoundation/zc.lockfile/blob/${version}/CHANGES.rst";
+    license = lib.licenses.zpl21;
     maintainers = [ ];
   };
 }
