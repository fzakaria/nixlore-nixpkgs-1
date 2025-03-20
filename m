From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] [Backport release-24.11] exegol: 4.3.9 -> 4.3.10 (#389424)
Date: Thu, 20 Mar 2025 00:06:45 +0000
Message-ID: <391408.patch.80b53fdb4f88@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/80b53fdb4f883238807ced86db41be809d60f3b5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* 4.3.9 -> 4.3.10

(cherry picked from commit c1936ac744ff916ce4f27079cd23a1d7ca0e6f57)

* exegol: 4.3.9 -> 4.3.10

(cherry picked from commit b4480a2f752373a902cfac615ca9adb4d8e243a2)

* exegol: 4.3.9 -> 4.3.10

Co-authored-by: Sarah Clark <seclark@nextquestion.net>
(cherry picked from commit 1d1e26669a96f40164b5466ba81dd11caafb34b0)

* exegol: 4.3.9 -> 4.3.10

adding the tzlocal for darwin arch

(cherry picked from commit 4cacc74b83fd08a3c84c6567218905ca0b3c6e51)

* exegol: 4.3.9 -> 4.3.10

(cherry picked from commit db302ff3cfc7333116baf4167c9a2d8746ccff6e)

---------

Co-authored-by: 0xthefr34k <tayayassine6@live.fr>
Co-authored-by: 0xTheFr34k <57847472+0xTheFr34k@users.noreply.github.com>
---
 pkgs/by-name/ex/exegol/package.nix | 36 ++++++++++++++++++------------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 5a1b997d84ea..66dd61875dc9 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -1,19 +1,27 @@
 {
   fetchPypi,
   lib,
-  python3,
+  python3Packages,
   xorg,
 }:
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "exegol";
-  version = "4.3.9";
-  format = "setuptools";
+  version = "4.3.10";
+  pyproject = true;
 
-  # Project has no unit tests
-  doCheck = false;
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-BtOW7EBbFil7yyhL6uayTUUkDldI8+xxolfQZtX+00c=";
+  };
+
+  build-system = with python3Packages; [ pdm-backend ];
+
+  pythonRelaxDeps = [
+    "rich"
+  ];
 
-  propagatedBuildInputs =
-    with python3.pkgs;
+  dependencies =
+    with python3Packages;
     [
       pyyaml
       gitpython
@@ -21,13 +29,13 @@ python3.pkgs.buildPythonApplication rec {
       requests
       rich
       argcomplete
+      tzlocal
     ]
     ++ [ xorg.xhost ];
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-CoPQMEk8eagYU/TfaPAM6ItfSCZbrvzUww8H9ND8VUk=";
-  };
+  doCheck = true;
+
+  pythonImportsCheck = [ "exegol" ];
 
   meta = with lib; {
     description = "Fully featured and community-driven hacking environment";
@@ -41,9 +49,9 @@ python3.pkgs.buildPythonApplication rec {
     '';
     homepage = "https://github.com/ThePorgs/Exegol";
     changelog = "https://github.com/ThePorgs/Exegol/releases/tag/${version}";
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     mainProgram = "exegol";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       _0b11stan
       charB66
     ];
