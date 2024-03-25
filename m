From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] Avoid top-level `with ...;` in pkgs/development/embedded/platformio/core.nix
Date: Mon, 25 Mar 2024 21:35:18 +0000
Message-ID: <299022.patch.fe9d3a72945f@nixpkgs.nixlore.dev>
In-Reply-To: <299022@nixpkgs.nixlore.dev>
References: <299022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299022/commits/fe9d3a72945f5d82bb998077cc3edf36e881e434
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/platformio/core.nix | 40 ++++++++++++++++---
 1 file changed, 35 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index b36d5367e65e..4452b724c95d 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -8,8 +8,38 @@
 , substituteAll
 }:
 
+let
+  inherit (lib) licenses maintainers optionals;
 
-with python3Packages; buildPythonApplication rec {
+  inherit (python3Packages)
+    aiofiles
+    ajsonrpc
+    bottle
+    buildPythonApplication
+    chardet
+    click
+    click-completion
+    colorama
+    jsondiff
+    lockfile
+    marshmallow
+    pyelftools
+    pyserial
+    pytestCheckHook
+    python
+    pythonRelaxDepsHook
+    requests
+    semantic-version
+    setuptools
+    starlette
+    stdenv
+    tabulate
+    uvicorn
+    wsproto
+    zeroconf
+    ;
+in
+buildPythonApplication rec {
   pname = "platformio";
   version = "6.1.11";
   pyproject = true;
@@ -27,7 +57,7 @@ with python3Packages; buildPythonApplication rec {
   patches = [
     (substituteAll {
       src = ./interpreter.patch;
-      interpreter = (python3Packages.python.withPackages (_: propagatedBuildInputs)).interpreter;
+      interpreter = (python.withPackages (_: propagatedBuildInputs)).interpreter;
     })
     (substituteAll {
       src = ./use-local-spdx-license-list.patch;
@@ -77,7 +107,7 @@ with python3Packages; buildPythonApplication rec {
     uvicorn
     wsproto
     zeroconf
-  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
+  ] ++ optionals (stdenv.isDarwin && stdenv.isAarch64) [
     chardet
   ];
 
@@ -194,10 +224,10 @@ with python3Packages; buildPythonApplication rec {
   ]);
 
   passthru = {
-    python = python3Packages.python;
+    inherit python;
   };
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/platformio/platformio-core/releases/tag/v${version}";
     description = "An open source ecosystem for IoT development";
     downloadPage = "https://github.com/platformio/platformio-core";
