From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pyexcel-ods: migrate to pynose, pep517 builder
Date: Tue, 09 Jul 2024 12:16:50 +0000
Message-ID: <325825.patch.1da011c7862b@nixpkgs.nixlore.dev>
In-Reply-To: <325825@nixpkgs.nixlore.dev>
References: <325825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325825/commits/1da011c7862b2515bda36cb89e29b9c0905c14dd
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyexcel-ods/default.nix        | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyexcel-ods/default.nix b/pkgs/development/python-modules/pyexcel-ods/default.nix
index 646bd2e8adc7..b016e9ff19f4 100644
--- a/pkgs/development/python-modules/pyexcel-ods/default.nix
+++ b/pkgs/development/python-modules/pyexcel-ods/default.nix
@@ -4,35 +4,42 @@
   fetchPypi,
   pyexcel-io,
   odfpy,
-  nose,
+  pynose,
   pyexcel,
   pyexcel-xls,
   psutil,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyexcel-ods";
   version = "0.6.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "f61b56515fd4ccd4687f0a112422f74ce8535247ad2da49db90038d7e3ed397c";
   };
 
+  build-system = [ setuptools ];
+
   propagatedBuildInputs = [
     pyexcel-io
     odfpy
   ];
 
   nativeCheckInputs = [
-    nose
+    pynose
     pyexcel
     pyexcel-xls
     psutil
   ];
 
-  checkPhase = "nosetests";
+  checkPhase = ''
+    runHook preCheck
+    nosetests
+    runHook postCheck
+  '';
 
   meta = {
     description = "Plug-in to pyexcel providing the capbility to read, manipulate and write data in ods formats using odfpy";
