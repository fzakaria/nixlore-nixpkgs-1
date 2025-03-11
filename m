From: "0xthefr34k" <tayayassine6@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] exegol: 4.3.9 -> 4.3.10
Date: Tue, 11 Mar 2025 21:10:01 +0000
Message-ID: <389092.patch.b4480a2f7523@nixpkgs.nixlore.dev>
In-Reply-To: <389092@nixpkgs.nixlore.dev>
References: <389092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389092/commits/b4480a2f752373a902cfac615ca9adb4d8e243a2
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 33 +++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 1103f124edbe..260e4af963e5 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -1,22 +1,39 @@
-{ fetchPypi, lib, python3, xorg, }:
+{
+  fetchPypi,
+  lib,
+  python3,
+  xorg,
+}:
 python3.pkgs.buildPythonApplication rec {
   pname = "exegol";
   version = "4.3.10";
   format = "pyproject";
 
-  doCheck = true;
-  pythonRelaxDeps = true;
+  pythonRelaxDeps = [
+    "rich"
+  ];
 
   nativeBuildInputs = with python3.pkgs; [ pdm-backend ];
 
-  propagatedBuildInputs = with python3.pkgs;
-    [ pyyaml gitpython docker requests rich argcomplete ] ++ [ xorg.xhost ];
+  propagatedBuildInputs =
+    with python3.pkgs;
+    [
+      pyyaml
+      gitpython
+      docker
+      requests
+      rich
+      argcomplete
+    ]
+    ++ [ xorg.xhost ];
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-BtOW7EBbFil7yyhL6uayTUUkDldI8+xxolfQZtX+00c=";
   };
 
+  doCheck = true;
+
   meta = with lib; {
     description = "Fully featured and community-driven hacking environment";
     longDescription = ''
@@ -31,7 +48,9 @@ python3.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/ThePorgs/Exegol/releases/tag/${version}";
     license = licenses.gpl3Only;
     mainProgram = "exegol";
-    maintainers = with maintainers; [ _0b11stan charB66 ];
+    maintainers = with maintainers; [
+      _0b11stan
+      charB66
+    ];
   };
 }
-
