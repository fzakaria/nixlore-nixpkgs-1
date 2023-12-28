From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/writers: Use builtins.is* instead of lib.types
Date: Thu, 28 Dec 2023 13:45:21 +0000
Message-ID: <277328.patch.d2e152f50a6c@nixpkgs.nixlore.dev>
In-Reply-To: <277328@nixpkgs.nixlore.dev>
References: <277328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277328/commits/d2e152f50a6c19fcf6c46e5af5e1b91162fb479f
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's more efficient to use builtins than module system types.
---
 pkgs/build-support/writers/data.nix    |  6 +++---
 pkgs/build-support/writers/scripts.nix | 21 ++++++++++++---------
 2 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/writers/data.nix b/pkgs/build-support/writers/data.nix
index 45ed5360eaeb..b7dcb3dbcb98 100644
--- a/pkgs/build-support/writers/data.nix
+++ b/pkgs/build-support/writers/data.nix
@@ -5,7 +5,7 @@ let
   inherit (lib)
     last
     optionalString
-    types
+    isPath
     ;
 in
 rec {
@@ -24,7 +24,7 @@ rec {
   #   myConfig = writeJSON "config.json" { hello = "world"; }
   #
   makeDataWriter = lib.warn "pkgs.writers.makeDataWriter is deprecated. Use pkgs.writeTextFile." ({ input ? lib.id, output ? "cp $inputPath $out" }: nameOrPath: data:
-    assert lib.or (types.path.check nameOrPath) (builtins.match "([0-9A-Za-z._])[0-9A-Za-z._-]*" nameOrPath != null);
+    assert isPath nameOrPath || builtins.match "[0-9A-Za-z._][0-9A-Za-z._-]*" nameOrPath != null;
     let
       name = last (builtins.split "/" nameOrPath);
     in
@@ -35,7 +35,7 @@ rec {
       } ''
       ${output}
 
-      ${optionalString (types.path.check nameOrPath) ''
+      ${optionalString (isPath nameOrPath) ''
         mv $out tmp
         mkdir -p $out/$(dirname "${nameOrPath}")
         mv tmp $out/${nameOrPath}
diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 184ecee68777..fd3072dcd2e6 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1,5 +1,6 @@
 { pkgs, buildPackages, lib, stdenv, libiconv, mkNugetDeps, mkNugetSource, gixy }:
 let
+  inherit (builtins) match;
   inherit (lib)
     concatMapStringsSep
     elem
@@ -8,7 +9,9 @@ let
     optionalString
     stringLength
     strings
-    types
+    isPath
+    isString
+    head
     ;
 in
 rec {
@@ -19,8 +22,8 @@ rec {
   #   writeBash = makeScriptWriter { interpreter = "${pkgs.bash}/bin/bash"; }
   #   makeScriptWriter { interpreter = "${pkgs.dash}/bin/dash"; } "hello" "echo hello world"
   makeScriptWriter = { interpreter, check ? "" }: nameOrPath: content:
-    assert lib.or (types.path.check nameOrPath) (builtins.match "([0-9A-Za-z._])[0-9A-Za-z._-]*" nameOrPath != null);
-    assert lib.or (types.path.check content) (types.str.check content);
+    assert (isPath nameOrPath || match "[0-9A-Za-z._][0-9A-Za-z._-]*" nameOrPath != null);
+    assert (isPath content || isString content);
     let
       name = last (builtins.split "/" nameOrPath);
     in
@@ -30,7 +33,7 @@ rec {
         meta.mainProgram = name;
       }
       // (
-        if (types.str.check content) then {
+        if (isString content) then {
           inherit content interpreter;
           passAsFile = [ "content" ];
         } else {
@@ -69,7 +72,7 @@ rec {
         ${check} $out
       ''}
       chmod +x $out
-      ${optionalString (types.path.check nameOrPath) ''
+      ${optionalString (isPath nameOrPath) ''
         mv $out tmp
         mkdir -p $out/$(dirname "${nameOrPath}")
         mv tmp $out/${nameOrPath}
@@ -82,12 +85,12 @@ rec {
   # Examples:
   #   writeSimpleC = makeBinWriter { compileScript = name: "gcc -o $out $contentPath"; }
   makeBinWriter = { compileScript, strip ? true }: nameOrPath: content:
-    assert lib.or (types.path.check nameOrPath) (builtins.match "([0-9A-Za-z._])[0-9A-Za-z._-]*" nameOrPath != null);
-    assert lib.or (types.path.check content) (types.str.check content);
+    assert (isPath nameOrPath || match "[0-9A-Za-z._][0-9A-Za-z._-]*" nameOrPath != null);
+    assert (isPath content || isString content);
     let
       name = last (builtins.split "/" nameOrPath);
     in
-    pkgs.runCommand name ((if (types.str.check content) then {
+    pkgs.runCommand name ((if (isString content) then {
       inherit content;
       passAsFile = [ "content" ];
     } else {
@@ -102,7 +105,7 @@ rec {
       # mach-o executables from the get-go, but need to be corrected somehow
       # which is done by fixupPhase.
       ${lib.optionalString pkgs.stdenvNoCC.hostPlatform.isDarwin "fixupPhase"}
-      ${optionalString (types.path.check nameOrPath) ''
+      ${optionalString (isPath nameOrPath) ''
         mv $out tmp
         mkdir -p $out/$(dirname "${nameOrPath}")
         mv tmp $out/${nameOrPath}
