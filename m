From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchPypiLegacy: Reformat with nixfmt
Date: Wed, 14 Aug 2024 01:18:13 +0000
Message-ID: <334506.patch.a2c791f6c91e@nixpkgs.nixlore.dev>
In-Reply-To: <334506@nixpkgs.nixlore.dev>
References: <334506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334506/commits/a2c791f6c91efaeb3766e7c324f845c53fa2d5ac
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2a9ab9c1e08178c70178e25b8cc8315a8f36a683)
---
 .../build-support/fetchpypilegacy/default.nix | 41 ++++++++++---------
 pkgs/build-support/fetchpypilegacy/tests.nix  |  3 +-
 2 files changed, 24 insertions(+), 20 deletions(-)

diff --git a/pkgs/build-support/fetchpypilegacy/default.nix b/pkgs/build-support/fetchpypilegacy/default.nix
index bcd560449916..7c28c60185b2 100644
--- a/pkgs/build-support/fetchpypilegacy/default.nix
+++ b/pkgs/build-support/fetchpypilegacy/default.nix
@@ -1,7 +1,8 @@
 # Fetch from PyPi legacy API as documented in https://warehouse.pypa.io/api-reference/legacy.html
-{ runCommand
-, lib
-, python3
+{
+  runCommand,
+  lib,
+  python3,
 }:
 {
   # package name
@@ -21,25 +22,27 @@ let
   urls' = urls ++ lib.optional (url != null) url;
 
   pathParts = lib.filter ({ prefix, path }: "NETRC" == prefix) builtins.nixPath;
-  netrc_file =
-    if (pathParts != [ ])
-    then (lib.head pathParts).path
-    else "";
+  netrc_file = if (pathParts != [ ]) then (lib.head pathParts).path else "";
 
 in
 # Assert that we have at least one URL
-assert urls' != [ ]; runCommand file
-  ({
-    nativeBuildInputs = [ python3 ];
-    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
-    outputHashMode = "flat";
-    # if hash is empty select a default algo to let nix propose the actual hash.
-    outputHashAlgo = if hash == "" then "sha256" else null;
-    outputHash = hash;
-    NETRC = netrc_file;
-  }
-  // (lib.optionalAttrs (name != null) {inherit name;}))
+assert urls' != [ ];
+runCommand file
+  (
+    {
+      nativeBuildInputs = [ python3 ];
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+      outputHashMode = "flat";
+      # if hash is empty select a default algo to let nix propose the actual hash.
+      outputHashAlgo = if hash == "" then "sha256" else null;
+      outputHash = hash;
+      NETRC = netrc_file;
+    }
+    // (lib.optionalAttrs (name != null) { inherit name; })
+  )
   ''
-    python ${./fetch-legacy.py} ${lib.concatStringsSep " " (map (url: "--url ${lib.escapeShellArg url}") urls')} --pname ${pname} --filename ${file}
+    python ${./fetch-legacy.py} ${
+      lib.concatStringsSep " " (map (url: "--url ${lib.escapeShellArg url}") urls')
+    } --pname ${pname} --filename ${file}
     mv ${file} $out
   ''
diff --git a/pkgs/build-support/fetchpypilegacy/tests.nix b/pkgs/build-support/fetchpypilegacy/tests.nix
index b16325b96b7e..3edfd646e942 100644
--- a/pkgs/build-support/fetchpypilegacy/tests.nix
+++ b/pkgs/build-support/fetchpypilegacy/tests.nix
@@ -1,4 +1,5 @@
-{ testers, fetchPypiLegacy, ... }: {
+{ testers, fetchPypiLegacy, ... }:
+{
   # Tests that we can send custom headers with spaces in them
   fetchSimple = testers.invalidateFetcherByDrvHash fetchPypiLegacy {
     pname = "requests";
