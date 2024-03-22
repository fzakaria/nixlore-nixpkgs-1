From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.awkward: relax awkward-cpp dependency
Date: Fri, 22 Mar 2024 03:34:30 +0000
Message-ID: <297935.patch.4ab91a8eeb7f@nixpkgs.nixlore.dev>
In-Reply-To: <297935@nixpkgs.nixlore.dev>
References: <297935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297935/commits/4ab91a8eeb7f1cdec83a45bbb6593ef36601810a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awkward/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
index a093cb5d8e40..bc59444e69be 100644
--- a/pkgs/development/python-modules/awkward/default.nix
+++ b/pkgs/development/python-modules/awkward/default.nix
@@ -20,6 +20,7 @@
 , pyarrow
 , pytest-xdist
 , pytestCheckHook
+, pythonRelaxDepsHook
 }:
 
 buildPythonPackage rec {
@@ -39,6 +40,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     hatch-fancy-pypi-readme
     hatchling
+    pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = [
@@ -53,6 +55,8 @@ buildPythonPackage rec {
     importlib-metadata
   ];
 
+  pythonRelaxDeps = [ "awkward-cpp" ];
+
   dontUseCmakeConfigure = true;
 
   pythonImportsCheck = [ "awkward" ];
