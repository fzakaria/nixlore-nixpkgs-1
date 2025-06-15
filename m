From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] python312Packages.bqplot: 0.12.43 -> 0.12.45
Date: Sun, 15 Jun 2025 06:07:06 +0000
Message-ID: <416876.patch.1d7cc74b9fd2@nixpkgs.nixlore.dev>
In-Reply-To: <416876@nixpkgs.nixlore.dev>
References: <416876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416876/commits/1d7cc74b9fd23ea69eaad420efc9b6dd7843d913
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bqplot/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/bqplot/default.nix b/pkgs/development/python-modules/bqplot/default.nix
index cd8495a818e6..09e8ba7da7a0 100644
--- a/pkgs/development/python-modules/bqplot/default.nix
+++ b/pkgs/development/python-modules/bqplot/default.nix
@@ -15,14 +15,12 @@
 
 buildPythonPackage rec {
   pname = "bqplot";
-  version = "0.12.43";
-
-  format = "pyproject";
-  disabled = pythonOlder "3.6";
+  version = "0.12.45";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8rRp0fA99PUYc8sEBqJLVs30qDX8WqlWB3b8Y2uLNEk=";
+    hash = "sha256-7eAOn999kuQ8wtG5aRx9oXa2IW/dGHyOkvGde+rKXio=";
   };
 
   # upstream seems in flux for 0.13 release. they seem to want to migrate from
@@ -33,12 +31,12 @@ buildPythonPackage rec {
       --replace "jupyterlab~=" "jupyterlab>="
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     jupyter-packaging
     jupyterlab
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     bqscales
     ipywidgets
     numpy
