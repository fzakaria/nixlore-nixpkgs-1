From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.nocturne: unstable-2022-10-15 -> 0-unstable-2024-06-19
Date: Sun, 09 Mar 2025 18:54:39 +0000
Message-ID: <388504.patch.6227dcc011c8@nixpkgs.nixlore.dev>
In-Reply-To: <388504@nixpkgs.nixlore.dev>
References: <388504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388504/commits/6227dcc011c81c679a6ddcd78fe4d62e314453ec
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nocturne/default.nix       | 37 +++++++++++--------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/nocturne/default.nix b/pkgs/development/python-modules/nocturne/default.nix
index 2d105972419e..3c4ac1f6e830 100644
--- a/pkgs/development/python-modules/nocturne/default.nix
+++ b/pkgs/development/python-modules/nocturne/default.nix
@@ -1,27 +1,28 @@
 {
+  lib,
   buildPythonPackage,
-  cmake,
   fetchFromGitHub,
-  gtest,
-  hydra-core,
-  lib,
   nlohmann_json,
   pybind11,
-  pyvirtualdisplay,
-  sfml,
   replaceVars,
+  gtest,
+  setuptools,
+  cmake,
+  sfml,
+  hydra-core,
+  pyvirtualdisplay,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "nocturne";
-  version = "unstable-2022-10-15";
-  format = "setuptools";
+  version = "0-unstable-2024-06-19";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "facebookresearch";
-    repo = pname;
-    rev = "ae0a4e361457caf6b7e397675cc86f46161405ed";
-    hash = "sha256-pFVbl4m7qX1mJgleNabRboS9klDDsbzUa4PYL5+Jupc=";
+    repo = "nocturne";
+    rev = "6d1e0f329f7acbed01c934842b269333540af6d2";
+    hash = "sha256-Ufhvc+IZUrn8i6Fmu6o81LPjY1Jo0vzsso+eLbI1F2s=";
   };
 
   # Simulate the git submodules but with nixpkgs dependencies
@@ -37,13 +38,17 @@ buildPythonPackage rec {
     })
   ];
 
+  build-system = [
+    setuptools
+  ];
+
   nativeBuildInputs = [ cmake ];
   dontUseCmakeConfigure = true;
 
   buildInputs = [ sfml ];
 
   # hydra-core and pyvirtualdisplay are not declared as dependences but they are requirements
-  propagatedBuildInputs = [
+  dependencies = [
     hydra-core
     pyvirtualdisplay
   ];
@@ -53,10 +58,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "nocturne" ];
 
-  meta = with lib; {
+  meta = {
     description = "Data-driven, fast driving simulator for multi-agent coordination under partial observability";
     homepage = "https://github.com/facebookresearch/nocturne";
-    license = licenses.mit;
-    maintainers = with maintainers; [ samuela ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ samuela ];
   };
 }
