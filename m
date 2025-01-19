From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3Packages.sqlobject: 3.11.0 -> 3.12.0
Date: Sun, 19 Jan 2025 20:24:33 +0000
Message-ID: <375144.patch.7b40c0dbc168@nixpkgs.nixlore.dev>
In-Reply-To: <375144@nixpkgs.nixlore.dev>
References: <375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375144/commits/7b40c0dbc168dcf3b4c531de758a55f7a17d243d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sqlobject/sqlobject/blob/3.12.0/docs/News.rst
---
 .../python-modules/sqlobject/default.nix      | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/sqlobject/default.nix b/pkgs/development/python-modules/sqlobject/default.nix
index 75eccd5268eb..b8cfeb2a2b54 100644
--- a/pkgs/development/python-modules/sqlobject/default.nix
+++ b/pkgs/development/python-modules/sqlobject/default.nix
@@ -1,8 +1,9 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pytestCheckHook,
+  setuptools,
   formencode,
   pastedeploy,
   paste,
@@ -12,18 +13,21 @@
 
 buildPythonPackage rec {
   pname = "sqlobject";
-  version = "3.11.0";
-  format = "setuptools";
+  version = "3.12.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    pname = "SQLObject";
-    inherit version;
-    hash = "sha256-QrGyrM6e1cxCtF4GxoivXU/Gj2H8VnG7EFcgimLfdng=";
+  src = fetchFromGitHub {
+    owner = "sqlobject";
+    repo = "sqlobject";
+    tag = version;
+    hash = "sha256-fxENuVTmp/EcDAdVqQWdtqtEW1mI+dfaImgWzGAaWfQ=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     formencode
     paste
     pastedeploy
