From: "Mikalai Seva" <mikalai.seva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: re-export missing builtins in lib
Date: Tue, 15 Apr 2025 13:08:02 +0000
Message-ID: <398857.patch.5509027fd899@nixpkgs.nixlore.dev>
In-Reply-To: <398857@nixpkgs.nixlore.dev>
References: <398857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398857/commits/5509027fd899ac6970abe3ea1374c06906b25bc3
X-GitHub-Login: asakura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #369215
---
 lib/default.nix    | 30 +++++++++++++++++++++++++-----
 lib/filesystem.nix |  5 +++++
 lib/sources.nix    |  2 ++
 lib/trivial.nix    |  4 ++++
 lib/versions.nix   |  2 ++
 5 files changed, 38 insertions(+), 5 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 19316addb8cb..73eff8a0032c 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -105,12 +105,23 @@ let
       # network
       network = callLibs ./network;
 
-      # TODO: For consistency, all builtins should also be available from a sub-library;
-      # these are the only ones that are currently not
       inherit (builtins)
         addErrorContext
-        isPath
+        getContext
+        hasContext
+        convertHash
+        hashString
+        hasFile
+        parseDrvName
+        placeholder
+        fromJSON
+        fromTOML
+        toFile
+        toJSON
+        toString
+        toXML
         trace
+        tryEval
         typeOf
         unsafeGetAttrPos
         ;
@@ -121,6 +132,8 @@ let
         concat
         or
         and
+        mul
+        div
         xor
         bitAnd
         bitOr
@@ -171,6 +184,8 @@ let
         pathExists
         genericClosure
         readFile
+        ceil
+        floor
         ;
       inherit (self.fixedPoints)
         fix
@@ -414,10 +429,13 @@ let
         getExe'
         ;
       inherit (self.filesystem)
-        pathType
+        baseNameOf
+        dirOf
+        isPath
+        packagesFromDirectoryRecursive
         pathIsDirectory
         pathIsRegularFile
-        packagesFromDirectoryRecursive
+        pathType
         ;
       inherit (self.sources)
         cleanSourceFilter
@@ -429,6 +447,7 @@ let
         pathHasContext
         canCleanSource
         pathIsGitRepo
+        filterSource
         ;
       inherit (self.modules)
         evalModules
@@ -559,6 +578,7 @@ let
         imap
         ;
       inherit (self.versions)
+        compareVersions
         splitVersion
         ;
     }
diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 49e4f8363513..19e3abc6d951 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -25,6 +25,11 @@ let
 in
 
 {
+  inherit (builtins)
+    baseNameOf
+    dirOf
+    isPath
+    ;
 
   /**
     The type of a path. The path needs to exist and be accessible.
diff --git a/lib/sources.nix b/lib/sources.nix
index e165439998a1..a6d89a5e9e8e 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -436,4 +436,6 @@ in
 
     trace
     ;
+
+  inherit (builtins) filterSource;
 }
diff --git a/lib/trivial.nix b/lib/trivial.nix
index eba6dd69b12e..38faac6afc50 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -373,6 +373,8 @@ in
     isFloat
     add
     sub
+    mul
+    div
     lessThan
     seq
     deepSeq
@@ -380,6 +382,8 @@ in
     bitAnd
     bitOr
     bitXor
+    ceil
+    floor
     ;
 
   ## nixpkgs version strings
diff --git a/lib/versions.nix b/lib/versions.nix
index 2355655f179a..0073c5669743 100644
--- a/lib/versions.nix
+++ b/lib/versions.nix
@@ -3,6 +3,8 @@
 
 rec {
 
+  inherit (builtins) compareVersions;
+
   /**
     Break a version string into its component parts.
 
