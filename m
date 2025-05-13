From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ci/eval/release-checks: init
Date: Tue, 13 May 2025 19:10:46 +0000
Message-ID: <406825.patch.03682f30e544@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825/commits/03682f30e5441521328267773b55bfb1470f7310
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change reimplements `pkgs/top-level/nixpkgs-basic-release-checks.nix`
using the chunked evaluator function, in order for it to be efficient
enough to run in CI.
---
 ci/eval/default.nix                           | 57 ++++++++++++++--
 ci/eval/release-checks.nix                    | 66 +++++++++++++++++++
 pkgs/top-level/release-attrpaths-parallel.nix |  8 ++-
 pkgs/top-level/release-outpaths.nix           |  5 +-
 pkgs/top-level/release.nix                    | 17 ++++-
 5 files changed, 143 insertions(+), 10 deletions(-)
 create mode 100644 ci/eval/release-checks.nix

diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index d6f94926742f..63e8aaf36bd9 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -35,17 +35,23 @@ let
 
   supportedSystems = builtins.fromJSON (builtins.readFile ../supportedSystems.json);
 
+  abortSource = builtins.toFile "dont-use-nix-path-in-nixpkgs.nix" ''
+    builtins.abort "Illegal use of <nixpkgs> in Nixpkgs"
+  '';
+
   attrpathsSuperset =
     {
       evalSystem,
+      nixpkgsPath ? nixpkgs,
     }:
     runCommand "attrpaths-superset.json"
       {
-        src = nixpkgs;
+        src = nixpkgsPath;
         nativeBuildInputs = [
           nix
           time
         ];
+        env.NIX_PATH = "nixpkgs=${abortSource}";
       }
       ''
         export NIX_STATE_DIR=$(mktemp -d)
@@ -69,13 +75,22 @@ let
       # because `--argstr system` would only be passed to the ci/default.nix file!
       evalSystem,
       # The path to the `paths.json` file from `attrpathsSuperset`
-      attrpathFile ? "${attrpathsSuperset { inherit evalSystem; }}/paths.json",
+      attrpathFile ? "${attrpathsSuperset { inherit evalSystem nixpkgsPath; }}/paths.json",
+      nixpkgsPath ? nixpkgs,
       # The number of attributes per chunk, see ./README.md for more info.
       chunkSize,
       checkMeta ? true,
 
       # Don't try to eval packages marked as broken.
       includeBroken ? false,
+
+      # This is a misnomer, as we still catch and detect packages that aren't in a
+      # package's `meta.platforms`, but we still want to try and eval it to make
+      # sure that we can even get to the unsupported `throw`. (See
+      # https://github.com/NixOS/nixpkgs/pull/406207 as an example where the broken
+      # `throw` wasn't reached, therefore breaking `nixpkgs-review`.)
+      includeUnsupported ? true,
+
       # Whether to just evaluate a single chunk for quick testing
       quickTest ? false,
     }:
@@ -93,12 +108,13 @@ let
         set +e
         command time -o "$outputDir/timestats/$myChunk" \
           -f "Chunk $myChunk on $system done [%MKB max resident, %Es elapsed] %C" \
-          nix-env -f "${nixpkgs}/pkgs/top-level/release-attrpaths-parallel.nix" \
+          nix-env -f "${nixpkgsPath}/pkgs/top-level/release-attrpaths-parallel.nix" \
           --eval-system "$system" \
           --option restrict-eval true \
           --option allow-import-from-derivation false \
           --query --available \
           --no-name --attr-path --out-path \
+          --meta --json \
           --show-trace \
           --arg chunkSize "$chunkSize" \
           --arg myChunk "$myChunk" \
@@ -106,7 +122,8 @@ let
           --arg systems "[ \"$system\" ]" \
           --arg checkMeta ${lib.boolToString checkMeta} \
           --arg includeBroken ${lib.boolToString includeBroken} \
-          -I ${nixpkgs} \
+          --arg includeUnsupported ${lib.boolToString includeUnsupported} \
+          -I ${nixpkgsPath} \
           -I ${attrpathFile} \
           > "$outputDir/result/$myChunk" \
           2> "$outputDir/stderr/$myChunk"
@@ -134,6 +151,7 @@ let
         ];
         env = {
           inherit evalSystem chunkSize;
+          NIX_PATH = "nixpkgs=${abortSource}";
         };
       }
       ''
@@ -192,7 +210,22 @@ let
 
         # Make sure the glob doesn't break when there's no files
         shopt -s nullglob
