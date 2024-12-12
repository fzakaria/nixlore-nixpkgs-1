From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedrivegui: add qt wrapping
Date: Thu, 12 Dec 2024 09:53:52 +0000
Message-ID: <364528.patch.92fdd08b3c0e@nixpkgs.nixlore.dev>
In-Reply-To: <364528@nixpkgs.nixlore.dev>
References: <364528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364528/commits/92fdd08b3c0e4c0760909f62ea34eb954cf1d04e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it won't launch at all on systems that don't have QT_* related
environment variables set.

(cherry picked from commit 0cf255fc8296824c9be6b8a5d9ca9690b3068cd8)
---
 pkgs/by-name/on/onedrivegui/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
index c11a24daddff..92ba53477e9c 100644
--- a/pkgs/by-name/on/onedrivegui/package.nix
+++ b/pkgs/by-name/on/onedrivegui/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   python3Packages,
+  qt6,
   fetchFromGitHub,
   writeText,
   copyDesktopItems,
@@ -37,9 +38,15 @@ python3Packages.buildPythonApplication rec {
 
   nativeBuildInputs = [
     copyDesktopItems
+    qt6.wrapQtAppsHook
     makeWrapper
   ];
 
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtwayland
+  ];
+
   propagatedBuildInputs = with python3Packages; [
     pyside6
     requests
@@ -47,6 +54,7 @@ python3Packages.buildPythonApplication rec {
 
   # wrap manually to avoid having a bash script in $out/bin with a .py extension
   dontWrapPythonPrograms = true;
+  dontWrapQtApps = true;
 
   doCheck = false; # No tests defined
   pythonImportsCheck = [ "OneDriveGUI" ];
@@ -79,6 +87,7 @@ python3Packages.buildPythonApplication rec {
     rm -r $out/bin/*
 
     makeWrapper ${python3Packages.python.interpreter} $out/bin/onedrivegui \
+      ''${qtWrapperArgs[@]} \
       --prefix PATH : ${lib.makeBinPath [ onedrive ]} \
       --prefix PYTHONPATH : ${
         python3Packages.makePythonPath (propagatedBuildInputs ++ [ (placeholder "out") ])
