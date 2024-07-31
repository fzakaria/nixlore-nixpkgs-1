From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyevtk: 1.2.0 -> 1.6.0; change upstream url
Date: Wed, 31 Jul 2024 19:48:48 +0000
Message-ID: <331360.patch.3e64d490f624@nixpkgs.nixlore.dev>
In-Reply-To: <331360@nixpkgs.nixlore.dev>
References: <331360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331360/commits/3e64d490f6245f1ac96e7ec0e381ed4b68fc5c3f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyevtk/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyevtk/default.nix b/pkgs/development/python-modules/pyevtk/default.nix
index 16081d1cc613..2164ffb9e118 100644
--- a/pkgs/development/python-modules/pyevtk/default.nix
+++ b/pkgs/development/python-modules/pyevtk/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
   setuptools,
   numpy,
   pytestCheckHook,
@@ -10,14 +10,13 @@
 
 buildPythonPackage rec {
   pname = "pyevtk";
-  version = "1.2.0";
+  version = "1.6.0";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "pyscience-projects";
-    repo = "pyevtk";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-HrodoVxjREZiutgRJ3ZUrART29+gAZfpR9f4A4SRh4Q=";
+  src = fetchPypi {
+    inherit pname version;
+
+    hash = "sha256-H2vnh2o6AFyCWIYVUdpP5+RP8aLn/yqT1txR3u39pfQ=";
   };
 
   postPatch = ''
@@ -38,7 +37,6 @@ buildPythonPackage rec {
   meta = {
     description = "Exports data to binary VTK files for visualization/analysis";
     homepage = "https://github.com/pyscience-projects/pyevtk";
-    changelog = "https://github.com/pyscience-projects/pyevtk/blob/${src.rev}/CHANGES.txt";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
