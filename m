From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gaphor: 2.27.0 -> 3.0.0
Date: Wed, 05 Mar 2025 10:43:09 +0000
Message-ID: <387263.patch.303cfeaae11e@nixpkgs.nixlore.dev>
In-Reply-To: <387263@nixpkgs.nixlore.dev>
References: <387263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387263/commits/303cfeaae11e88c84ad26ba9ed2cdfd109e47202
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gaphor/gaphor/releases/tag/3.0.0
---
 pkgs/tools/misc/gaphor/default.nix | 32 +++++++++++++++++-------------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
index c19cb78cecf7..5d49d0e6a4f6 100644
--- a/pkgs/tools/misc/gaphor/default.nix
+++ b/pkgs/tools/misc/gaphor/default.nix
@@ -30,15 +30,18 @@
 
 buildPythonApplication rec {
   pname = "gaphor";
-  version = "2.27.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-MsbEeOop6Osq2Hn6CkorsXt8/bTY//QHW/uCl0FEUN4=";
+    hash = "sha256-I5n0XeZLQw4qje6gwh2aMu5Zo5tuXgESHhkR0xegaYM=";
   };
 
-  pythonRelaxDeps = [ "defusedxml" ];
+  pythonRelaxDeps = [
+    "defusedxml"
+    "gaphas"
+  ];
 
   nativeBuildInputs = [
     copyDesktopItems
@@ -55,18 +58,18 @@ buildPythonApplication rec {
   build-system = [ poetry-core ];
 
   dependencies = [
-    pycairo
-    pygobject3
-    gaphas
-    generic
-    tinycss2
     babel
-    jedi
     better-exceptions
-    pydot
-    pillow
     defusedxml
     dulwich
+    gaphas
+    generic
+    jedi
+    pillow
+    pycairo
+    pydot
+    pygobject3
+    tinycss2
   ];
 
   desktopItems = [
@@ -98,11 +101,12 @@ buildPythonApplication rec {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Simple modeling tool written in Python";
-    maintainers = [ ] ++ lib.teams.gnome-circle.members;
     homepage = "https://github.com/gaphor/gaphor";
-    license = licenses.asl20;
+    changelog = "https://github.com/gaphor/gaphor/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = [ ] ++ lib.teams.gnome-circle.members;
     platforms = lib.platforms.linux;
   };
 }
