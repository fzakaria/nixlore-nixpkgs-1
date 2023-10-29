From: "imrying" <philiprying@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] remove pkgs direct references
Date: Sun, 29 Oct 2023 10:31:51 +0000
Message-ID: <264148.patch.23a5aa7e44a0@nixpkgs.nixlore.dev>
In-Reply-To: <264148@nixpkgs.nixlore.dev>
References: <264148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264148/commits/23a5aa7e44a0fd3ae25ad911c5fe384668207281
X-GitHub-Login: imrying
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/dlang-dfmt/default.nix         | 19 ++++++---
 .../tools/misc/dlang-dfmt/mkDub.nix           | 39 ++++++++++++-------
 2 files changed, 40 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/tools/misc/dlang-dfmt/default.nix b/pkgs/development/tools/misc/dlang-dfmt/default.nix
index c330925d8907..94fdfdfefd3b 100644
--- a/pkgs/development/tools/misc/dlang-dfmt/default.nix
+++ b/pkgs/development/tools/misc/dlang-dfmt/default.nix
@@ -1,5 +1,14 @@
-{ pkgs, dcompiler ? pkgs.ldc, fetchFromGitHub }:
-with (import ./mkDub.nix { inherit pkgs dcompiler; });
+{ pkgs
+, dcompiler ? pkgs.ldc
+, fetchFromGitHub 
+, makeWrapper
+, cacert
+, nix-prefetch-git
+, stdenv
+, lib
+}:
+with (import ./mkDub.nix { inherit dcompiler; });
+
 mkDubDerivation {
   src = fetchFromGitHub {
     owner = "dlang-community";
@@ -7,9 +16,9 @@ mkDubDerivation {
     rev = "v0.15.0";
     hash = "sha256-JC/6XZxMT/2JY14SkrTBntlO5gPhteZN+k112DKrCIc=";
   };
-  buildInputs = [ pkgs.makeWrapper pkgs.cacert pkgs.nix-prefetch-git ];
+  buildInputs = [ makeWrapper cacert nix-prefetch-git ];
   postFixup = ''
-    wrapProgram $out/bin/dfmt --prefix PATH : ${pkgs.nix-prefetch-git}/bin
+    wrapProgram $out/bin/dfmt --prefix PATH : ${nix-prefetch-git}/bin
   '';
   deps = [{
     fetch = {
@@ -25,7 +34,7 @@ mkDubDerivation {
     };
   }];
 
-  meta = with pkgs.lib; {
+  meta = with lib; {
     homepage = "https://github.com/dlang-community/dfmt";
   };
 
diff --git a/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix b/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix
index 60e2e35c8674..db661d72c22c 100644
--- a/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix
+++ b/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix
@@ -1,6 +1,26 @@
-{ pkgs ? import <nixpkgs> { }, stdenv ? pkgs.stdenv, lib ? pkgs.lib
-, dtools ? pkgs.dtools or pkgs.rdmd, dmd ? pkgs.dmd, dcompiler ? dmd
-, dub ? pkgs.dub }:
+# { lib
+# , stdenv
+# , dtools
+# , dmd 
+# , dcompiler ? dmd
+# , dub 
+# , fetchgit
+# , removeReferencesTo
+# }:
+
+
+{ pkgs ? import <nixpkgs> { }
+, stdenv ? pkgs.stdenv
+, lib ? pkgs.lib
+, dtools ? pkgs.dtools or pkgs.rdmd
+, dmd ? pkgs.dmd
+, dcompiler ? dmd
+, dub ? pkgs.dub 
+, fetchgit ? pkgs.fetchgit
+, removeReferencesTo ? pkgs.removeReferencesTo
+}:
+
+
 
 let
   # Filter function to remove the .dub package folder from src
@@ -12,7 +32,7 @@ let
   rev-to-version = builtins.replaceStrings [ "v" "refs/tags/v" ] [ "" "" ];
 
   dep2src = dubDep:
-    pkgs.fetchgit { inherit (dubDep.fetch) url rev sha256 fetchSubmodules; };
+    fetchgit { inherit (dubDep.fetch) url rev sha256 fetchSubmodules; };
 
   # Fetch a dependency (source only for now)
   fromDub = dubDep:
@@ -29,13 +49,6 @@ let
         runHook postBuild
       '';
 
-      # outputs = [ "lib" ];
-
-      # installPhase = ''
-      #   runHook preInstall
-      #   mkdir -p $out/bin
-      #   runHook postInstall
-      # '';
     };
 
   # Adds a local package directory (e.g. a git repository) to Dub
@@ -82,11 +95,11 @@ in {
 
         pname = package.name;
 
-        nativeBuildInputs = [ dcompiler dtools dub pkgs.removeReferencesTo ]
+        nativeBuildInputs = [ dcompiler dtools dub removeReferencesTo ]
           ++ nativeBuildInputs;
         disallowedReferences = disallowedReferences deps;
 
-        passthru = passthru // { inherit dub dcompiler dtools pkgs; };
+        passthru = passthru // { inherit dub dcompiler dtools; };
 
         src = lib.cleanSourceWith {
           filter = filterDub;
