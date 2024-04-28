From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] edir: adopted by AndersonTorres
Date: Sun, 28 Apr 2024 03:25:29 +0000
Message-ID: <307387.patch.2ec8adeac850@nixpkgs.nixlore.dev>
In-Reply-To: <307387@nixpkgs.nixlore.dev>
References: <307387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307387/commits/2ec8adeac8502837c793b900ea96375f8bfa46de
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- get rid of rec
- use python3 instead of python3Packages
- no nested with
---
 pkgs/by-name/ed/edir/package.nix | 54 ++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ed/edir/package.nix b/pkgs/by-name/ed/edir/package.nix
index 3ca072e8a245..6eb25a7292bd 100644
--- a/pkgs/by-name/ed/edir/package.nix
+++ b/pkgs/by-name/ed/edir/package.nix
@@ -1,29 +1,37 @@
-{ lib, python3Packages, fetchPypi }:
+{
+  lib,
+  fetchPypi,
+  python3,
+}:
 
-python3Packages.buildPythonApplication rec {
-  pname = "edir";
-  version = "2.28";
-  format = "pyproject";
+let
+  python3Packages = python3.pkgs;
+  attrset = {
+    pname = "edir";
+    version = "2.28";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-tQomMXmqOFHxxWjs1fOzh61JIs7TI6MIXK3Y6Cs/MZA=";
-  };
+    src = fetchPypi {
+      inherit (attrset) pname version;
+      hash = "sha256-tQomMXmqOFHxxWjs1fOzh61JIs7TI6MIXK3Y6Cs/MZA=";
+    };
+
+    nativeBuildInputs = with python3Packages; [
+      setuptools-scm
+    ];
 
-  nativeBuildInputs = with python3Packages; [
-    setuptools-scm
-  ];
+    propagatedBuildInputs = with python3Packages; [
+      platformdirs
+    ];
 
-  propagatedBuildInputs = with python3Packages; [
-    platformdirs
-  ];
+    pyproject = true;
 
-  meta = with lib; {
-    description = "Program to rename and remove files and directories using your editor";
-    homepage = "https://github.com/bulletmark/edir";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ guyonvarch ];
-    platforms = platforms.all;
-    mainProgram = "edir";
+    meta = {
+      homepage = "https://github.com/bulletmark/edir";
+      description = "Program to rename and remove files and directories using your editor";
+      license = lib.licenses.gpl3Plus;
+      mainProgram = "edir";
+      maintainers = with lib.maintainers; [ AndersonTorres ];
+    };
   };
-}
+in
+python3Packages.buildPythonApplication attrset
