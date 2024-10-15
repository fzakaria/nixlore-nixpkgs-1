From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] setconf: get rid of rec
Date: Tue, 15 Oct 2024 00:04:37 +0000
Message-ID: <348648.patch.4e51211fdfee@nixpkgs.nixlore.dev>
In-Reply-To: <348648@nixpkgs.nixlore.dev>
References: <348648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348648/commits/4e51211fdfee11e815e793c043a3b38edcab2666
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/setconf/default.nix | 46 ++++++++++++++++-------------
 1 file changed, 25 insertions(+), 21 deletions(-)

diff --git a/pkgs/tools/misc/setconf/default.nix b/pkgs/tools/misc/setconf/default.nix
index 320ae683c5cb..fb6aeefd84ae 100644
--- a/pkgs/tools/misc/setconf/default.nix
+++ b/pkgs/tools/misc/setconf/default.nix
@@ -1,28 +1,32 @@
-{ lib
-, python3Packages
-, fetchFromGitHub
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
 }:
 
-python3Packages.buildPythonApplication rec {
-  pname = "setconf";
-  version = "0.7.7";
+let
+  self = python3Packages.buildPythonApplication {
+    pname = "setconf";
+    version = "0.7.7";
 
-  src = fetchFromGitHub {
-    owner = "xyproto";
-    repo = "setconf";
-    rev = version;
-    hash = "sha256-HYZdDtDlGrT3zssDdMW3559hhC+cPy8qkmM8d9zEa1A=";
-  };
+    src = fetchFromGitHub {
+      owner = "xyproto";
+      repo = "setconf";
+      rev = self.version;
+      hash = "sha256-HYZdDtDlGrT3zssDdMW3559hhC+cPy8qkmM8d9zEa1A=";
+    };
 
-  build-system = with python3Packages; [ setuptools ];
+    build-system = with python3Packages; [ setuptools ];
 
-  pyproject = true;
+    pyproject = true;
 
-  meta = {
-    homepage = "https://github.com/xyproto/setconf";
-    description = "Small utility for changing settings in configuration textfiles";
-    changelog = "https://github.com/xyproto/setconf/releases/tag/${version}";
-    mainProgram = "setconf";
-    maintainers = with lib.maintainers; [ AndersonTorres ];
+    meta = {
+      homepage = "https://github.com/xyproto/setconf";
+      description = "Small utility for changing settings in configuration textfiles";
+      changelog = "https://github.com/xyproto/setconf/releases/tag/${self.src.rev}";
+      mainProgram = "setconf";
+      maintainers = with lib.maintainers; [ AndersonTorres ];
+    };
   };
-}
+in
+self
