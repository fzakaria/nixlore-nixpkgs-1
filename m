From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] igvm-tooling: add passthru.update-script
Date: Thu, 29 Aug 2024 08:49:17 +0000
Message-ID: <338136.patch.c6f02dd30908@nixpkgs.nixlore.dev>
In-Reply-To: <338136@nixpkgs.nixlore.dev>
References: <338136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338136/commits/c6f02dd309085d4c9560b8ebca5ce2bce258d555
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/ig/igvm-tooling/package.nix | 47 ++++++++++++++----------
 1 file changed, 28 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ig/igvm-tooling/package.nix b/pkgs/by-name/ig/igvm-tooling/package.nix
index e5cb4a564b79..6cdc3e786a6c 100644
--- a/pkgs/by-name/ig/igvm-tooling/package.nix
+++ b/pkgs/by-name/ig/igvm-tooling/package.nix
@@ -1,9 +1,11 @@
-{ lib
-, python3
-, fetchFromGitHub
-, fetchpatch
-, which
-, acpica-tools
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  fetchpatch,
+  which,
+  acpica-tools,
+  nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -38,18 +40,20 @@ python3.pkgs.buildPythonApplication rec {
 
   nativeBuildInputs = [ acpica-tools ];
 
-  propagatedBuildInputs = (with python3.pkgs; [
-    setuptools
-    ecdsa
-    cstruct
-    pyelftools
-    pytest
-    cached-property
-    frozendict
-  ]) ++ [
-    acpica-tools
-    which
-  ];
+  propagatedBuildInputs =
+    (with python3.pkgs; [
+      setuptools
+      ecdsa
+      cstruct
+      pyelftools
+      pytest
+      cached-property
+      frozendict
+    ])
+    ++ [
+      acpica-tools
+      which
+    ];
 
   postInstall = ''
     mkdir -p $out/share/igvm-tooling/acpi/acpi-clh
@@ -58,11 +62,16 @@ python3.pkgs.buildPythonApplication rec {
     find $out/share/igvm-tooling/acpi -name "*.dsl" -exec iasl -f {} \;
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "IGVM Image Generator";
     homepage = "https://github.com/microsoft/igvm-tooling";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ malt3 katexochen ];
+    maintainers = with lib.maintainers; [
+      malt3
+      katexochen
+    ];
     changelog = "https://github.com/microsoft/igvm-tooling/releases/tag/igvm-${version}";
     mainProgram = "igvmgen";
     platforms = lib.platforms.all;
