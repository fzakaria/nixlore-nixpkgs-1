From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] activitywatch: use updated python parameters
Date: Tue, 11 Jun 2024 19:21:22 +0000
Message-ID: <319121.patch.95b784300c80@nixpkgs.nixlore.dev>
In-Reply-To: <319121@nixpkgs.nixlore.dev>
References: <319121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319121/commits/95b784300c80401832ef34553d051d6255c9fc15
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/activitywatch/default.nix          | 44 +++++++------------
 1 file changed, 16 insertions(+), 28 deletions(-)

diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index aec4afd2d5c6..569c1641e5ff 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -32,16 +32,12 @@ rec {
     pname = "aw-watcher-afk";
     inherit version;
 
-    format = "pyproject";
-
     src = "${sources}/aw-watcher-afk";
 
-    nativeBuildInputs = [
-      python3.pkgs.poetry-core
-      python3.pkgs.pythonRelaxDepsHook
-    ];
+    pyproject = true;
+    build-system = [ python3.pkgs.poetry-core ];
 
-    propagatedBuildInputs = with python3.pkgs; [
+    dependencies = with python3.pkgs; [
       aw-client
       xlib
       pynput
@@ -65,16 +61,12 @@ rec {
     pname = "aw-watcher-window";
     inherit version;
 
-    format = "pyproject";
-
     src = "${sources}/aw-watcher-window";
 
-    nativeBuildInputs = [
-      python3.pkgs.poetry-core
-      python3.pkgs.pythonRelaxDepsHook
-    ];
+    pyproject = true;
+    build-system = [ python3.pkgs.poetry-core ];
 
-    propagatedBuildInputs = with python3.pkgs; [
+    dependencies = with python3.pkgs; [
       aw-client
       xlib
     ];
@@ -97,16 +89,12 @@ rec {
     pname = "aw-qt";
     inherit version;
 
-    format = "pyproject";
-
     src = "${sources}/aw-qt";
 
-    nativeBuildInputs = [
-      python3.pkgs.poetry-core
-      wrapQtAppsHook
-    ];
+    pyproject = true;
+    build-system = [ python3.pkgs.poetry-core ];
 
-    propagatedBuildInputs = with python3.pkgs; [
+    dependencies = with python3.pkgs; [
       aw-core
       qtbase
       qtsvg # Rendering icons in the trayicon menu
@@ -114,6 +102,10 @@ rec {
       click
     ];
 
+    nativeBuildInputs = [
+      wrapQtAppsHook
+    ];
+
     # Prevent double wrapping
     dontWrapQtApps = true;
 
@@ -154,16 +146,12 @@ rec {
     pname = "aw-notify";
     inherit version;
 
-    format = "pyproject";
-
     src = "${sources}/aw-notify";
 
-    nativeBuildInputs = [
-      python3.pkgs.poetry-core
-      python3.pkgs.pythonRelaxDepsHook
-    ];
+    pyproject = true;
+    build-system = [ python3.pkgs.poetry-core ];
 
-    propagatedBuildInputs = with python3.pkgs; [
+    dependencies = with python3.pkgs; [
       aw-client
       desktop-notifier
     ];
