From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository (fixed)
Date: Tue, 02 Apr 2024 03:51:36 +0000
Message-ID: <300313.c2031023142@nixpkgs.nixlore.dev>
In-Reply-To: <300313@nixpkgs.nixlore.dev>
References: <300313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300313#issuecomment-2031023142
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

results from various permutations of the change. diffs below.
median of 11 runs from.
```
curl -L https://raw.githubusercontent.com/NixOS/ofborg/released/ofborg/src/outpaths.nix|sed 's/"\(aarch\|x86_64-darwin\)/#&/' > outpaths.nix
NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=results/$run-stats$i.json GC_INITIAL_HEAP_SIZE=4g nix-env -f outpaths.nix -qaP --no-name --out-path --argstr path $PWD/. --arg checkMeta true --show-trace > /dev/null
```
|          name          |   baseline    | prlist % | prlist11 % | prlist2 % | prlist3 % | prlist4 % | prlist6 % |
|------------------------|--------------:|---------:|-----------:|----------:|----------:|----------:|----------:|
| cpuTime                | 128.21        | -0.27    | -0.94      | 0.3       | -0.39     | -0.2      | -0.93     |
| envs.bytes             | 6500151112.0  | 0.22     | 0.11       | 0.21      | 0.23      | 0.22      | 0.18      |
| envs.elements          | 341667635.0   | 0.2      | 0.11       | 0.19      | 0.23      | 0.21      | 0.18      |
| envs.number            | 235425627.0   | 0.24     | 0.11       | 0.22      | 0.22      | 0.22      | 0.18      |
| gc.heapSize            | 19532808192.0 | -0.09    | 0.0        | -0.09     | -0.09     | -0.09     | 0.0       |
| gc.totalBytes          | 39995442576.0 | 0.24     | 0.19       | 0.23      | 0.24      | 0.24      | 0.23      |
| list.bytes             | 762081056.0   | 0.12     | 0.01       | 0.08      | 0.08      | 0.08      | 0.08      |
| list.concats           | 17115912.0    | 0.0      | 0.0        | 0.0       | 0.0       | 0.0       | 0.0       |
| list.elements          | 95260132.0    | 0.12     | 0.01       | 0.08      | 0.08      | 0.08      | 0.08      |
| nrAvoided              | 272612023.0   | 0.19     | 0.1        | 0.15      | 0.17      | 0.14      | 0.17      |
| nrFunctionCalls        | 217154209.0   | 0.24     | 0.1        | 0.23      | 0.19      | 0.19      | 0.15      |
| nrLookups              | 109933236.0   | 0.42     | 0.39       | 0.39      | 0.39      | 0.39      | 0.39      |
| nrOpUpdateValuesCopied | 605984516.0   | 0.12     | 0.12       | 0.12      | 0.12      | 0.12      | 0.12      |
| nrOpUpdates            | 28428461.0    | 0.53     | 0.53       | 0.53      | 0.53      | 0.53      | 0.53      |
| nrPrimOpCalls          | 121479871.0   | 0.27     | 0.07       | 0.16      | 0.16      | 0.16      | 0.22      |
| nrThunks               | 334647453.0   | 0.34     | 0.24       | 0.31      | 0.35      | 0.35      | 0.33      |
| sets.bytes             | 13825998032.0 | 0.22     | 0.22       | 0.22      | 0.22      | 0.22      | 0.22      |
| sets.elements          | 810928496.0   | 0.19     | 0.19       | 0.19      | 0.19      | 0.19      | 0.19      |
| sets.number            | 53196381.0    | 0.63     | 0.63       | 0.63      | 0.63      | 0.63      | 0.63      |
| sizes.Attr             | 16.0          | 0.0      | 0.0        | 0.0       | 0.0       | 0.0       | 0.0       |
| sizes.Bindings         | 16.0          | 0.0      | 0.0        | 0.0       | 0.0       | 0.0       | 0.0       |
| sizes.Env              | 16.0          | 0.0      | 0.0        | 0.0       | 0.0       | 0.0       | 0.0       |
| sizes.Value            | 24.0          | 0.0      | 0.0        | 0.0       | 0.0       | 0.0       | 0.0       |
| symbols.bytes          | 2326781.0     | 0.0      | 0.0        | 0.0       | 0.0       | 0.0       | 0.0       |
| symbols.number         | 167519.0      | 0.0      | 0.0        | 0.0       | 0.0       | 0.0       | 0.0       |
| values.bytes           | 10257889848.0 | 0.32     | 0.23       | 0.29      | 0.33      | 0.33      | 0.31      |
| values.number          | 427412077.0   | 0.32     | 0.23       | 0.29      | 0.33      | 0.33      | 0.31      |

