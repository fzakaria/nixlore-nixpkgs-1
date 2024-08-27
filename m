From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] setzer: 65 -> 66
Date: Tue, 27 Aug 2024 04:10:47 +0000
Message-ID: <337623.patch.6ba48af816c4@nixpkgs.nixlore.dev>
In-Reply-To: <337623@nixpkgs.nixlore.dev>
References: <337623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337623/commits/6ba48af816c4ce69ad52e2b8688760443bf4ca47
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cvfosammmm/Setzer/compare/v65...v66
---
 pkgs/applications/editors/setzer/default.nix | 27 +++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/editors/setzer/default.nix b/pkgs/applications/editors/setzer/default.nix
index e331619d6266..11e44e4e0001 100644
--- a/pkgs/applications/editors/setzer/default.nix
+++ b/pkgs/applications/editors/setzer/default.nix
@@ -1,5 +1,5 @@
 { lib
-, python3
+, python3Packages
 , fetchFromGitHub
 , meson
 , ninja
@@ -18,19 +18,18 @@
 , webkitgtk_6_0
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "setzer";
-  version = "65";
+  version = "66";
+  pyproject = false;
 
   src = fetchFromGitHub {
     owner = "cvfosammmm";
     repo = "Setzer";
-    rev = "v${version}";
-    hash = "sha256-5Hpj/RkD11bNcr9/gQG0Y7BNMsh1BGZQiN4IMbI4osc=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-hqwwDR9jCk2XptcqpaReZ73jqpq4JpYD3Rc2OmrEPxg=";
   };
 
-  format = "other";
-
   nativeBuildInputs = [
     meson
     ninja
@@ -52,7 +51,7 @@ python3.pkgs.buildPythonApplication rec {
     webkitgtk_6_0
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3Packages; [
     bibtexparser
     numpy
     pdfminer-six
@@ -64,14 +63,18 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   checkPhase = ''
+    runHook preCheck
+
     meson test --print-errorlogs
+
+    runHook postCheck
   '';
 
-  meta = with lib; {
+  meta = {
     description = "LaTeX editor written in Python with Gtk";
     mainProgram = "setzer";
-    homepage = src.meta.homepage;
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dotlambda ];
+    homepage = "https://www.cvfosammmm.org/setzer/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
