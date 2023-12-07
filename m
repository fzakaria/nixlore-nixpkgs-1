From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python311Packages.zope_schema: refactor
Date: Thu, 07 Dec 2023 20:57:03 +0000
Message-ID: <272760.patch.19ae7c4638f4@nixpkgs.nixlore.dev>
In-Reply-To: <272760@nixpkgs.nixlore.dev>
References: <272760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272760/commits/19ae7c4638f4ba7fde8431642046d5760c498c75
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope_schema/default.nix    | 25 ++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zope_schema/default.nix b/pkgs/development/python-modules/zope_schema/default.nix
index 329ab7455c5c..216338ab5901 100644
--- a/pkgs/development/python-modules/zope_schema/default.nix
+++ b/pkgs/development/python-modules/zope_schema/default.nix
@@ -1,31 +1,50 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, zope_location
+, pythonOlder
+, setuptools
 , zope_event
 , zope_interface
+, zope_location
 , zope-testing
 }:
 
 buildPythonPackage rec {
   pname = "zope.schema";
   version = "7.0.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-6tTbywM1TU5BDJo7kERR60TZAlR1Gxy97fSmGu3p+7k=";
   };
 
-  propagatedBuildInputs = [ zope_location zope_event zope_interface zope-testing ];
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    zope_event
+    zope_interface
+    zope_location
+    zope-testing
+  ];
 
   # ImportError: No module named 'zope.event'
   # even though zope_event has been included.
   # Package seems to work fine.
   doCheck = false;
 
+  pythonImportsCheck = [
+    "zope.schema"
+  ];
+
   meta = with lib; {
-    homepage = "https://github.com/zopefoundation/zope.schema";
     description = "zope.interface extension for defining data schemas";
+    homepage = "https://github.com/zopefoundation/zope.schema";
+    changelog = "https://github.com/zopefoundation/zope.schema/blob/${version}/CHANGES.rst";
     license = licenses.zpl20;
     maintainers = with maintainers; [ goibhniu ];
   };
