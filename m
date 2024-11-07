From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.orange-canvas-core: 0.2.2 -> 0.2.4
Date: Thu, 07 Nov 2024 17:43:08 +0000
Message-ID: <354279.patch.68c16d0971ec@nixpkgs.nixlore.dev>
In-Reply-To: <354279@nixpkgs.nixlore.dev>
References: <354279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354279/commits/68c16d0971ec625161b324d1df403360ebb7a171
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../python-modules/orange-canvas-core/default.nix        | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/orange-canvas-core/default.nix b/pkgs/development/python-modules/orange-canvas-core/default.nix
index 3db1f35784bd..a3d103ee77bd 100644
--- a/pkgs/development/python-modules/orange-canvas-core/default.nix
+++ b/pkgs/development/python-modules/orange-canvas-core/default.nix
@@ -16,6 +16,7 @@
   lockfile,
   numpy,
   pip,
+  trubar,
   qasync,
   requests-cache,
   typing-extensions,
@@ -26,18 +27,19 @@
   pytestCheckHook,
 
   stdenv,
+  gitUpdater,
 }:
 
 buildPythonPackage rec {
   pname = "orange-canvas-core";
-  version = "0.2.2";
+  version = "0.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "biolab";
     repo = "orange-canvas-core";
     rev = "refs/tags/${version}";
-    hash = "sha256-Jp3vCQmRdkFADStVkbCFPiCBqpbI0a4JiJ8qs60rpqw=";
+    hash = "sha256-tLFWOXsAhqxFV0wdlAKestO/F/rDtdFnKDd0FXPeNpg=";
   };
 
   build-system = [ setuptools ];
@@ -55,6 +57,7 @@ buildPythonPackage rec {
     qasync
     requests-cache
     typing-extensions
+    trubar
   ];
 
   pythonImportsCheck = [ "orangecanvas" ];
@@ -85,6 +88,8 @@ buildPythonPackage rec {
     "test_widgettoolgrid"
   ];
 
+  passthru.updateScript = gitUpdater { };
+
   disabledTestPaths = [ "orangecanvas/canvas/items/tests/test_graphicstextitem.py" ];
 
   meta = {
