From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steamback: modernize
Date: Fri, 02 May 2025 17:12:58 +0000
Message-ID: <403683.patch.92b7a63b3afa@nixpkgs.nixlore.dev>
In-Reply-To: <403683@nixpkgs.nixlore.dev>
References: <403683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403683/commits/92b7a63b3afa2ab97fbd25bc545f48e53f60987e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/steamback/default.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/games/steamback/default.nix b/pkgs/tools/games/steamback/default.nix
index 6369d03760cc..05f77f0e65a6 100644
--- a/pkgs/tools/games/steamback/default.nix
+++ b/pkgs/tools/games/steamback/default.nix
@@ -23,7 +23,7 @@ buildPythonApplication rec {
     hash = "sha256-hvMPSxIfwwQqo80JCpYhcbVY4kXs5jWtjjafVSMrw6o=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools-scm
     wheel
   ];
@@ -33,7 +33,7 @@ buildPythonApplication rec {
     pillow
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     psutil
     async-tkinter-loop
     timeago
@@ -51,16 +51,23 @@ buildPythonApplication rec {
   checkPhase = ''
     runHook preCheck
 
-    $out/bin/${pname} --help
+    $out/bin/steamback --help
 
     runHook postCheck
   '';
 
-  meta = with lib; {
+  pythonImportsCheck = [
+    "steamback"
+    "steamback.gui"
+    "steamback.test"
+    "steamback.util"
+  ];
+
+  meta = {
     description = "Decky plugin to add versioned save-game snapshots to Steam-cloud enabled games";
     mainProgram = "steamback";
     homepage = "https://github.com/geeksville/steamback";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ AngryAnt ];
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ AngryAnt ];
   };
 }
