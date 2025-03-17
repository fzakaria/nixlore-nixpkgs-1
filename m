From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.eigenpy: clean
Date: Mon, 17 Mar 2025 18:28:04 +0000
Message-ID: <390728.patch.5c3fcb8e2f17@nixpkgs.nixlore.dev>
In-Reply-To: <390728@nixpkgs.nixlore.dev>
References: <390728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390728/commits/5c3fcb8e2f17c91db617c57655c2708f6c7c88c4
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eigenpy/default.nix        | 25 ++++++++++++++-----
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/eigenpy/default.nix b/pkgs/development/python-modules/eigenpy/default.nix
index 181d89e03864..a3fe5601dfdd 100644
--- a/pkgs/development/python-modules/eigenpy/default.nix
+++ b/pkgs/development/python-modules/eigenpy/default.nix
@@ -15,12 +15,16 @@
   # propagatedBuildInputs
   eigen,
   numpy,
+
+  # nativeCheckInputs
+  ctestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "eigenpy";
   version = "3.13.0";
   pyproject = false; # Built with cmake
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "stack-of-tasks";
@@ -30,15 +34,15 @@ buildPythonPackage (finalAttrs: {
   };
 
   outputs = [
+    "out"
     "dev"
     "doc"
-    "out"
   ];
 
   cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
-    "-DINSTALL_DOCUMENTATION=ON"
-    "-DBUILD_TESTING=ON"
-    "-DBUILD_TESTING_SCIPY=ON"
+    (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doInstallCheck)
+    (lib.cmakeBool "BUILD_TESTING_SCIPY" finalAttrs.finalPackage.doInstallCheck)
   ];
 
   # Fontconfig error: Cannot load default config file: No such file: (null)
@@ -58,12 +62,21 @@ buildPythonPackage (finalAttrs: {
     numpy
   ];
 
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
+
   preInstallCheck = ''
-    make test
+    ctestCheckHook
   '';
 
   pythonImportsCheck = [ "eigenpy" ];
 
+  postFixup = ''
+    moveToOutput share/ament_index "$dev"
+    moveToOutput share/eigenpy "$dev"
+  '';
+
   meta = {
     description = "Bindings between Numpy and Eigen using Boost.Python";
     homepage = "https://github.com/stack-of-tasks/eigenpy";
@@ -73,6 +86,6 @@ buildPythonPackage (finalAttrs: {
       nim65s
       wegank
     ];
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 })