-        cat "$chunkOutputDir"/result/* > $out/paths
+
+        cat "$chunkOutputDir"/result/* | jq -r '
+          to_entries[]
+          | select(.value.meta.unsupported | not)
+          | .key + " " +
+            .value.outputs as $outputs
+            | $outputs
+            | to_entries
+            | map(select(.key != "out") | .key + "=" + .value)
+            | join(";")
+            + if $outputs.out then
+                (if $outputs | length == 1 then "" else ";" end) + $outputs.out
+              else
+                ""
+              end
+        ' > $out/paths
         cat "$chunkOutputDir"/stats/* > $out/stats.jsonstream
       '';
 
@@ -278,6 +311,16 @@ let
       ;
   };
 
+  releaseChecks = import ./release-checks.nix {
+    inherit
+      lib
+      runCommand
+      nixpkgs
+      singleSystem
+      linkFarm
+      ;
+  };
+
   full =
     {
       # Whether to evaluate on a specific set of systems, by default all are evaluated
@@ -303,11 +346,11 @@ let
 in
 {
   inherit
-    attrpathsSuperset
     singleSystem
     combine
     compare
-    # The above three are used by separate VMs in a GitHub workflow,
+    releaseChecks
+    # The above four are used by separate VMs in a GitHub workflow,
     # while the below is intended for testing on a single local machine
     full
     ;
diff --git a/ci/eval/release-checks.nix b/ci/eval/release-checks.nix
new file mode 100644
index 000000000000..209704c45c19
--- /dev/null
+++ b/ci/eval/release-checks.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  runCommand,
+  nixpkgs,
+  singleSystem,
+  linkFarm,
+}:
+
+let
+  nixpkgs' = builtins.path {
+    name = "nixpkgs-prime";
+    path = nixpkgs;
+  };
+in
+{
+  evalSystem,
+  chunkSize,
+  firstEval ? singleSystem { inherit evalSystem chunkSize; },
+  secondEval ? singleSystem {
+    inherit evalSystem chunkSize;
+    nixpkgsPath = nixpkgs';
+  },
+}:
+
+let
+  checks = {
+    badFiles = runCommand "bad-files-check" { } ''
+      badFiles=$(find ${nixpkgs}/pkgs -type f -name '*.nix' -print | xargs grep -l '^[^#]*<nixpkgs/' || true)
+      if [[ -n $badFiles ]]; then
+        echo "Nixpkgs is not allowed to use <nixpkgs> to refer to itself."
+        echo "The offending files: $badFiles"
+        exit 1
+      fi
+
+      touch "$out"
+    '';
+
+    conflictingPaths = runCommand "conflicting-files-check" { } ''
+      conflictingPaths=$(find ${nixpkgs} | awk '{ print $1 " " tolower($1) }' | sort -k2 | uniq -D -f 1 | cut -d ' ' -f 1)
+      if [[ -n $conflictingPaths ]]; then
+        echo "Files in nixpkgs must not vary only by case"
+        echo "The offending paths: $conflictingPaths"
+        exit 1
+      fi
+
+      touch "$out"
+    '';
+
+    evalPurity = runCommand "eval-purity-check" { } ''
+      if ! diff -u ${firstEval}/paths ${secondEval}/paths; then
+        echo
+        echo "Error: Nixpkgs evaluation depends on Nixpkgs path"
+        exit 1
+      fi
+
+      touch "$out"
+    '';
+  };
+in
+(linkFarm "release-checks-${evalSystem}" (
+  lib.mapAttrsToList (_: check: {
+    inherit (check) name;
+    path = check;
+  }) checks
+))
+// checks
diff --git a/pkgs/top-level/release-attrpaths-parallel.nix b/pkgs/top-level/release-attrpaths-parallel.nix
index 46d10c6a9504..fdc1ab03d5b0 100644
--- a/pkgs/top-level/release-attrpaths-parallel.nix
+++ b/pkgs/top-level/release-attrpaths-parallel.nix
@@ -9,6 +9,7 @@
   myChunk,
   checkMeta,
   includeBroken,
+  includeUnsupported ? false,
   systems,
 }:
 
@@ -18,7 +19,12 @@ let
 
   unfiltered = import ./release-outpaths.nix {
     inherit path;
-    inherit checkMeta includeBroken systems;
+    inherit
+      checkMeta
+      includeBroken
+      includeUnsupported
+      systems
+      ;
   };
 
   # Turns the unfiltered recursive attribute set into one that is limited to myAttrpaths
diff --git a/pkgs/top-level/release-outpaths.nix b/pkgs/top-level/release-outpaths.nix
index 731c65da73e3..2ac55148a97d 100644
--- a/pkgs/top-level/release-outpaths.nix
+++ b/pkgs/top-level/release-outpaths.nix
@@ -12,6 +12,9 @@
   # used by pkgs/top-level/release-attrnames-superset.nix
   attrNamesOnly ? false,
 
+  # used by pkgs/top-level/release-attrpaths-parallel.nix
+  includeUnsupported ? false,
+
   # Set this to `null` to build for builtins.currentSystem only
   systems ? builtins.fromJSON (builtins.readFile ../../ci/supportedSystems.json),
 }:
@@ -21,7 +24,7 @@ let
     import (path + "/pkgs/top-level/release.nix")
       # Compromise: accuracy vs. resources needed for evaluation.
       {
-        inherit attrNamesOnly;
+        inherit attrNamesOnly includeUnsupported;
         supportedSystems = if systems == null then [ builtins.currentSystem ] else systems;
         nixpkgsArgs = {
           config = {
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 7126252d7976..7ca42a17166f 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -62,6 +62,16 @@
   # pkgs/top-level/.
   #
   attrNamesOnly ? false,
+
+  # This flag, if set to true, will inhibit the use of
+  # `release-lib.packagePlatforms`, instead always
+  # returning `supportedSystems`. This is so that
+  # we can properly test that unsupported platforms
+  # eval up to the point of being marked as unsupported.
+  #
+  # Like `attrNamesOnly`, the behavior of this flag may
+  # change at any time.
+  includeUnsupported ? false,
 }:
 
 let
@@ -348,7 +358,12 @@ let
   jobs =
     let
       packagePlatforms = release-lib.recursiveMapPackages (
-        if attrNamesOnly then id else release-lib.getPlatforms
+        if attrNamesOnly then
+          id
+        else if includeUnsupported then
+          drv: drv.meta.hydraPlatforms or supportedSystems
+        else
+          release-lib.getPlatforms
       );
       packageJobs = packagePlatforms pkgs // {
         haskell.compiler = packagePlatforms pkgs.haskell.compiler;
