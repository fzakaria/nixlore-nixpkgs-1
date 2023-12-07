From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python312Packages.zope_event: refactor
Date: Thu, 07 Dec 2023 20:56:58 +0000
Message-ID: <272760.patch.db2e0448ba71@nixpkgs.nixlore.dev>
In-Reply-To: <272760@nixpkgs.nixlore.dev>
References: <272760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272760/commits/db2e0448ba717c64a55a9d49c4d3bc2596a7e0ec
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope_event/default.nix     | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/zope_event/default.nix b/pkgs/development/python-modules/zope_event/default.nix
index 93cfc749c923..8ae3dd09ab66 100644
--- a/pkgs/development/python-modules/zope_event/default.nix
+++ b/pkgs/development/python-modules/zope_event/default.nix
@@ -1,22 +1,36 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
+, setuptools
 }:
 
 buildPythonPackage rec {
-  pname = "zope.event";
+  pname = "zope-event";
   version = "4.6";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "zope.event";
+    inherit version;
     hash = "sha256-gdmIEwRvyGzEE242mP7mKKMoL5wyDbGGWMIXSSNfzoA=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "zope.event"
+  ];
+
   meta = with lib; {
     description = "An event publishing system";
-    homepage = "https://pypi.org/project/zope.event/";
+    homepage = "https://github.com/zopefoundation/zope.event";
+    changelog = "https://github.com/zopefoundation/zope.event/blob/${version}/CHANGES.rst";
     license = licenses.zpl20;
     maintainers = with maintainers; [ goibhniu ];
   };
-
 }
