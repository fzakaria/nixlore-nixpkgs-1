From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jsonslicer: modernize
Date: Wed, 31 Jul 2024 20:51:46 +0000
Message-ID: <331376.patch.5030a3d7a254@nixpkgs.nixlore.dev>
In-Reply-To: <331376@nixpkgs.nixlore.dev>
References: <331376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331376/commits/5030a3d7a254014f5e03245da4eb179bd154680e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/jsonslicer/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonslicer/default.nix b/pkgs/development/python-modules/jsonslicer/default.nix
index da6f546f2c42..a56c80da2c28 100644
--- a/pkgs/development/python-modules/jsonslicer/default.nix
+++ b/pkgs/development/python-modules/jsonslicer/default.nix
@@ -2,6 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
+  setuptools,
   pkg-config,
   yajl,
 }:
@@ -9,7 +11,7 @@
 buildPythonPackage rec {
   pname = "jsonslicer";
   version = "0.1.7";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AMDmi3";
@@ -18,10 +20,15 @@ buildPythonPackage rec {
     hash = "sha256-uKIe/nJLCTe8WFIMB7+g3c0Yv3addgZEKYaBI6EpBSY=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  build-system = [
+    setuptools
+    pkg-config
+  ];
 
   buildInputs = [ yajl ];
 
+  passthru.updateScript = gitUpdater { };
+
   meta = with lib; {
     description = "Stream JSON parser for Python";
     homepage = "https://github.com/AMDmi3/jsonslicer";
