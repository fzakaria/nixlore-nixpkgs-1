From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.pynitrokey: 0.8.5 -> 0.9.0
Date: Sun, 13 Jul 2025 12:10:52 +0000
Message-ID: <424816.patch.7df3e2e7cd04@nixpkgs.nixlore.dev>
In-Reply-To: <424816@nixpkgs.nixlore.dev>
References: <424816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424816/commits/7df3e2e7cd040fc1e83d1d036e4596d36258d3ec
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Nitrokey/pynitrokey/releases/tag/v0.9.0
---
 .../python-modules/pynitrokey/default.nix          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pynitrokey/default.nix b/pkgs/development/python-modules/pynitrokey/default.nix
index 1586313a8823..c2e95aa4f44c 100644
--- a/pkgs/development/python-modules/pynitrokey/default.nix
+++ b/pkgs/development/python-modules/pynitrokey/default.nix
@@ -1,10 +1,11 @@
 {
   lib,
   buildPythonPackage,
+  pythonOlder,
   fetchPypi,
   installShellFiles,
   libnitrokey,
-  flit-core,
+  poetry-core,
   certifi,
   cffi,
   click,
@@ -30,7 +31,7 @@
 
 let
   pname = "pynitrokey";
-  version = "0.8.5";
+  version = "0.9.0";
   mainProgram = "nitropy";
 in
 
@@ -40,12 +41,14 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-mPhH4IdpKKA9d8sJOGMWpGerzki5qZHFHe4u4ao2RgE=";
+    hash = "sha256-sRyJuyBSJdl+8DJKvhXsy1i8OzHRA7OtNn3KCM+dxuc=";
   };
 
+  disabled = pythonOlder "3.10";
+
   nativeBuildInputs = [ installShellFiles ];
 
-  build-system = [ flit-core ];
+  build-system = [ poetry-core ];
 
   dependencies = [
     certifi
@@ -73,9 +76,6 @@ buildPythonPackage {
 
   pythonRelaxDeps = true;
 
-  # pythonRelaxDepsHook runs in postBuild so cannot be used
-  pypaBuildFlags = [ "--skip-dependency-check" ];
-
   # libnitrokey is not propagated to users of the pynitrokey Python package.
   # It is only usable from the wrapped bin/nitropy
   makeWrapperArgs = [ "--set LIBNK_PATH ${lib.makeLibraryPath [ libnitrokey ]}" ];
