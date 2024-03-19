From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/67] Avoid top-level `with ...;` in pkgs/development/python-modules/tasklib/default.nix
Date: Tue, 19 Mar 2024 23:07:41 +0000
Message-ID: <297289.patch.4a3ac089c8c8@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/4a3ac089c8c828b50fc5c06d86c936a65f5b0ce2
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tasklib/default.nix        | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/tasklib/default.nix b/pkgs/development/python-modules/tasklib/default.nix
index b7fdbcd5a9fb..e8703ad6b153 100644
--- a/pkgs/development/python-modules/tasklib/default.nix
+++ b/pkgs/development/python-modules/tasklib/default.nix
@@ -5,13 +5,22 @@
 , writeShellScriptBin
 }:
 
-with pythonPackages;
-
 let
+  inherit (lib) licenses maintainers platforms;
+
+  inherit (pythonPackages)
+    buildPythonPackage
+    pytz
+    setuptools
+    six
+    tzlocal
+    ;
+
+  wsl_stub = writeShellScriptBin "wsl" "true";
 
-wsl_stub = writeShellScriptBin "wsl" "true";
+in
 
-in buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "tasklib";
   version = "2.5.1";
   format = "setuptools";
@@ -32,7 +41,7 @@ in buildPythonPackage rec {
     wsl_stub
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/robgolding/tasklib";
     description = "Library for interacting with taskwarrior databases";
     changelog = "https://github.com/GothenburgBitFactory/tasklib/releases/tag/${version}";
