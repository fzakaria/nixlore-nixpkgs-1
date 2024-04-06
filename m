From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] omniorb: prefer python3Packages
Date: Sat, 06 Apr 2024 15:56:06 +0000
Message-ID: <302139.patch.42723c74956a@nixpkgs.nixlore.dev>
In-Reply-To: <302139@nixpkgs.nixlore.dev>
References: <302139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302139/commits/42723c74956a09737dee3442eba5dca8a85c0ba9
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/omniorb/default.nix | 12 ++++++------
 pkgs/top-level/python-packages.nix         |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/omniorb/default.nix b/pkgs/development/tools/omniorb/default.nix
index acc1dd1403dd..2406fa49a1c3 100644
--- a/pkgs/development/tools/omniorb/default.nix
+++ b/pkgs/development/tools/omniorb/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchurl
 , pkg-config
-, python3
+, python3Packages
 }:
 
 stdenv.mkDerivation rec {
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ python3 ];
+  buildInputs = [ python3Packages.python ];
 
   enableParallelBuilding = true;
   hardeningDisable = [ "format" ];
@@ -24,16 +24,16 @@ stdenv.mkDerivation rec {
   # Transform omniidl_be into a PEP420 namespace to allow other projects to define
   # their omniidl backends. Especially useful for omniorbpy, the python backend.
   postInstall = ''
-    rm $out/${python3.sitePackages}/omniidl_be/__init__.py
-    rm $out/${python3.sitePackages}/omniidl_be/__pycache__/__init__.*.pyc
+    rm $out/${python3Packages.python.sitePackages}/omniidl_be/__init__.py
+    rm $out/${python3Packages.python.sitePackages}/omniidl_be/__pycache__/__init__.*.pyc
   '';
 
   # Ensure postInstall didn't break cxx backend
   # Same as 'pythonImportsCheck = ["omniidl_be.cxx"];', but outside buildPythonPackage
   doInstallCheck = true;
   postInstallCheck = ''
-    export PYTHONPATH=$out/${python3.sitePackages}:$PYTHONPATH
-    ${lib.getExe python3} -c "import omniidl_be.cxx"
+    export PYTHONPATH=$out/${python3Packages.python.sitePackages}:$PYTHONPATH
+    ${python3Packages.python.interpreter} -c "import omniidl_be.cxx"
   '';
 
   meta = with lib; {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f63a59e3692b..ac994914f4f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8951,7 +8951,7 @@ self: super: with self; {
 
   omnilogic = callPackage ../development/python-modules/omnilogic { };
 
-  omniorb = toPythonModule (pkgs.omniorb.override { python3 = self.python; });
+  omniorb = toPythonModule (pkgs.omniorb.override { python3Packages = self; });
 
   omniorbpy = callPackage ../development/python-modules/omniorbpy { };
 
