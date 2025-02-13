From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nocturne: unstable-2022-10-15 -> unstable-2024-06-19
Date: Thu, 13 Feb 2025 21:43:19 +0000
Message-ID: <381868.patch.8fc2e1d5df99@nixpkgs.nixlore.dev>
In-Reply-To: <381868@nixpkgs.nixlore.dev>
References: <381868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381868/commits/8fc2e1d5df991f4fb5338f75ceaac5bd88b46e85
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nocturne/default.nix       | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/nocturne/default.nix b/pkgs/development/python-modules/nocturne/default.nix
index 0934e6fd2535..4eb941731016 100644
--- a/pkgs/development/python-modules/nocturne/default.nix
+++ b/pkgs/development/python-modules/nocturne/default.nix
@@ -10,18 +10,18 @@
   pyvirtualdisplay,
   sfml,
   substituteAll,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "nocturne";
-  version = "unstable-2022-10-15";
-  format = "setuptools";
+  version = "unstable-2024-06-19";
 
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
@@ -38,13 +38,16 @@ buildPythonPackage rec {
     })
   ];
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [ cmake ];
+
   dontUseCmakeConfigure = true;
 
   buildInputs = [ sfml ];
 
   # hydra-core and pyvirtualdisplay are not declared as dependences but they are requirements
-  propagatedBuildInputs = [
+  dependencies = [
     hydra-core
     pyvirtualdisplay
   ];
@@ -54,10 +57,10 @@ buildPythonPackage rec {
 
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
