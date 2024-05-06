From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.execnb: refactor
Date: Mon, 06 May 2024 09:14:15 +0000
Message-ID: <309513.patch.65a2b84e4c3d@nixpkgs.nixlore.dev>
In-Reply-To: <309513@nixpkgs.nixlore.dev>
References: <309513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309513/commits/65a2b84e4c3df0d6292b6760ecbd1f1256d85a35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/execnb/default.nix         | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/execnb/default.nix b/pkgs/development/python-modules/execnb/default.nix
index 8d6f094c9300..ef4d3669b0d7 100644
--- a/pkgs/development/python-modules/execnb/default.nix
+++ b/pkgs/development/python-modules/execnb/default.nix
@@ -1,29 +1,41 @@
 { lib
 , buildPythonPackage
-, fetchPypi
 , fastcore
-, traitlets
+, fetchPypi
 , ipython
 , pythonOlder
+, setuptools
+, traitlets
 }:
 
 buildPythonPackage rec {
   pname = "execnb";
   version = "0.1.6";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-KJ2XEHqFY0SxbAiVPWBFO0cyC0EWgGDso8wt7lBLTgU=";
+    hash = "sha256-KJ2XEHqFY0SxbAiVPWBFO0cyC0EWgGDso8wt7lBLTgU=";
   };
 
-  propagatedBuildInputs = [ fastcore traitlets ipython ];
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    fastcore
+    ipython
+    traitlets
+  ];
 
   # no real tests
   doCheck = false;
-  pythonImportsCheck = [ "execnb" ];
+
+  pythonImportsCheck = [
+    "execnb"
+  ];
 
   meta = with lib; {
     description = "Execute a jupyter notebook, fast, without needing jupyter";
