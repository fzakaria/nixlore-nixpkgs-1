From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytools: 2025.1.2 -> 2025.1.5
Date: Fri, 09 May 2025 03:56:58 +0000
Message-ID: <405469.patch.ce220fe0fee9@nixpkgs.nixlore.dev>
In-Reply-To: <405469@nixpkgs.nixlore.dev>
References: <405469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405469/commits/ce220fe0fee927b77f1ef03c66e9b3bb5c9cd759
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/firedrake/default.nix | 5 +++--
 pkgs/development/python-modules/pyopencl/default.nix  | 2 +-
 pkgs/development/python-modules/pytools/default.nix   | 8 ++++----
 3 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/firedrake/default.nix b/pkgs/development/python-modules/firedrake/default.nix
index 6fa7ef63a24a..d790c3315725 100644
--- a/pkgs/development/python-modules/firedrake/default.nix
+++ b/pkgs/development/python-modules/firedrake/default.nix
@@ -140,8 +140,9 @@ buildPythonPackage rec {
       # required by script spydump
       matplotlib
     ]
-    ++ pytools.optional-dependencies.siphash
-    ++ lib.optional stdenv.hostPlatform.isDarwin islpy;
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      islpy
+    ];
 
   postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
     install_name_tool -add_rpath ${libsupermesh}/${python.sitePackages}/libsupermesh/lib \
diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index ce5a284b3017..65a6d25973ba 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -67,7 +67,7 @@ buildPythonPackage rec {
     mako
     pytestCheckHook
     writableTmpDirAsHomeHook
-  ] ++ pytools.optional-dependencies.siphash;
+  ];
 
   env = {
     CL_INC_DIR = "${opencl-headers}/include";
diff --git a/pkgs/development/python-modules/pytools/default.nix b/pkgs/development/python-modules/pytools/default.nix
index 625cb55badbd..8fc38098f3e5 100644
--- a/pkgs/development/python-modules/pytools/default.nix
+++ b/pkgs/development/python-modules/pytools/default.nix
@@ -13,31 +13,31 @@
 
 buildPythonPackage rec {
   pname = "pytools";
-  version = "2025.1.2";
+  version = "2025.1.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wA25T92aljmJlzLL+RvLKReGdRzJA4CwfXOBgspQ8rE=";
+    hash = "sha256-im+YrLBc6UGRu+j4WnPz7J7Ut2PBxpoHgQWeGgF8YeU=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
     platformdirs
+    siphash24
     typing-extensions
   ];
 
   optional-dependencies = {
     numpy = [ numpy ];
-    siphash = [ siphash24 ];
   };
 
   nativeCheckInputs = [
     pytestCheckHook
-  ] ++ optional-dependencies.siphash;
+  ];
 
   pythonImportsCheck = [
     "pytools"
