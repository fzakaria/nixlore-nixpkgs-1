From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] omniorbpy: clean buildPythonPackage use
Date: Sat, 06 Apr 2024 15:56:05 +0000
Message-ID: <302139.patch.6c90ccde69b0@nixpkgs.nixlore.dev>
In-Reply-To: <302139@nixpkgs.nixlore.dev>
References: <302139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302139/commits/6c90ccde69b0adbd8c50ecb922606c258e72b549
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/omniorbpy/default.nix            | 13 +++++++------
 pkgs/top-level/python-packages.nix                  |  2 +-
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/omniorbpy/default.nix b/pkgs/development/python-modules/omniorbpy/default.nix
index d7c1203b1851..a7f77c1462a6 100644
--- a/pkgs/development/python-modules/omniorbpy/default.nix
+++ b/pkgs/development/python-modules/omniorbpy/default.nix
@@ -3,7 +3,8 @@
   buildPythonPackage,
   fetchurl,
   pkg-config,
-  python3Packages,
+  python,
+  omniorb
 }:
 
 buildPythonPackage rec {
@@ -23,18 +24,18 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  propagatedBuildInputs = [ python3Packages.omniorb ];
+  propagatedBuildInputs = [ omniorb ];
 
   configureFlags = [
-    "--with-omniorb=${python3Packages.omniorb}"
+    "--with-omniorb=${omniorb}"
     "PYTHON_PREFIX=$out"
-    "PYTHON=${python3Packages.python.interpreter}"
+    "PYTHON=${python.interpreter}"
   ];
 
   # Transform omniidl_be into a PEP420 namespace
   postInstall = ''
-    rm $out/${python3Packages.python.sitePackages}/omniidl_be/__init__.py
-    rm $out/${python3Packages.python.sitePackages}/omniidl_be/__pycache__/__init__.*.pyc
+    rm $out/${python.sitePackages}/omniidl_be/__init__.py
+    rm $out/${python.sitePackages}/omniidl_be/__pycache__/__init__.*.pyc
   '';
 
   # Ensure both python & cxx backends are available
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd24b5cb7f2c..f63a59e3692b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8953,7 +8953,7 @@ self: super: with self; {
 
   omniorb = toPythonModule (pkgs.omniorb.override { python3 = self.python; });
 
-  omniorbpy = callPackage ../development/python-modules/omniorbpy { python3Packages = self; };
+  omniorbpy = callPackage ../development/python-modules/omniorbpy { };
 
   omorfi = callPackage ../development/python-modules/omorfi { };
 
