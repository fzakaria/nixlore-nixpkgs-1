From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aioazuredevops: fix pythonImportsCheck
Date: Sat, 13 Jul 2024 06:52:07 +0000
Message-ID: <326739.patch.76446bce3d2c@nixpkgs.nixlore.dev>
In-Reply-To: <326739@nixpkgs.nixlore.dev>
References: <326739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326739/commits/76446bce3d2c3c94a7ec6fefe890369391fa2915
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove superfluous comments
---
 .../python-modules/aioazuredevops/default.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/aioazuredevops/default.nix b/pkgs/development/python-modules/aioazuredevops/default.nix
index 48687293d434..f6624883f8b6 100644
--- a/pkgs/development/python-modules/aioazuredevops/default.nix
+++ b/pkgs/development/python-modules/aioazuredevops/default.nix
@@ -1,22 +1,16 @@
 {
   lib,
+  aiohttp,
+  aioresponses,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  aiohttp,
   incremental,
-
-  # tests
-  aioresponses,
   pytest-aiohttp,
   pytest-asyncio,
   pytest-socket,
   pytestCheckHook,
+  pythonOlder,
+  setuptools,
   syrupy,
 }:
 
@@ -54,16 +48,15 @@ buildPythonPackage rec {
   ];
 
   pythonImportsCheck = [
-    "aioazuredevops.client"
-    "aioazuredevops.core"
+    "aioazuredevops"
   ];
 
   meta = with lib; {
     changelog = "https://github.com/timmo001/aioazuredevops/releases/tag/${version}";
     description = "Get data from the Azure DevOps API";
-    mainProgram = "aioazuredevops";
     homepage = "https://github.com/timmo001/aioazuredevops";
     license = licenses.mit;
     maintainers = with maintainers; [ dotlambda ];
+    mainProgram = "aioazuredevops";
   };
 }
