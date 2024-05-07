From: "Andrew Morgan" <andrew@amorgan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] mealie: use pydantic_2
Date: Tue, 07 May 2024 00:14:13 +0000
Message-ID: <309671.patch.202a10076015@nixpkgs.nixlore.dev>
In-Reply-To: <309671@nixpkgs.nixlore.dev>
References: <309671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309671/commits/202a10076015e72d63a2439e886278d27f567f1c
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In mealie v1.3.0, the dependency on pydantic was bumped from v1 to v2:
https://github.com/mealie-recipes/mealie/pull/3134

Thus the workaround for using pydantic v1 can be removed.
---
 pkgs/by-name/me/mealie/package.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index c04ddc99ddf4..5a9b67b1e7f2 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -19,12 +19,7 @@ let
 
   frontend = callPackage (import ./mealie-frontend.nix src version) { };
 
-  pythonpkgs = python3Packages.override {
-    overrides = self: super: {
-      pydantic = python3Packages.pydantic_1;
-    };
-  };
-  python = pythonpkgs.python;
+  python = python3Packages.python;
 
   crfpp = stdenv.mkDerivation {
     pname = "mealie-crfpp";
@@ -37,14 +32,14 @@ let
     };
   };
 
-in pythonpkgs.buildPythonPackage rec {
+in python3Packages.buildPythonPackage rec {
   pname = "mealie";
   inherit version src;
   pyproject = true;
 
   nativeBuildInputs = [
-    pythonpkgs.poetry-core
-    pythonpkgs.pythonRelaxDepsHook
+    python3Packages.poetry-core
+    python3Packages.pythonRelaxDepsHook
     makeWrapper
   ];
 
@@ -53,7 +48,7 @@ in pythonpkgs.buildPythonPackage rec {
   doCheck = false;
   pythonRelaxDeps = true;
 
-  propagatedBuildInputs = with pythonpkgs; [
+  propagatedBuildInputs = with python3Packages; [
     aiofiles
     alembic
     aniso8601
@@ -94,7 +89,7 @@ in pythonpkgs.buildPythonPackage rec {
 
   postInstall = let
     start_script = writeShellScript "start-mealie" ''
-      ${lib.getExe pythonpkgs.gunicorn} "$@" -k uvicorn.workers.UvicornWorker mealie.app:app;
+      ${lib.getExe python3Packages.gunicorn} "$@" -k uvicorn.workers.UvicornWorker mealie.app:app;
     '';
     init_db = writeShellScript "init-mealie-db" ''
       ${python.interpreter} $OUT/${python.sitePackages}/mealie/scripts/install_model.py
