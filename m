From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sphinx: propagate `defusedxml` into outputs
Date: Sat, 04 May 2024 21:44:30 +0000
Message-ID: <309120.patch.0c77c8f8a28f@nixpkgs.nixlore.dev>
In-Reply-To: <309120@nixpkgs.nixlore.dev>
References: <309120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309120/commits/0c77c8f8a28fb3d09fb9bcbc7a0cb853529e3ab7
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `ablog` test fails as
https://hydra.nixos.org/build/258315531:

    ImportError: Error importing plugin "sphinx.testing.fixtures": No module named 'defusedxml'
---
 pkgs/development/python-modules/sphinx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index c9f83af0aee6..211593edd40e 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -10,6 +10,7 @@
 # propagatedBuildInputs
 , babel
 , alabaster
+, defusedxml
 , docutils
 , imagesize
 , importlib-metadata
@@ -27,7 +28,6 @@
 , sphinxcontrib-websupport
 
 # check phase
-, defusedxml
 , filelock
 , html5lib
 , pytestCheckHook
@@ -61,6 +61,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     alabaster
     babel
+    defusedxml
     docutils
     imagesize
     jinja2
@@ -83,7 +84,6 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
-    defusedxml
     filelock
     html5lib
     pytestCheckHook
