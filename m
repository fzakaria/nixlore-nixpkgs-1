From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] Avoid top-level `with ...;` in pkgs/development/python-modules/tasklib/default.nix
Date: Mon, 25 Mar 2024 21:35:15 +0000
Message-ID: <299022.patch.591f2aec8a8b@nixpkgs.nixlore.dev>
In-Reply-To: <299022@nixpkgs.nixlore.dev>
References: <299022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299022/commits/591f2aec8a8b2d8eedbe43f3e38d3454d234b916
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
