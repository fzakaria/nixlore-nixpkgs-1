From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.pyexcel-xls: migrate to pynose, pep517 builder
Date: Tue, 09 Jul 2024 12:16:49 +0000
Message-ID: <325825.patch.f98470468578@nixpkgs.nixlore.dev>
In-Reply-To: <325825@nixpkgs.nixlore.dev>
References: <325825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325825/commits/f98470468578a72a6bb5e57655565ef89fb68a6e
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyexcel-xls/default.nix        | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyexcel-xls/default.nix b/pkgs/development/python-modules/pyexcel-xls/default.nix
index 5ff87b2390eb..4e4b8319f37e 100644
--- a/pkgs/development/python-modules/pyexcel-xls/default.nix
+++ b/pkgs/development/python-modules/pyexcel-xls/default.nix
@@ -5,21 +5,24 @@
   pyexcel-io,
   xlrd,
   xlwt,
-  nose,
+  pynose,
   pyexcel,
   mock,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyexcel-xls";
   version = "0.7.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "5ec606ef8667aafbb0c3fbd8242a7c23bf175ee7c10b08f70799b84fb2db84cb";
   };
 
+  build-system = [ setuptools ];
+
   propagatedBuildInputs = [
     pyexcel-io
     xlrd
@@ -27,7 +30,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    nose
+    pynose
     pyexcel
     mock
   ];
@@ -36,7 +39,11 @@ buildPythonPackage rec {
     substituteInPlace setup.py --replace "xlrd<2" "xlrd<3"
   '';
 
-  checkPhase = "nosetests --exclude test_issue_151";
+  checkPhase = ''
+    runHook preCheck
+    nosetests --exclude test_issue_151
+    runHook postCheck
+  '';
 
   meta = {
     description = "Wrapper library to read, manipulate and write data in xls using xlrd and xlwt";
