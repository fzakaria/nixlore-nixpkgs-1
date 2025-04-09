From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.thinc: fix build; modernize; remove old darwin crust
Date: Wed, 09 Apr 2025 20:41:29 +0000
Message-ID: <397480.patch.4a65cee26702@nixpkgs.nixlore.dev>
In-Reply-To: <397480@nixpkgs.nixlore.dev>
References: <397480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397480/commits/4a65cee26702188cbe0ce8517690b6bba8018449
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 .../python-modules/thinc/default.nix          | 33 +++++--------------
 pkgs/top-level/python-packages.nix            |  9 +----
 2 files changed, 9 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
index 9a0dc5b0e047..4816698ed0bb 100644
--- a/pkgs/development/python-modules/thinc/default.nix
+++ b/pkgs/development/python-modules/thinc/default.nix
@@ -1,14 +1,10 @@
 {
   lib,
-  stdenv,
-  Accelerate,
+  blas,
   blis,
   buildPythonPackage,
   catalogue,
   confection,
-  CoreFoundation,
-  CoreGraphics,
-  CoreVideo,
   cymem,
   cython_0,
   fetchPypi,
@@ -19,10 +15,8 @@
   preshed,
   pydantic,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
   srsly,
-  typing-extensions,
   wasabi,
 }:
 
@@ -31,22 +25,14 @@ buildPythonPackage rec {
   version = "9.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-IfrimG13d6bwULkEbcnqsRhS8cmpl9zJAy8+zCJ4Sko=";
   };
 
   postPatch = ''
-    # As per https://github.com/explosion/thinc/releases/tag/release-v8.3.0 no
-    # code changes were required for NumPy 2.0. Thus Thinc should be compatible
-    # with NumPy 1.0 and 2.0.
     substituteInPlace pyproject.toml setup.cfg \
-      --replace-fail "blis>=1.0.0,<1.1.0" blis \
-      --replace-fail "numpy>=2.0.0,<2.1.0" numpy
-    substituteInPlace setup.cfg \
-      --replace-fail "numpy>=2.0.1,<2.1.0" numpy
+      --replace-fail "blis>=1.0.0,<1.1.0" blis
   '';
 
   build-system = [
@@ -59,11 +45,8 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    Accelerate
-    CoreFoundation
-    CoreGraphics
-    CoreVideo
+  buildInputs = [
+    blas
   ];
 
   dependencies = [
@@ -77,7 +60,7 @@ buildPythonPackage rec {
     pydantic
     srsly
     wasabi
-  ] ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
+  ];
 
   nativeCheckInputs = [
     hypothesis
@@ -93,11 +76,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "thinc" ];
 
-  meta = with lib; {
+  meta = {
     description = "Library for NLP machine learning";
     homepage = "https://github.com/explosion/thinc";
     changelog = "https://github.com/explosion/thinc/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ aborsu ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aborsu ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85fd9c41a306..7c298b007059 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17139,14 +17139,7 @@ self: super: with self; {
 
   thespian = callPackage ../development/python-modules/thespian { };
 
-  thinc = callPackage ../development/python-modules/thinc {
-    inherit (pkgs.darwin.apple_sdk.frameworks)
-      Accelerate
-      CoreFoundation
-      CoreGraphics
-      CoreVideo
-      ;
-  };
+  thinc = callPackage ../development/python-modules/thinc { };
 
   thinqconnect = callPackage ../development/python-modules/thinqconnect { };
 
