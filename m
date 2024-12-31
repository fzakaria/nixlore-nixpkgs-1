From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python312Packages.isodate: 0.6.1 -> 0.7.2
Date: Tue, 31 Dec 2024 14:09:32 +0000
Message-ID: <369680.patch.ed0818973867@nixpkgs.nixlore.dev>
In-Reply-To: <369680@nixpkgs.nixlore.dev>
References: <369680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369680/commits/ed0818973867f0870d1bbf71289fb8675b7d981d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gweis/isodate/blob/0.7.2/CHANGES.txt
---
 .../python-modules/isodate/default.nix        | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/isodate/default.nix b/pkgs/development/python-modules/isodate/default.nix
index e48cdcc0e861..8a5517cd705a 100644
--- a/pkgs/development/python-modules/isodate/default.nix
+++ b/pkgs/development/python-modules/isodate/default.nix
@@ -2,32 +2,32 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  unittestCheckHook,
-  six,
+  setuptools,
+  setuptools-scm,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "isodate";
-  version = "0.6.1";
-  format = "setuptools";
+  version = "0.7.2";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "SMWIHefosKDWSMsCTIBi3ITnuEDtgehkx2FP08Envek=";
+    hash = "sha256-TNGqD0PKdvSmxsApKoX0CzXsLkPjFbWfBubTIXGpU+Y=";
   };
 
-  propagatedBuildInputs = [ six ];
-
-  nativeCheckInputs = [ unittestCheckHook ];
-
-  unittestFlagsArray = [
-    "-s"
-    "src/isodate/tests"
+  build-system = [
+    setuptools
+    setuptools-scm
   ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   meta = with lib; {
+    changelog = "https://github.com/gweis/isodate/blob/${version}/CHANGES.txt";
     description = "ISO 8601 date/time parser";
-    homepage = "http://cheeseshop.python.org/pypi/isodate";
+    homepage = "https://github.com/gweis/isodate/";
     license = licenses.bsd0;
   };
 }
