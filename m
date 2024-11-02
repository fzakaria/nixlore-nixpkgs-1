From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.wadllib: refactor
Date: Sat, 02 Nov 2024 14:56:01 +0000
Message-ID: <353143.patch.fb643493e810@nixpkgs.nixlore.dev>
In-Reply-To: <353143@nixpkgs.nixlore.dev>
References: <353143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353143/commits/fb643493e8104164e27ba85a46ad704d4e770ecc
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wadllib/default.nix          | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/wadllib/default.nix b/pkgs/development/python-modules/wadllib/default.nix
index b22fa5615c97..f5bbaddb6c34 100644
--- a/pkgs/development/python-modules/wadllib/default.nix
+++ b/pkgs/development/python-modules/wadllib/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  isPy3k,
   setuptools,
   lazr-uri,
 }:
@@ -10,24 +9,28 @@
 buildPythonPackage rec {
   pname = "wadllib";
   version = "2.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-HtuvI+T6NP6nDJs4C6oqE5sQhq5InrzMxLO2X8lzdCc=";
+    hash = "sha256-HtuvI+T6NP6nDJs4C6oqE5sQhq5InrzMxLO2X8lzdCc=";
   };
 
-  propagatedBuildInputs = [
-    setuptools
+  build-system = [ setuptools ];
+
+  dependencies = [
     lazr-uri
   ];
 
-  doCheck = isPy3k;
+  pythonImportsCheck = [ "wadllib" ];
+
+  # pypi tarball has no tests
+  doCheck = false;
 
   meta = with lib; {
     description = "Navigate HTTP resources using WADL files as guides";
     homepage = "https://launchpad.net/wadllib";
-    license = licenses.lgpl3;
+    license = licenses.lgpl3Only;
     maintainers = [ ];
   };
 }
