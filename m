From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.localstack-ext: fix build and refactor
Date: Sun, 10 Nov 2024 10:29:58 +0000
Message-ID: <354962.patch.54394a0c0b71@nixpkgs.nixlore.dev>
In-Reply-To: <354962@nixpkgs.nixlore.dev>
References: <354962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354962/commits/54394a0c0b713f74e13603613027ea76a4ad91bd
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/localstack-ext/default.nix | 39 ++++++++++---------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/localstack-ext/default.nix b/pkgs/development/python-modules/localstack-ext/default.nix
index 5f1174763f1a..35dcd72230f2 100644
--- a/pkgs/development/python-modules/localstack-ext/default.nix
+++ b/pkgs/development/python-modules/localstack-ext/default.nix
@@ -2,13 +2,17 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
+  setuptools-scm,
   dill,
   dnslib,
   dnspython,
   plux,
   pyaes,
+  pyotp,
   python-jose,
   requests,
+  python-dateutil,
   tabulate,
 
   # Sensitive downstream dependencies
@@ -18,7 +22,7 @@
 buildPythonPackage rec {
   pname = "localstack-ext";
   version = "3.7.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "localstack_ext";
@@ -26,32 +30,31 @@ buildPythonPackage rec {
     hash = "sha256-gd+HyZnezgtKrSKJOYtxUZHTPMrrpKWQHGvaIs9FyVs=";
   };
 
-  postPatch = ''
-    # Avoid circular dependency
-    sed -i '/localstack>=/d' setup.cfg
-
-    # Pip is unable to resolve attr logic, so it will emit version as 0.0.0
-    substituteInPlace setup.cfg \
-      --replace "version = attr: localstack_ext.__version__" "version = ${version}"
-    cat setup.cfg
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-    substituteInPlace setup.cfg \
-      --replace "dill==0.3.2" "dill~=0.3.0" \
-      --replace "requests>=2.20.0,<2.26" "requests~=2.20"
-  '';
+  pythonRemoveDeps = [
+    # Avoid circular dependency
+    "localstack"
+    "build"
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     dill
     dnslib
     dnspython
     plux
     pyaes
+    pyotp
     python-jose
     requests
     tabulate
-  ];
+    python-dateutil
+  ] ++ python-jose.optional-dependencies.cryptography;
 
-  pythonImportsCheck = [ "localstack_ext" ];
+  pythonImportsCheck = [ "localstack" ];
 
   # No tests in repo
   doCheck = false;
@@ -60,10 +63,10 @@ buildPythonPackage rec {
     inherit localstack;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Extensions for LocalStack";
     homepage = "https://github.com/localstack/localstack";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
     maintainers = [ ];
   };
 }
