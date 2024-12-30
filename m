From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/25] python312Packages.zope-event: 4.6 -> 5.0
Date: Mon, 30 Dec 2024 09:22:47 +0000
Message-ID: <369331.patch.e5e387929b56@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/e5e387929b565f6b7e1e36c5f15aa7932dbd21ef
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zopefoundation/zope.event/blob/5.0/CHANGES.rst
---
 .../python-modules/zope-event/default.nix     | 34 ++++++++++++++-----
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/zope-event/default.nix b/pkgs/development/python-modules/zope-event/default.nix
index 805fc285e0a0..e63aebca47de 100644
--- a/pkgs/development/python-modules/zope-event/default.nix
+++ b/pkgs/development/python-modules/zope-event/default.nix
@@ -1,22 +1,38 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
-  pname = "zope.event";
-  version = "4.6";
+  pname = "zope-event";
+  version = "5.0";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-gdmIEwRvyGzEE242mP7mKKMoL5wyDbGGWMIXSSNfzoA=";
+  src = fetchFromGitHub {
+    owner = "zopefoundation";
+    repo = "zope.event";
+    tag = version;
+    hash = "sha256-85jXSrploTcskdOBI84KGGf9Bno41ZTtT/TrbgmTxiA=";
   };
 
-  meta = with lib; {
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "zope.event" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [ "src/zope/event/tests.py" ];
+
+  pythonNamespaces = [ "zope" ];
+
+  meta = {
     description = "Event publishing system";
-    homepage = "https://pypi.org/project/zope.event/";
-    license = licenses.zpl20;
+    homepage = "https://github.com/zopefoundation/zope.event";
+    changelog = "https://github.com/zopefoundation/zope.event/blob/${src.tag}/CHANGES.rst";
+    license = lib.licenses.zpl21;
     maintainers = [ ];
   };
 }
