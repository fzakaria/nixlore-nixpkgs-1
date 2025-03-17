From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pinocchio: add cppad / cppadcodegen support
Date: Mon, 17 Mar 2025 18:28:07 +0000
Message-ID: <390728.patch.c368455e3935@nixpkgs.nixlore.dev>
In-Reply-To: <390728@nixpkgs.nixlore.dev>
References: <390728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390728/commits/c368455e3935f8cb1945f339444f573603edc130
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinocchio/package.nix         | 36 +++++++++++++++++--
 .../python-modules/pinocchio/default.nix      | 14 +++++++-
 2 files changed, 46 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pinocchio/package.nix b/pkgs/by-name/pi/pinocchio/package.nix
index b8bb584e7b1b..fd92bce59d75 100644
--- a/pkgs/by-name/pi/pinocchio/package.nix
+++ b/pkgs/by-name/pi/pinocchio/package.nix
@@ -13,6 +13,8 @@
   casadi,
   coal,
   console-bridge,
+  cppad,
+  cppadcodegen,
   eigen,
   urdfdom,
 
@@ -22,10 +24,14 @@
   # checkInputs = [
   example-robot-data,
 
+  autodiffSupport ? true,
   casadiSupport ? true,
+  codegenSupport ? true,
   collisionSupport ? true,
 }:
 
+assert codegenSupport -> autodiffSupport;
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "pinocchio";
   version = "4.1.0";
@@ -45,9 +51,20 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # silence matplotlib warning
     export MPLCONFIGDIR=$(mktemp -d)
+
+    # error: invalid use of incomplete type 'struct Eigen::internal::traits<double>'
+    # ref. https://github.com/stack-of-tasks/pinocchio/pull/2880
+    substituteInPlace unittest/cppad/basic.cpp \
+      --replace-fail \
+        "ad_Y = ad_X.array().min(Scalar(0.));" \
+        "ad_Y = ad_X.array().min(CppAD::AD<double>(0.));" \
+      --replace-fail \
+        "ad_Y = ad_X.array().max(Scalar(0.));" \
+        "ad_Y = ad_X.array().max(CppAD::AD<double>(0.));"
   '';
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
 
@@ -62,8 +79,10 @@ stdenv.mkDerivation (finalAttrs: {
     eigen
     urdfdom
   ]
-  ++ lib.optionals collisionSupport [ coal ]
-  ++ lib.optionals casadiSupport [ casadi ];
+  ++ lib.optionals autodiffSupport [ cppad ]
+  ++ lib.optionals casadiSupport [ casadi ]
+  ++ lib.optionals codegenSupport [ cppadcodegen ]
+  ++ lib.optionals collisionSupport [ coal ];
 
   nativeCheckInputs = [
     ctestCheckHook
@@ -86,14 +105,25 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "BUILD_WITH_AUTODIFF_SUPPORT" autodiffSupport)
     (lib.cmakeBool "BUILD_WITH_CASADI_SUPPORT" casadiSupport)
+    (lib.cmakeBool "BUILD_WITH_CODEGEN_SUPPORT" codegenSupport)
     (lib.cmakeBool "BUILD_WITH_COLLISION_SUPPORT" collisionSupport)
     (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
   ];
 
   doCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    inherit
+      autodiffSupport
+      casadiSupport
+      codegenSupport
+      collisionSupport
+      ;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Fast and flexible implementation of Rigid Body Dynamics algorithms and their analytical derivatives";
diff --git a/pkgs/development/python-modules/pinocchio/default.nix b/pkgs/development/python-modules/pinocchio/default.nix
index 9044a4e3153b..4f0a842d9db7 100644
--- a/pkgs/development/python-modules/pinocchio/default.nix
+++ b/pkgs/development/python-modules/pinocchio/default.nix
@@ -10,12 +10,19 @@
   casadi,
   matplotlib,
   pybind11,
+  pycppad,
   python,
 
+  autodiffSupport ? true,
   buildStandalone ? true,
+  codegenSupport ? true,
 }:
+
+assert codegenSupport -> autodiffSupport;
+assert codegenSupport -> pycppad.codegenSupport;
+
 toPythonModule (
-  pinocchio.overrideAttrs (super: {
+  (pinocchio.override { inherit autodiffSupport codegenSupport; }).overrideAttrs (super: {
     pname = "py-${super.pname}";
 
     cmakeFlags = super.cmakeFlags ++ [
@@ -31,6 +38,7 @@ toPythonModule (
       casadi
       coal
     ]
+    ++ lib.optional autodiffSupport pycppad
     ++ super.propagatedBuildInputs
     ++ lib.optional buildStandalone pinocchio;
 
@@ -46,5 +54,9 @@ toPythonModule (
     pythonImportsCheck = [
       "pinocchio"
     ];
+
+    passthru = {
+      inherit buildStandalone;
+    };
   })
 )
