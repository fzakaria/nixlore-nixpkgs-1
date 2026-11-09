From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] apache-airflow: clean up packaging and fix enabledProviders CLI symlink
Date: Mon, 09 Nov 2026 22:47:47 +0000
Message-ID: <585749.patch.10de43d435dc@nixpkgs.nixlore.dev>
In-Reply-To: <585749@nixpkgs.nixlore.dev>
References: <585749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585749/commits/10de43d435dccee5b402109874d482d836fc02cf
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/by-name/ap/apache-airflow/package.nix    | 15 ++---
 .../ap/apache-airflow/python-package.nix      | 62 ++++---------------
 2 files changed, 15 insertions(+), 62 deletions(-)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index 4d840f43eedd..d715c4137ef0 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -1,7 +1,4 @@
 {
-  fetchFromGitHub,
-  fetchpatch,
-  fetchPypi,
   python3,
 
   # Extra airflow providers to enable
@@ -9,17 +6,13 @@
 }:
 
 let
-  python = python3.override {
-    self = python;
-    packageOverrides = pySelf: pySuper: {
-      apache-airflow = pySelf.callPackage ./python-package.nix { inherit enabledProviders; };
-    };
+  apache-airflow = python3.pkgs.callPackage ./python-package.nix {
+    inherit enabledProviders;
   };
 in
 # See note in ./python-package.nix for
 # instructions on manually testing the web UI
-with python.pkgs;
-(toPythonApplication apache-airflow).overrideAttrs (previousAttrs: {
+(python3.pkgs.toPythonApplication apache-airflow).overrideAttrs (previousAttrs: {
   # Provide access to airflow's modified python package set
   # for the cases where external scripts need to import
   # airflow modules, though *caveat emptor* because many of
@@ -27,6 +20,6 @@ with python.pkgs;
   # not work at all due to the unexpected version overrides
   # here.
   passthru = (previousAttrs.passthru or { }) // {
-    pythonPackages = python.pkgs;
+    pythonPackages = python3.pkgs;
   };
 })
diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index ed1286f0cfc2..3c215c238b59 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -34,7 +34,6 @@
   gitpython,
   greenback,
   hatchling,
-  httpx,
   httpx2,
   importlib-metadata,
   isoduration,
@@ -66,15 +65,11 @@
   python-slugify,
   pyyaml,
   requests,
-  retryhttp,
   rich,
   rich-argparse,
-  rich-click,
   setproctitle,
   smmap,
   sqlalchemy,
-  sqlalchemy-jsonfield,
-  sqlalchemy-utils,
   starlette,
   structlog,
   svcs,
@@ -85,7 +80,6 @@
   tomlkit,
   trove-classifiers,
   truststore,
-  types-requests,
   typing-extensions,
   universal-pathlib,
   uuid6,
@@ -176,6 +170,11 @@ buildPythonPackage (
 
     providers = import ./providers.nix;
 
+    relaxBuildDeps = ''
+      # relax build-system dependencies
+      sed -i -E 's/"(flit_core|gitdb|GitPython|hatchling|packaging|pathspec|pluggy|smmap|tomlkit|trove-classifiers)==[^"]+"/"\1"/' pyproject.toml
+    '';
+
     buildProvider =
       provider:
       buildPythonPackage {
@@ -190,16 +189,7 @@ buildPythonPackage (
         inherit src;
         sourceRoot = "${src.name}/providers/${lib.replaceStrings [ "_" ] [ "/" ] provider}";
 
-        postPatch = ''
-          # relax dependencies
-          sed -i -E 's/"flit_core==[^"]+"/"flit_core"/' pyproject.toml
-          sed -i -E 's/"hatchling==[^"]+"/"hatchling"/' pyproject.toml
-          sed -i -E 's/"packaging==[^"]+"/"packaging"/' pyproject.toml
-          sed -i -E 's/"pathspec==[^"]+"/"pathspec"/' pyproject.toml
-          sed -i -E 's/"pluggy==[^"]+"/"pluggy"/' pyproject.toml
-          sed -i -E 's/"tomlkit==[^"]+"/"tomlkit"/' pyproject.toml
-          sed -i -E 's/"trove-classifiers==[^"]+"/"trove-classifiers"/' pyproject.toml
-        '';
+        postPatch = relaxBuildDeps;
 
         build-system = [
           flit-core
@@ -231,13 +221,7 @@ buildPythonPackage (
         # resolve cyclic dependency
         sed -i -E 's/"apache-airflow-core[^"]+",//' pyproject.toml
 
-        # relax dependencies
-        sed -i -E 's/"hatchling==[^"]+"/"hatchling"/' pyproject.toml
-        sed -i -E 's/"packaging==[^"]+"/"packaging"/' pyproject.toml
-        sed -i -E 's/"pathspec==[^"]+"/"pathspec"/' pyproject.toml
-        sed -i -E 's/"pluggy==[^"]+"/"pluggy"/' pyproject.toml
-        sed -i -E 's/"tomlkit==[^"]+"/"tomlkit"/' pyproject.toml
-        sed -i -E 's/"trove-classifiers==[^"]+"/"trove-classifiers"/' pyproject.toml
+        ${relaxBuildDeps}
 
         # task-sdk needs config.yml from core subpackage
         mkdir -p src/airflow/config_templates
@@ -297,15 +281,7 @@ buildPythonPackage (
         # remove cyclic dependency
         sed -i -E 's/"apache-airflow-task-sdk[^"]+",//' pyproject.toml
 
-        # relax dependencies
-        sed -i -E 's/"hatchling==[^"]+"/"hatchling"/' pyproject.toml
-        sed -i -E 's/"packaging==[^"]+"/"packaging"/' pyproject.toml
-        sed -i -E 's/"GitPython==[^"]+"/"GitPython"/' pyproject.toml
-        sed -i -E 's/"pathspec==[^"]+"/"pathspec"/' pyproject.toml
-        sed -i -E 's/"pluggy==[^"]+"/"pluggy"/' pyproject.toml
-        sed -i -E 's/"smmap==[^"]+"/"smmap"/' pyproject.toml
-        sed -i -E 's/"tomlkit==[^"]+"/"tomlkit"/' pyproject.toml
-        sed -i -E 's/"trove-classifiers==[^"]+"/"trove-classifiers"/' pyproject.toml
+        ${relaxBuildDeps}
 
         # Copy built UI assets
         cp -r ${airflowUi}/share/airflow/ui/dist src/airflow/ui/
@@ -373,11 +349,8 @@ buildPythonPackage (
         requests
         rich
         rich-argparse
-        rich-click
         setproctitle
         sqlalchemy
-        sqlalchemy-jsonfield
-        sqlalchemy-utils
         starlette
         structlog
         svcs
@@ -411,27 +384,15 @@ buildPythonPackage (
 
     pyproject = true;
 
-    postPatch = ''
-      # relax dependencies
-      sed -i -E 's/"hatchling==[^"]+"/"hatchling"/' pyproject.toml
-      sed -i -E 's/"packaging==[^"]+"/"packaging"/' pyproject.toml
-      sed -i -E 's/"pathspec==[^"]+"/"pathspec"/' pyproject.toml
-      sed -i -E 's/"pluggy==[^"]+"/"pluggy"/' pyproject.toml
-      sed -i -E 's/"tomlkit==[^"]+"/"tomlkit"/' pyproject.toml
-      sed -i -E 's/"trove-classifiers==[^"]+"/"trove-classifiers"/' pyproject.toml
-    '';
+    postPatch = relaxBuildDeps;
 
     nativeBuildInputs = [ writableTmpDirAsHomeHook ];
 
     build-system = [
-      gitdb
-      gitpython
       hatchling
       packaging
       pathspec
       pluggy
-      smmap
-      tomli
       tomlkit
       trove-classifiers
     ];
@@ -443,9 +404,8 @@ buildPythonPackage (
     ++ (map buildProvider enabledProviders);
 
     postInstall = ''
-      # Create a symlink to the airflow-core package
-      mkdir -p $out/bin
-      ln -s ${airflowCore}/bin/airflow $out/bin/airflow
+      # Symlink airflow CLI to the main wrapped application
+      ln -s apache-airflow $out/bin/airflow
     '';
 
     installCheckPhase = ''
