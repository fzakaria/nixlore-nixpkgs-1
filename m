From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ete3: fix build
Date: Sun, 26 Jan 2025 08:14:01 +0000
Message-ID: <376914.patch.53c5798ee958@nixpkgs.nixlore.dev>
In-Reply-To: <376914@nixpkgs.nixlore.dev>
References: <376914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376914/commits/53c5798ee958876d41606d2db9b86a69f725a8aa
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ete3/default.nix            | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ete3/default.nix b/pkgs/development/python-modules/ete3/default.nix
index 282a0546431f..b16679376a53 100644
--- a/pkgs/development/python-modules/ete3/default.nix
+++ b/pkgs/development/python-modules/ete3/default.nix
@@ -8,34 +8,42 @@
   lxml,
   withXmlSupport ? false,
   pyqt5,
+  setuptools,
+  legacy-cgi,
 }:
 
 buildPythonPackage rec {
   pname = "ete3";
   version = "3.1.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-BqO3+o7ZAYewdqjbvlsbYqzulCAdPG6CL1X0SWAe9vI=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   doCheck = false; # Tests are (i) not 3.x compatible, (ii) broken under 2.7
+
   pythonImportsCheck = [ "ete3" ];
 
-  propagatedBuildInputs =
+  dependencies =
     [
       six
       numpy
+      legacy-cgi
     ]
     ++ lib.optional withTreeVisualization pyqt5
     ++ lib.optional withXmlSupport lxml;
 
-  meta = with lib; {
+  meta = {
     description = "Python framework for the analysis and visualization of trees";
     mainProgram = "ete3";
     homepage = "http://etetoolkit.org/";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ delehef ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ delehef ];
   };
 }
