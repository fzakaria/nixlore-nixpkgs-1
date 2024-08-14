From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchPypiLegacy: pass NETRC via impureEnvVars if inPureEval
Date: Wed, 14 Aug 2024 01:18:14 +0000
Message-ID: <334506.patch.be577e4f5503@nixpkgs.nixlore.dev>
In-Reply-To: <334506@nixpkgs.nixlore.dev>
References: <334506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334506/commits/be577e4f55032d48df937a4c99cd73809f8c1d4f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Matthew Croughan <matt@croughan.sh>
(cherry picked from commit 482a26382fc8ad6392ad406ebb7a916aa2d1ebd6)
---
 .../build-support/fetchpypilegacy/default.nix | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/fetchpypilegacy/default.nix b/pkgs/build-support/fetchpypilegacy/default.nix
index 7c28c60185b2..b2715f85dd86 100644
--- a/pkgs/build-support/fetchpypilegacy/default.nix
+++ b/pkgs/build-support/fetchpypilegacy/default.nix
@@ -4,6 +4,20 @@
   lib,
   python3,
 }:
+let
+  inherit (lib)
+    optionalAttrs
+    fetchers
+    optional
+    inPureEvalMode
+    filter
+    head
+    concatStringsSep
+    escapeShellArg
+    ;
+
+  impureEnvVars = fetchers.proxyImpureEnvVars ++ optional inPureEvalMode "NETRC";
+in
 {
   # package name
   pname,
@@ -19,10 +33,10 @@
   name ? null,
 }:
 let
-  urls' = urls ++ lib.optional (url != null) url;
+  urls' = urls ++ optional (url != null) url;
 
-  pathParts = lib.filter ({ prefix, path }: "NETRC" == prefix) builtins.nixPath;
-  netrc_file = if (pathParts != [ ]) then (lib.head pathParts).path else "";
+  pathParts = filter ({ prefix, path }: "NETRC" == prefix) builtins.nixPath;
+  netrc_file = if (pathParts != [ ]) then (head pathParts).path else "";
 
 in
 # Assert that we have at least one URL
@@ -31,18 +45,18 @@ runCommand file
   (
     {
       nativeBuildInputs = [ python3 ];
-      impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+      inherit impureEnvVars;
       outputHashMode = "flat";
       # if hash is empty select a default algo to let nix propose the actual hash.
       outputHashAlgo = if hash == "" then "sha256" else null;
       outputHash = hash;
-      NETRC = netrc_file;
     }
-    // (lib.optionalAttrs (name != null) { inherit name; })
+    // optionalAttrs (name != null) { inherit name; }
+    // optionalAttrs (!inPureEvalMode) { env.NETRC = netrc_file; }
   )
   ''
     python ${./fetch-legacy.py} ${
-      lib.concatStringsSep " " (map (url: "--url ${lib.escapeShellArg url}") urls')
+      concatStringsSep " " (map (url: "--url ${escapeShellArg url}") urls')
     } --pname ${pname} --filename ${file}
     mv ${file} $out
   ''
