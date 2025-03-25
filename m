From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cbqn: use git submodules
Date: Tue, 25 Mar 2025 13:09:29 +0000
Message-ID: <393072.patch.1c602a05fa3c@nixpkgs.nixlore.dev>
In-Reply-To: <393072@nixpkgs.nixlore.dev>
References: <393072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393072/commits/1c602a05fa3c1e016a3309744b8e4ea14109ea7c
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/bqn/cbqn/default.nix         | 23 ++++---
 .../interpreters/bqn/cbqn/sources.nix         | 61 -------------------
 2 files changed, 14 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/development/interpreters/bqn/cbqn/sources.nix

diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
index 4f450938f9a0..8232f3a3a17f 100644
--- a/pkgs/development/interpreters/bqn/cbqn/default.nix
+++ b/pkgs/development/interpreters/bqn/cbqn/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  callPackage,
+  fetchFromGitHub,
   fixDarwinDylibNames,
   libffi,
   mbqn-source,
@@ -14,12 +14,17 @@
   bqn-interpreter,
 }:
 
-let
-  sources = callPackage ./sources.nix { };
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "cbqn" + lib.optionalString (!generateBytecode) "-standalone";
-  inherit (sources.cbqn) version src;
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "dzaima";
+    repo = "CBQN";
+    rev = "v${version}";
+    hash = "sha256-ZtajrH9bDIehZhNaKg1BOIXXE1Jo5p60inzlshcS4HU=";
+    fetchSubmodules = true;
+  };
 
   nativeBuildInputs =
     [
@@ -75,7 +80,7 @@ stdenv.mkDerivation {
   preBuild =
     ''
       mkdir -p build/singeliLocal/
-      cp -r ${sources.singeli.src}/* build/singeliLocal/
+      cp -r build/singeliSubmodule/* build/singeliLocal/
     ''
     + (
       if generateBytecode then
@@ -86,12 +91,12 @@ stdenv.mkDerivation {
       else
         ''
           mkdir -p build/bytecodeLocal/gen
-          cp -r ${sources.cbqn-bytecode.src}/* build/bytecodeLocal/
+          cp -r build/bytecodeSubmodule/* build/bytecodeLocal/
         ''
     )
     + lib.optionalString enableReplxx ''
       mkdir -p build/replxxLocal/
-      cp -r ${sources.replxx.src}/* build/replxxLocal/
+      cp -r build/replxxSubmodule/* build/replxxLocal/
     '';
 
   installPhase =
diff --git a/pkgs/development/interpreters/bqn/cbqn/sources.nix b/pkgs/development/interpreters/bqn/cbqn/sources.nix
deleted file mode 100644
index b1fa2e270e35..000000000000
--- a/pkgs/development/interpreters/bqn/cbqn/sources.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-# Sources required to build CBQN
-# Update them all at the same time, or else misbuilds will happen!
-# TODO: automate the update of this file
-
-{
-  fetchFromGitHub,
-}:
-
-{
-  cbqn =
-    let
-      self = {
-        pname = "cbqn";
-        version = "0.9.0";
-
-        src = fetchFromGitHub {
-          owner = "dzaima";
-          repo = "CBQN";
-          rev = "v${self.version}";
-          hash = "sha256-WGQvnNVnNkz0PR/E5L05KvaaRZ9hgt9gNdzsR9OFYxA=";
-        };
-      };
-    in
-    self;
-
-  cbqn-bytecode = {
-    pname = "cbqn-bytecode";
-    version = "0-unstable-2025-03-16";
-
-    src = fetchFromGitHub {
-      owner = "dzaima";
-      repo = "cbqnBytecode";
-      rev = "0bdfb86d438a970b983afbca93011ebd92152b88";
-      hash = "sha256-oUM4UwLy9tusTFLlaZbbHfFqKEcqd9Mh4tTqiyvMyvo=";
-    };
-  };
-
-  replxx = {
-    pname = "replxx";
-    version = "0-unstable-2023-10-31";
-
-    src = fetchFromGitHub {
-      owner = "dzaima";
-      repo = "replxx";
-      rev = "13f7b60f4f79c2f14f352a76d94860bad0fc7ce9";
-      hash = "sha256-xPuQ5YBDSqhZCwssbaN/FcTZlc3ampYl7nfl2bbsgBA=";
-    };
-  };
-
-  singeli = {
-    pname = "singeli";
-    version = "0-unstable-2025-03-13";
-
-    src = fetchFromGitHub {
-      owner = "mlochbaum";
-      repo = "Singeli";
-      rev = "53f42ce4331176d281fa577408ec5a652bdd9127";
-      hash = "sha256-NbCNd/m0SdX2/aabeOhAzEYc5CcT/r75NR5ScuYj77c=";
-    };
-  };
-}
