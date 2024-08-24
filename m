From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coursera-dl: modernize
Date: Sat, 24 Aug 2024 01:51:46 +0000
Message-ID: <336913.patch.b902650133b5@nixpkgs.nixlore.dev>
In-Reply-To: <336913@nixpkgs.nixlore.dev>
References: <336913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336913/commits/b902650133b5957a77fbedd9e4d11772990c86a4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/coursera-dl/default.nix | 35 +++++++------------
 1 file changed, 12 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/misc/coursera-dl/default.nix b/pkgs/applications/misc/coursera-dl/default.nix
index 74ba29dfa946..63aaf33f7f42 100644
--- a/pkgs/applications/misc/coursera-dl/default.nix
+++ b/pkgs/applications/misc/coursera-dl/default.nix
@@ -1,15 +1,15 @@
-{ lib
-, fetchFromGitHub
-, fetchpatch
-, glibcLocales
-, pandoc
-, python3
+{
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  pandoc,
+  python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "coursera-dl";
   version = "0.11.5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coursera-dl";
@@ -35,24 +35,13 @@ python3.pkgs.buildPythonApplication rec {
     })
   ];
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace '==' '>='
-  '';
+  build-system = with python3.pkgs; [ setuptools ];
 
-  preConfigure = ''
-    export LC_ALL=en_US.utf-8
-  '';
+  nativeBuildInputs = [ pandoc ];
 
-  nativeBuildInputs = with python3.pkgs; [
-    pandoc
-  ];
-
-  buildInputs = with python3.pkgs; [
-    glibcLocales
-  ];
+  pythonRelaxDeps = true;
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     attrs
     beautifulsoup4
     configargparse
@@ -78,7 +67,7 @@ python3.pkgs.buildPythonApplication rec {
     description = "CLI for downloading Coursera.org videos and naming them";
     mainProgram = "coursera-dl";
     homepage = "https://github.com/coursera-dl/coursera-dl";
-    changelog = "https://github.com/coursera-dl/coursera-dl/blob/0.11.5/CHANGELOG.md";
+    changelog = "https://github.com/coursera-dl/coursera-dl/blob/${src.rev}/CHANGELOG.md";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ alexfmpe ];
     platforms = platforms.darwin ++ platforms.linux;
