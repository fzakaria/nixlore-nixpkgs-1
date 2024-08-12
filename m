From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/29] python311Packages.karton-classifier: modernize
Date: Mon, 12 Aug 2024 00:50:02 +0000
Message-ID: <334019.patch.35db852051d2@nixpkgs.nixlore.dev>
In-Reply-To: <334019@nixpkgs.nixlore.dev>
References: <334019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334019/commits/35db852051d2d4808002055bfb586368872879b3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../karton-classifier/default.nix             | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/karton-classifier/default.nix b/pkgs/development/python-modules/karton-classifier/default.nix
index 21bd3f5679d8..8e98ab9d1d2b 100644
--- a/pkgs/development/python-modules/karton-classifier/default.nix
+++ b/pkgs/development/python-modules/karton-classifier/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   chardet,
   fetchFromGitHub,
+  setuptools,
   karton-core,
   pytestCheckHook,
   python-magic,
@@ -12,18 +13,25 @@
 buildPythonPackage rec {
   pname = "karton-classifier";
   version = "2.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
-    repo = pname;
+    repo = "karton-classifier";
     rev = "refs/tags/v${version}";
     hash = "sha256-DH8I4Lbbs2TVMvYlvh/P2I/7O4+VechP2JDDVHNsTSg=";
   };
 
-  propagatedBuildInputs = [
+  pythonRelaxDeps = [
+    "chardet"
+    "python-magic"
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     chardet
     karton-core
     python-magic
@@ -31,12 +39,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "chardet==3.0.4" "chardet" \
-      --replace "python-magic==0.4.18" "python-magic"
-  '';
-
   pythonImportsCheck = [ "karton.classifier" ];
 
   disabledTests = [
