From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! catboost: 1.2.7 -> 1.2.8
Date: Wed, 16 Apr 2025 00:46:01 +0000
Message-ID: <399028.patch.148fe0ce570c@nixpkgs.nixlore.dev>
In-Reply-To: <399028@nixpkgs.nixlore.dev>
References: <399028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399028/commits/148fe0ce570ce07d6160bc8ad878d4f2235c7823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/catboost/default.nix       | 30 ++++++++++++++-----
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
index d0fc77b70038..f669863960ba 100644
--- a/pkgs/development/python-modules/catboost/default.nix
+++ b/pkgs/development/python-modules/catboost/default.nix
@@ -5,6 +5,10 @@
   python,
 
   # build-system
+  cmake,
+  conan,
+  cython,
+  jupyterlab,
   setuptools,
 
   # dependencies
@@ -28,10 +32,24 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/catboost/python-package";
 
+  postPatch = ''
+    substituteInPlace pyproject.toml setup.py \
+      --replace-fail "conan ~= 2.4.1" conan \
+      --replace-fail "cython ~= 3.0.10" cython \
+      --replace-fail "jupyterlab (>=3.0.6, <3.6.0)" jupyterlab
+  '';
+
   build-system = [
+    cmake
+    conan
+    cython
+    jupyterlab
+    numpy
     setuptools
   ];
 
+  dontUseCmakeConfigure = true;
+
   dependencies = [
     graphviz
     matplotlib
@@ -42,14 +60,10 @@ buildPythonPackage rec {
     six
   ];
 
-  buildPhase = ''
-    runHook preBuild
-
-    # these arguments must set after bdist_wheel
-    ${python.pythonOnBuildForHost.interpreter} setup.py bdist_wheel --no-widget --prebuilt-extensions-build-root-dir=${lib.getDev catboost}
-
-    runHook postBuild
-  '';
+  pypaBuildFlags = [
+    "-C--no-widget"
+    "-C--prebuilt-extensions-build-root-dir=${lib.getDev catboost}"
+  ];
 
   # setup a test is difficult
   doCheck = false;