|   name   | geomean |
|----------|--------:|
| prlist11 | 0.13    |
| prlist6  | 0.21    |
| prlist2  | 0.22    |
| prlist4  | 0.22    |
| prlist5  | 0.23    |
| prlist3  | 0.23    |
| prlist   | 0.25    |

using 127c06803636f1e2c1de2e63bd767cf39f8d6c2c
prlist.diff
```diff
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 1cd1ae6dd72e..c092063a03e8 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -10,7 +10,9 @@ let
     concatMapStrings
     concatMapStringsSep
     concatStrings
+    filter
     findFirst
+    head
     isDerivation
     length
     concatMap
@@ -303,6 +305,10 @@ let
       (listOf str)
       str
     ];
+    repository = union [
+      (listOf str)
+      str
+    ];
     downloadPage = str;
     changelog = union [
       (listOf str)
@@ -440,6 +446,22 @@ let
     # -----
     else { valid = "yes"; });
 
+  # get the default value for the meta.repository field.
+  # the fetchFrom* fetchers set src.meta.homepage
+  getRepository = let
+    getSrcs = attrs:
+      filter (src: src ? meta.homepage)
+        (if attrs ? src
+         then [ attrs.src ]
+         else optionals (attrs ? srcs && isList attrs.srcs) attrs.srcs);
+    getHomePages = map (src: src.meta.homepage);
+    unlist = list:
+      # the following line should show up in the stack trace is src doesn't eval
+      # HINT: try adding meta.repository to your package if it fails to eval
+      if length list == 1
+      then head list
+      else list;
+    in attrs: unlist (getHomePages (getSrcs attrs));
 
   # The meta attribute is passed in the resulting attribute set,
   # but it's not part of the actual derivation, i.e., it's not
@@ -452,8 +474,9 @@ let
     let
       outputs = attrs.outputs or [ "out" ];
       hasOutput = out: builtins.elem out outputs;
-    in
-    {
+    in {
+      repository = getRepository attrs;
+
       # `name` derivation attribute includes cross-compilation cruft,
       # is under assert, and is sanitized.
       # Let's have a clean always accessible version here.
```
prlist2.diff
```diff
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 1cd1ae6dd72e..a28f0c342ecd 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -10,7 +10,9 @@ let
     concatMapStrings
     concatMapStringsSep
     concatStrings
+    filter
     findFirst
+    head
     isDerivation
     length
     concatMap
@@ -303,6 +305,10 @@ let
       (listOf str)
       str
     ];
+    repository = union [
+      (listOf str)
+      str
+    ];
     downloadPage = str;
     changelog = union [
       (listOf str)
@@ -440,6 +446,20 @@ let
     # -----
     else { valid = "yes"; });
 
+  # get the default value for the meta.repository field.
+  # the fetchFrom* fetchers set src.meta.homepage
+  getRepository = let
+    getSrcs = attrs:
+      if attrs ? src
+      then
+        [ attrs.src ]
+      else
+        filter (src: src ? meta.homepage) attrs.srcs;
+    getHomePages = map (src: src.meta.homepage);
+    unlist = list:
+      if length list == 1 then head list
+      else list;
+    in attrs: unlist (getHomePages (getSrcs attrs));
 
   # The meta attribute is passed in the resulting attribute set,
   # but it's not part of the actual derivation, i.e., it's not
@@ -452,8 +472,9 @@ let
     let
       outputs = attrs.outputs or [ "out" ];
       hasOutput = out: builtins.elem out outputs;
-    in
-    {
+    in {
+      repository = optionals (attrs ? src.meta.homepage || attrs ? srcs && isList attrs.srcs && any (src: src ? meta.homepage) attrs.srcs) (getRepository attrs);
+
       # `name` derivation attribute includes cross-compilation cruft,
       # is under assert, and is sanitized.
       # Let's have a clean always accessible version here.
```
prlist3.diff
```diff
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 1cd1ae6dd72e..4c1f6ce8e81f 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -10,7 +10,9 @@ let
     concatMapStrings
     concatMapStringsSep
     concatStrings
+    filter
     findFirst
+    head
     isDerivation
     length
     concatMap
@@ -303,6 +305,10 @@ let
       (listOf str)
       str
     ];
+    repository = union [
+      (listOf str)
+      str
+    ];
     downloadPage = str;
     changelog = union [
       (listOf str)
@@ -452,8 +457,17 @@ let
     let
       outputs = attrs.outputs or [ "out" ];
       hasOutput = out: builtins.elem out outputs;
-    in
-    {
+    in {
+      repository = let
+        srcs =
+          if attrs ? src then [ attrs.src ]
+          else filter (src: src ? meta.homepage) attrs.srcs;
+        unlist = list:
+          if length list == 1 then head list
+          else list;
+        hasRep = attrs ? src.meta.homepage || attrs ? srcs && isList attrs.srcs && any (src: src ? meta.homepage) attrs.srcs;
+        in optionals hasRep (unlist (map (src: src.meta.homepage) srcs));
+
       # `name` derivation attribute includes cross-compilation cruft,
       # is under assert, and is sanitized.
       # Let's have a clean always accessible version here.
```
prlist4.diff
```diff
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 1cd1ae6dd72e..7895b1b2f5b9 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -10,7 +10,9 @@ let
     concatMapStrings
     concatMapStringsSep
     concatStrings
+    filter
     findFirst
+    head
     isDerivation
     length
     concatMap
@@ -303,6 +305,10 @@ let
       (listOf str)
       str
     ];
+    repository = union [
+      (listOf str)
+      str
+    ];
     downloadPage = str;
     changelog = union [
       (listOf str)
@@ -452,8 +457,16 @@ let
     let
       outputs = attrs.outputs or [ "out" ];
       hasOutput = out: builtins.elem out outputs;
-    in
-    {
+    in {
+      repository = let
+        srcs =
+          if attrs ? src then [ attrs.src ]
+          else filter (src: src ? meta.homepage) attrs.srcs;
+        unlist = list:
+          if length list == 1 then head list
+          else list;
+        in optionals (attrs ? src.meta.homepage || attrs ? srcs && isList attrs.srcs && any (src: src ? meta.homepage) attrs.srcs) (unlist (map (src: src.meta.homepage) srcs));
+
       # `name` derivation attribute includes cross-compilation cruft,
       # is under assert, and is sanitized.
       # Let's have a clean always accessible version here.
```
prlist6.diff
```diff
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 1cd1ae6dd72e..2f55bb36e67b 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -10,7 +10,9 @@ let
     concatMapStrings
     concatMapStringsSep
     concatStrings
+    filter
     findFirst
+    head
     isDerivation
     length
     concatMap
@@ -303,6 +305,10 @@ let
       (listOf str)
       str
     ];
+    repository = union [
+      (listOf str)
+      str
+    ];
     downloadPage = str;
     changelog = union [
       (listOf str)
@@ -452,8 +458,20 @@ let
     let
       outputs = attrs.outputs or [ "out" ];
       hasOutput = out: builtins.elem out outputs;
-    in
-    {
+    in {
+      repository = let
+        srcs =
+          if attrs ? src.meta.homepage
+          then [ attrs.src ]
+          else if attrs ? srcs && isList attrs.srcs
+          then filter (src: src ? meta.homepage) attrs.srcs
+          else [];
+        unlist = list:
+          if length list == 1
+          then head list
+          else list;
+        in unlist (map (src: src.meta.homepage) srcs);
+
       # `name` derivation attribute includes cross-compilation cruft,
       # is under assert, and is sanitized.
       # Let's have a clean always accessible version here.
```
prlist11.diff
```diff
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 1cd1ae6dd72e..f1f486b115a8 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -10,7 +10,9 @@ let
     concatMapStrings
     concatMapStringsSep
     concatStrings
+    filter
     findFirst
+    head
     isDerivation
     length
     concatMap
@@ -39,6 +41,11 @@ let
     toPretty
   ;
 
+  unlist = list:
+  if length list == 1
+  then head list
+  else list;
+
   # If we're in hydra, we can dispense with the more verbose error
   # messages and make problems easier to spot.
   inHydra = config.inHydra or false;
@@ -303,6 +310,10 @@ let
       (listOf str)
       str
     ];
+    repository = union [
+      (listOf str)
+      str
+    ];
     downloadPage = str;
     changelog = union [
       (listOf str)
@@ -452,8 +463,14 @@ let
     let
       outputs = attrs.outputs or [ "out" ];
       hasOutput = out: builtins.elem out outputs;
-    in
-    {
+    in {
+      repository =
+        if attrs ? src.meta.homepage
+        then attrs.src.meta.homepage
+        else if attrs ? srcs && isList attrs.srcs
+        then unlist (map (src: src.meta.homepage) (filter (src: src ? meta.homepage) attrs.srcs))
+        else [];
+
       # `name` derivation attribute includes cross-compilation cruft,
       # is under assert, and is sanitized.
       # Let's have a clean always accessible version here.
```
table generated using duckdb 0.10.1
```
(cd results; duckdb -markdown < ~/gentable.sql)
```
gentable.sql
```sql
with
data as (
select
  -- json files named as {name}-stats[0-9]+.json in current directory
  -- and name will be used as the column name and median value chosen
  regexp_replace(filename, '-stats[0-9]+.json$', '') as run,
  cpuTime,
  nrAvoided,
  nrFunctionCalls,
  nrLookups,
  nrOpUpdateValuesCopied,
  nrOpUpdates,
  nrPrimOpCalls,
  nrThunks,
  envs.bytes as "envs.bytes",
  envs.elements as "envs.elements",
  envs.number as "envs.number",
  gc.heapSize as "gc.heapSize",
  gc.totalBytes as "gc.totalBytes",
  list.bytes as "list.bytes",
  list.concats as "list.concats",
  list.elements as "list.elements",
  sets.bytes as "sets.bytes",
  sets.elements as "sets.elements",
  sets.number as "sets.number",
  sizes.Attr as "sizes.Attr",
  sizes.Bindings as "sizes.Bindings",
  sizes.Env as "sizes.Env",
  sizes.Value as "sizes.Value",
  symbols.bytes as "symbols.bytes",
  symbols.number as "symbols.number",
  values.bytes as "values.bytes",
  values.number as "values.number",
from
  read_json('*.json', filename=true)
),
med as (
select
  run,
  median(columns(* exclude run)) as "\0"
from
  data
group by
  run
),
res as (
select
  run,
  name,
  value
from (unpivot med on (* exclude run))
)
select
  name,
  round(baseline, 2) as baseline,
  round(100 * (columns(* exclude (name, baseline))-baseline)/baseline,2) as "\0 %"
  -- only one value, so last doesn't matter but pivot requires an aggregate
from (pivot res on run using last(value) order by name);
```
