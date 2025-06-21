From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.furl: modernize
Date: Sat, 21 Jun 2025 00:50:27 +0000
Message-ID: <418591.patch.bbca52fd9960@nixpkgs.nixlore.dev>
In-Reply-To: <418591@nixpkgs.nixlore.dev>
References: <418591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418591/commits/bbca52fd9960a8f776ed664720f7a92977cf029e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/furl/default.nix           | 29 ++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/furl/default.nix b/pkgs/development/python-modules/furl/default.nix
index b61b51976e1a..9d136aa97c10 100644
--- a/pkgs/development/python-modules/furl/default.nix
+++ b/pkgs/development/python-modules/furl/default.nix
@@ -1,38 +1,40 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pythonAtLeast,
-  flake8,
+  fetchFromGitHub,
   orderedmultidict,
   pytestCheckHook,
+  setuptools,
   six,
 }:
 
 buildPythonPackage rec {
   pname = "furl";
   version = "2.1.4";
-  format = "setuptools";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-h3ZXUBJmySkmlzn7X1mAU0pBq9a7q8s2fBNtHTsqYBU=";
+  src = fetchFromGitHub {
+    owner = "gruns";
+    repo = "furl";
+    tag = "v${version}";
+    hash = "sha256-NRkOJlluZjscM4ZhxHoXIzV2A0+mrkaw7rcxfklGCHs=";
   };
 
   # With python 3.11.4, invalid IPv6 address does throw ValueError
   # https://github.com/gruns/furl/issues/164#issuecomment-1595637359
   postPatch = ''
     substituteInPlace tests/test_furl.py \
-      --replace '[0:0:0:0:0:0:0:1:1:1:1:1:1:1:1:9999999999999]' '[2001:db8::9999]'
+      --replace-fail '[0:0:0:0:0:0:0:1:1:1:1:1:1:1:1:9999999999999]' '[2001:db8::9999]'
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     orderedmultidict
     six
   ];
 
   nativeCheckInputs = [
-    flake8
     pytestCheckHook
   ];
 
@@ -44,10 +46,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "furl" ];
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/gruns/furl/releases/tag/${src.tag}";
     description = "Python library that makes parsing and manipulating URLs easy";
     homepage = "https://github.com/gruns/furl";
-    license = licenses.unlicense;
-    maintainers = with maintainers; [ vanzef ];
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ vanzef ];
   };
 }
