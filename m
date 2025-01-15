From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.typer: 0.12.5 -> 0.15.1
Date: Wed, 15 Jan 2025 10:31:04 +0000
Message-ID: <374010.patch.dfddec2a3c62@nixpkgs.nixlore.dev>
In-Reply-To: <374010@nixpkgs.nixlore.dev>
References: <374010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374010/commits/dfddec2a3c62e16b3b647216d51649d45f020fe0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tiangolo/typer/releases/tag/0.15.1

Co-Authored-By: Martin Weinelt <hexa@darmstadt.ccc.de>
---
 pkgs/development/python-modules/typer/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index dae031fe710e..f9384b1fee22 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -7,7 +7,6 @@
   fetchPypi,
   pdm-backend,
   procps,
-  pytest-sugar,
   pytest-xdist,
   pytestCheckHook,
   pythonOlder,
@@ -18,19 +17,19 @@
 
 buildPythonPackage rec {
   pname = "typer";
-  version = "0.12.5";
-  format = "pyproject";
+  version = "0.15.1";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-9ZLwib7cyOwbl0El1khRApw7GvFF8ErKZNaUEPDJtyI=";
+    hash = "sha256-oFiMCn+mihl4oGmBhld3j4ar5v9epqv0cvlAoIv+Two=";
   };
 
-  nativeBuildInputs = [ pdm-backend ];
+  build-system = [ pdm-backend ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     click
     typing-extensions
     # Build includes the standard optional by default
@@ -47,7 +46,6 @@ buildPythonPackage rec {
   nativeCheckInputs =
     [
       coverage # execs coverage in tests
-      pytest-sugar
       pytest-xdist
       pytestCheckHook
     ]
