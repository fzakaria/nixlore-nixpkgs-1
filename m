From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] omniorb: build for multiple python versions
Date: Sat, 06 Apr 2024 15:56:04 +0000
Message-ID: <302139.patch.53990ebb546c@nixpkgs.nixlore.dev>
In-Reply-To: <302139@nixpkgs.nixlore.dev>
References: <302139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302139/commits/53990ebb546c844fb9d5abadd34c756a92e9c276
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/omniorbpy/default.nix            | 13 ++++++-------
 pkgs/top-level/python-packages.nix                  |  4 +++-
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/omniorbpy/default.nix b/pkgs/development/python-modules/omniorbpy/default.nix
index 84f8d46ce441..d7c1203b1851 100644
--- a/pkgs/development/python-modules/omniorbpy/default.nix
+++ b/pkgs/development/python-modules/omniorbpy/default.nix
@@ -2,9 +2,8 @@
   lib,
   buildPythonPackage,
   fetchurl,
-  omniorb,
   pkg-config,
-  python3,
+  python3Packages,
 }:
 
 buildPythonPackage rec {
@@ -24,18 +23,18 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  propagatedBuildInputs = [ omniorb ];
+  propagatedBuildInputs = [ python3Packages.omniorb ];
 
   configureFlags = [
-    "--with-omniorb=${omniorb}"
+    "--with-omniorb=${python3Packages.omniorb}"
     "PYTHON_PREFIX=$out"
-    "PYTHON=${lib.getExe python3}"
+    "PYTHON=${python3Packages.python.interpreter}"
   ];
 
   # Transform omniidl_be into a PEP420 namespace
   postInstall = ''
-    rm $out/${python3.sitePackages}/omniidl_be/__init__.py
-    rm $out/${python3.sitePackages}/omniidl_be/__pycache__/__init__.*.pyc
+    rm $out/${python3Packages.python.sitePackages}/omniidl_be/__init__.py
+    rm $out/${python3Packages.python.sitePackages}/omniidl_be/__pycache__/__init__.*.pyc
   '';
 
   # Ensure both python & cxx backends are available
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 83a265f3aae7..dd24b5cb7f2c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8951,7 +8951,9 @@ self: super: with self; {
 
   omnilogic = callPackage ../development/python-modules/omnilogic { };
 
-  omniorbpy = callPackage ../development/python-modules/omniorbpy { };
+  omniorb = toPythonModule (pkgs.omniorb.override { python3 = self.python; });
+
+  omniorbpy = callPackage ../development/python-modules/omniorbpy { python3Packages = self; };
 
   omorfi = callPackage ../development/python-modules/omorfi { };
 
