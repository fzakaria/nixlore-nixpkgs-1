From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use pypa/build to build setuptools projects
Date: Fri, 03 Nov 2023 18:15:21 +0000
Message-ID: <265291.patch.fd275809f8a6@nixpkgs.nixlore.dev>
In-Reply-To: <265291@nixpkgs.nixlore.dev>
References: <265291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265291/commits/fd275809f8a6e30a745ba94af4dd20b57c437428
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experimental. This WILL break things that have both a pyproject.toml and a setup.py.
---
 .../interpreters/python/mk-python-derivation.nix     | 12 ++++++------
 .../python-modules/buildcatrust/default.nix          |  5 +++++
 pkgs/tools/typesetting/asciidoc/default.nix          |  1 +
 3 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index fbacf6bb2337..a98d1183b1a1 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -116,11 +116,13 @@ let
       else
         "other"
     else if format != null then
-      format
+      if format == "setuptools" then
+        lib.warn "[${attrs.pname}] format = setuptools is deprecated" "pyproject"
+      else format
     else
-      "setuptools";
+      "pyproject";
 
-  withDistOutput = lib.elem format' ["pyproject" "setuptools" "wheel"];
+  withDistOutput = lib.elem format' ["pyproject" "wheel"];
 
   name_ = name;
 
@@ -218,8 +220,6 @@ let
       pythonRemoveBinBytecodeHook
     ] ++ lib.optionals (lib.hasSuffix "zip" (attrs.src.name or "")) [
       unzip
-    ] ++ lib.optionals (format' == "setuptools") [
-      setuptoolsBuildHook
     ] ++ lib.optionals (format' == "pyproject") [(
       if isBootstrapPackage then
         pypaBuildHook.override {
@@ -266,7 +266,7 @@ let
     doCheck = false;
     doInstallCheck = attrs.doCheck or true;
     nativeInstallCheckInputs = [
-    ] ++ lib.optionals (format' == "setuptools") [
+    ] ++ lib.optionals (format == "setuptools") [
       # Longer-term we should get rid of this and require
       # users of this function to set the `installCheckPhase` or
       # pass in a hook that sets it.
diff --git a/pkgs/development/python-modules/buildcatrust/default.nix b/pkgs/development/python-modules/buildcatrust/default.nix
index b875185ed2ff..b44c7bd99982 100644
--- a/pkgs/development/python-modules/buildcatrust/default.nix
+++ b/pkgs/development/python-modules/buildcatrust/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, flit-core
 , pytestCheckHook
 }:
 
@@ -13,6 +14,10 @@ buildPythonPackage rec {
     sha256 = "sha256:0s0m0fy943dakw9cbd40h46qmrhhgrcp292kppyb34m6y27sbagy";
   };
 
+  nativeBuildInputs = [
+    flit-core
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
index 5e80158d9057..943d01bb5821 100644
--- a/pkgs/tools/typesetting/asciidoc/default.nix
+++ b/pkgs/tools/typesetting/asciidoc/default.nix
@@ -128,6 +128,7 @@ in python3.pkgs.buildPythonApplication rec {
   nativeBuildInputs = [
     autoreconfHook
     installShellFiles
+    python3.pkgs.setuptools
     unzip
   ];
 
