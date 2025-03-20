From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.camelot: cleanup
Date: Thu, 20 Mar 2025 21:30:26 +0000
Message-ID: <391671.patch.0f592ee750ed@nixpkgs.nixlore.dev>
In-Reply-To: <391671@nixpkgs.nixlore.dev>
References: <391671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391671/commits/0f592ee750ed441ab4ac81d38e25d49de3ac99b4
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Alphabetize params and inputs
- Prefer high-level Python drv attrs
---
 .../python-modules/camelot/default.nix        | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/camelot/default.nix b/pkgs/development/python-modules/camelot/default.nix
index 70f34d44fea4..8da55eb71540 100644
--- a/pkgs/development/python-modules/camelot/default.nix
+++ b/pkgs/development/python-modules/camelot/default.nix
@@ -1,17 +1,17 @@
 {
-  lib,
   buildPythonPackage,
   chardet,
-  openpyxl,
   charset-normalizer,
+  click,
   fetchPypi,
+  lib,
+  opencv4,
+  openpyxl,
   pandas,
-  tabulate,
-  click,
   pdfminer-six,
   pypdf,
-  opencv4,
   setuptools,
+  tabulate,
 }:
 
 buildPythonPackage rec {
@@ -26,16 +26,18 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools ];
 
-  propagatedBuildInputs = [
-    charset-normalizer
+  build-system = [ setuptools ];
+
+  dependencies = [
     chardet
-    pandas
-    tabulate
+    charset-normalizer
     click
-    pdfminer-six
+    opencv4
     openpyxl
+    pandas
+    pdfminer-six
     pypdf
-    opencv4
+    tabulate
   ];
 
   doCheck = false;
