From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python312Packages.pybtex: reorder inputs and arguments modernly
Date: Tue, 08 Jul 2025 12:41:57 +0000
Message-ID: <423464.patch.b92e4ee231c8@nixpkgs.nixlore.dev>
In-Reply-To: <423464@nixpkgs.nixlore.dev>
References: <423464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423464/commits/b92e4ee231c8bf26815a043a203b7246890e6459
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybtex/default.nix         | 30 ++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pybtex/default.nix b/pkgs/development/python-modules/pybtex/default.nix
index c38171cc48ec..998b9ff606bf 100644
--- a/pkgs/development/python-modules/pybtex/default.nix
+++ b/pkgs/development/python-modules/pybtex/default.nix
@@ -2,29 +2,37 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   latexcodec,
   pyyaml,
-  setuptools,
 }:
 
 buildPythonPackage rec {
-  version = "0.24.0";
-  format = "setuptools";
   pname = "pybtex";
+  version = "0.24.0";
+  pyproject = true;
 
-  doCheck = false;
-  pythonImportsCheck = [ "pybtex" ];
+  src = fetchPypi {
+    inherit version pname;
+    sha256 = "818eae35b61733e5c007c3fcd2cfb75ed1bc8b4173c1f70b56cc4c0802d34755";
+  };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     latexcodec
     pyyaml
-    setuptools
   ];
 
-  src = fetchPypi {
-    inherit version pname;
-    sha256 = "818eae35b61733e5c007c3fcd2cfb75ed1bc8b4173c1f70b56cc4c0802d34755";
-  };
+  pythonImportsCheck = [ "pybtex" ];
+
+  doCheck = false;
 
   meta = {
     homepage = "https://pybtex.org/";
