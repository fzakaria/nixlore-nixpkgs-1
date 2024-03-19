From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/67] Avoid top-level `with ...;` in pkgs/development/tools/pipenv/default.nix
Date: Tue, 19 Mar 2024 23:08:11 +0000
Message-ID: <297289.patch.778a8b125a55@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/778a8b125a559a1833e3ff5b43a38b4fbcf69a7b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pipenv/default.nix | 24 ++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index c8e4d0e20069..b7ac8c12239d 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -5,9 +5,23 @@
 , installShellFiles
 }:
 
-with python3.pkgs;
-
 let
+  inherit (lib)
+    licenses
+    maintainers
+    optionals
+    platforms
+    ;
+
+  # This file is a bit special due to runtimeDeps below.
+  inherit (python3.pkgs)
+    buildPythonApplication
+    mock
+    pytestCheckHook
+    pytest-xdist
+    pytz
+    requests
+    ;
 
   runtimeDeps = ps: with ps; [
     certifi
@@ -16,7 +30,7 @@ let
     virtualenv
     virtualenv-clone
   ]
-  ++ lib.optionals stdenv.hostPlatform.isAndroid [
+  ++ optionals stdenv.hostPlatform.isAndroid [
     pyjnius
   ];
 
@@ -36,7 +50,7 @@ in buildPythonApplication rec {
 
   env.LC_ALL = "en_US.UTF-8";
 
-  nativeBuildInputs = [
+  nativeBuildInputs = with python3.pkgs; [
     installShellFiles
     setuptools
     wheel
@@ -81,7 +95,7 @@ in buildPythonApplication rec {
       --fish <(_PIPENV_COMPLETE=fish_source $out/bin/pipenv)
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Python Development Workflow for Humans";
     license = licenses.mit;
     platforms = platforms.all;
