From: "0xthefr34k" <tayayassine6@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] 4.3.9 -> 4.3.10
Date: Thu, 13 Mar 2025 03:57:39 +0000
Message-ID: <389424.patch.c78894b24ed2@nixpkgs.nixlore.dev>
In-Reply-To: <389424@nixpkgs.nixlore.dev>
References: <389424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389424/commits/c78894b24ed2e1763ca83a7286050301166158ba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c1936ac744ff916ce4f27079cd23a1d7ca0e6f57)
---
 pkgs/by-name/ex/exegol/package.nix | 38 ++++++++++--------------------
 1 file changed, 12 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 5a1b997d84ea..1103f124edbe 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -1,32 +1,20 @@
-{
-  fetchPypi,
-  lib,
-  python3,
-  xorg,
-}:
+{ fetchPypi, lib, python3, xorg, }:
 python3.pkgs.buildPythonApplication rec {
   pname = "exegol";
-  version = "4.3.9";
-  format = "setuptools";
+  version = "4.3.10";
+  format = "pyproject";
 
-  # Project has no unit tests
-  doCheck = false;
+  doCheck = true;
+  pythonRelaxDeps = true;
 
-  propagatedBuildInputs =
-    with python3.pkgs;
-    [
-      pyyaml
-      gitpython
-      docker
-      requests
-      rich
-      argcomplete
-    ]
-    ++ [ xorg.xhost ];
+  nativeBuildInputs = with python3.pkgs; [ pdm-backend ];
+
+  propagatedBuildInputs = with python3.pkgs;
+    [ pyyaml gitpython docker requests rich argcomplete ] ++ [ xorg.xhost ];
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-CoPQMEk8eagYU/TfaPAM6ItfSCZbrvzUww8H9ND8VUk=";
+    hash = "sha256-BtOW7EBbFil7yyhL6uayTUUkDldI8+xxolfQZtX+00c=";
   };
 
   meta = with lib; {
@@ -43,9 +31,7 @@ python3.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/ThePorgs/Exegol/releases/tag/${version}";
     license = licenses.gpl3Only;
     mainProgram = "exegol";
-    maintainers = with maintainers; [
-      _0b11stan
-      charB66
-    ];
+    maintainers = with maintainers; [ _0b11stan charB66 ];
   };
 }
+
