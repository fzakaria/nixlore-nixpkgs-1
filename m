From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages_8_20: fix sort instability
Date: Sun, 22 Jun 2025 09:33:16 +0000
Message-ID: <418946.patch.6c20e5b29d01@nixpkgs.nixlore.dev>
In-Reply-To: <418946@nixpkgs.nixlore.dev>
References: <418946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418946/commits/6c20e5b29d0140e00daefbd0130c52bfec8a1311
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `builtins.sort` is not guaranteed to produce stable
results across `nix` implementations or even `std::sort` implementations.

With a small patch from https://github.com/NixOS/nix/issues/12106#issuecomment-2562897421
`nix` shows predicate instability as:

    $ nix eval --impure --expr 'with import ./. {};  coqPackages_8_20' --show-trace
    error:
       … while evaluating the attribute 'coqPackages_8_20'
    ...
       … while calling the 'sort' builtin
         at pkgs/development/coq-modules/metacoq/default.nix:13:48:
           12|   owner = "MetaCoq";
           13|   defaultVersion = lib.switch coq.coq-version (lib.lists.sort (x: y: lib.versions.isLe x.out y.out) (
             |                                                ^
           14|     lib.mapAttrsToList (out: case: { inherit case out; }) {

       error: !(a < a) assert failed

The fix is to use strict `<` comparison rather than non-strict `<=` one.
---
 pkgs/development/coq-modules/bignums/default.nix              | 2 +-
 pkgs/development/coq-modules/coq-elpi/default.nix             | 2 +-
 pkgs/development/coq-modules/coqeal/default.nix               | 2 +-
 pkgs/development/coq-modules/coquelicot/default.nix           | 2 +-
 pkgs/development/coq-modules/deriving/default.nix             | 2 +-
 pkgs/development/coq-modules/dpdgraph/default.nix             | 2 +-
 pkgs/development/coq-modules/equations/default.nix            | 2 +-
 pkgs/development/coq-modules/extructures/default.nix          | 2 +-
 pkgs/development/coq-modules/flocq/default.nix                | 2 +-
 pkgs/development/coq-modules/fourcolor/default.nix            | 2 +-
 pkgs/development/coq-modules/gaia/default.nix                 | 2 +-
 pkgs/development/coq-modules/graph-theory/default.nix         | 2 +-
 pkgs/development/coq-modules/hierarchy-builder/default.nix    | 2 +-
 pkgs/development/coq-modules/hydra-battles/default.nix        | 2 +-
 pkgs/development/coq-modules/interval/default.nix             | 2 +-
 pkgs/development/coq-modules/iris/default.nix                 | 2 +-
 pkgs/development/coq-modules/itauto/default.nix               | 2 +-
 pkgs/development/coq-modules/jasmin/default.nix               | 2 +-
 pkgs/development/coq-modules/json/default.nix                 | 4 ++--
 pkgs/development/coq-modules/mathcomp-abel/default.nix        | 2 +-
 .../coq-modules/mathcomp-algebra-tactics/default.nix          | 2 +-
 pkgs/development/coq-modules/mathcomp-analysis/default.nix    | 2 +-
 pkgs/development/coq-modules/mathcomp-bigenough/default.nix   | 2 +-
 pkgs/development/coq-modules/mathcomp-finmap/default.nix      | 2 +-
 pkgs/development/coq-modules/mathcomp-infotheo/default.nix    | 2 +-
 pkgs/development/coq-modules/mathcomp-tarjan/default.nix      | 2 +-
 pkgs/development/coq-modules/mathcomp-word/default.nix        | 2 +-
 pkgs/development/coq-modules/mathcomp-zify/default.nix        | 2 +-
 pkgs/development/coq-modules/mathcomp/default.nix             | 4 ++--
 pkgs/development/coq-modules/metacoq/default.nix              | 2 +-
 pkgs/development/coq-modules/multinomials/default.nix         | 2 +-
 pkgs/development/coq-modules/odd-order/default.nix            | 2 +-
 pkgs/development/coq-modules/reglang/default.nix              | 2 +-
 pkgs/development/coq-modules/relation-algebra/default.nix     | 2 +-
 pkgs/development/coq-modules/simple-io/default.nix            | 2 +-
 pkgs/development/coq-modules/ssprove/default.nix              | 2 +-
 pkgs/development/coq-modules/stdpp/default.nix                | 2 +-
 37 files changed, 39 insertions(+), 39 deletions(-)

diff --git a/pkgs/development/coq-modules/bignums/default.nix b/pkgs/development/coq-modules/bignums/default.nix
index 6d38525921cf..c16c2552ea0f 100644
--- a/pkgs/development/coq-modules/bignums/default.nix
+++ b/pkgs/development/coq-modules/bignums/default.nix
@@ -13,7 +13,7 @@
   inherit version;
   defaultVersion =
     with lib.versions;
-    lib.switch coq.coq-version (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch coq.coq-version (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: case: { inherit case out; }) {
         "9.0.0+rocq${coq.coq-version}" = range "9.0" "9.0";
         "9.0.0+coq${coq.coq-version}" = range "8.13" "8.20";
diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index baa817b33138..073e81825687 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -39,7 +39,7 @@ let
     inherit version;
     defaultVersion =
       with lib.versions;
-      lib.switch coq.coq-version (lib.lists.sort (x: y: lib.versions.isLe x.out y.out) (
+      lib.switch coq.coq-version (lib.lists.sort (x: y: lib.versions.isLt x.out y.out) (
         lib.mapAttrsToList (out: case: { inherit case out; }) {
           "2.5.2" = range "8.20" "9.0";
           "2.0.1" = "8.19";
diff --git a/pkgs/development/coq-modules/coqeal/default.nix b/pkgs/development/coq-modules/coqeal/default.nix
index 7b0d58845adb..69c6b92c5c2b 100644
--- a/pkgs/development/coq-modules/coqeal/default.nix
+++ b/pkgs/development/coq-modules/coqeal/default.nix
@@ -24,7 +24,7 @@ let
           mc
         ];
       in
-      lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+      lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
         lib.mapAttrsToList (out: cases: { inherit cases out; }) {
           "2.1.0" = cmc (range "8.20" "9.0") (isGe "2.3.0");
           "2.0.3" = cmc (range "8.16" "8.20") (isGe "2.1.0");
diff --git a/pkgs/development/coq-modules/coquelicot/default.nix b/pkgs/development/coq-modules/coquelicot/default.nix
index 274f41d111ad..418cfc79ef77 100644
--- a/pkgs/development/coq-modules/coquelicot/default.nix
+++ b/pkgs/development/coq-modules/coquelicot/default.nix
@@ -15,7 +15,7 @@ mkCoqDerivation {
   inherit version;
   defaultVersion =
     with lib.versions;
-    lib.switch coq.coq-version (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch coq.coq-version (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: case: { inherit case out; }) {
         "3.4.3" = range "8.12" "9.0";
         "3.4.2" = range "8.12" "8.20";
diff --git a/pkgs/development/coq-modules/deriving/default.nix b/pkgs/development/coq-modules/deriving/default.nix
index 0dffe5e50e41..cf7f2104c9c9 100644
--- a/pkgs/development/coq-modules/deriving/default.nix
+++ b/pkgs/development/coq-modules/deriving/default.nix
@@ -20,7 +20,7 @@ mkCoqDerivation {
         mc
       ];
     in
-    lib.switch [ coq.coq-version ssreflect.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version ssreflect.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "0.2.2" = cmc (range "8.17" "9.0") (range "2.0.0" "2.4.0");
         "0.2.1" = cmc (range "8.17" "9.0") (range "2.0.0" "2.3.0");
diff --git a/pkgs/development/coq-modules/dpdgraph/default.nix b/pkgs/development/coq-modules/dpdgraph/default.nix
index d48290887f22..c0a326bfddcb 100644
--- a/pkgs/development/coq-modules/dpdgraph/default.nix
+++ b/pkgs/development/coq-modules/dpdgraph/default.nix
@@ -15,7 +15,7 @@ mkCoqDerivation {
   owner = "Karmaki";
   repo = "coq-dpdgraph";
   inherit version;
-  defaultVersion = lib.switch coq.coq-version (lib.lists.sort (x: y: lib.versions.isLe x.out y.out) (
+  defaultVersion = lib.switch coq.coq-version (lib.lists.sort (x: y: lib.versions.isLt x.out y.out) (
     lib.mapAttrsToList (out: case: { inherit case out; }) {
       "1.0+8.20" = "8.20";
       "1.0+8.19" = "8.19";
diff --git a/pkgs/development/coq-modules/equations/default.nix b/pkgs/development/coq-modules/equations/default.nix
index 0ab9f55039ed..7f45d845d585 100644
--- a/pkgs/development/coq-modules/equations/default.nix
+++ b/pkgs/development/coq-modules/equations/default.nix
@@ -12,7 +12,7 @@
   repo = "Coq-Equations";
   opam-name = "rocq-equations";
   inherit version;
-  defaultVersion = lib.switch coq.coq-version (lib.lists.sort (x: y: lib.versions.isLe x.out y.out) (
+  defaultVersion = lib.switch coq.coq-version (lib.lists.sort (x: y: lib.versions.isLt x.out y.out) (
     lib.mapAttrsToList (out: case: { inherit case out; }) {
       "1.3.1+9.0" = "9.0";
       "1.3.1+8.20" = "8.20";
diff --git a/pkgs/development/coq-modules/extructures/default.nix b/pkgs/development/coq-modules/extructures/default.nix
index 0635ea5f05e2..08a9e95b65f7 100644
--- a/pkgs/development/coq-modules/extructures/default.nix
+++ b/pkgs/development/coq-modules/extructures/default.nix
@@ -20,7 +20,7 @@
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp-boot.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp-boot.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "0.5.0" = cmc (range "8.17" "9.0") (range "2.0.0" "2.4.0");
         "0.4.0" = cmc (range "8.17" "8.20") (range "2.0.0" "2.3.0");
diff --git a/pkgs/development/coq-modules/flocq/default.nix b/pkgs/development/coq-modules/flocq/default.nix
index 9f83232d6504..8d89ffa040be 100644
--- a/pkgs/development/coq-modules/flocq/default.nix
+++ b/pkgs/development/coq-modules/flocq/default.nix
@@ -15,7 +15,7 @@ mkCoqDerivation {
   inherit version;
   defaultVersion =
     with lib.versions;
-    lib.switch coq.coq-version (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch coq.coq-version (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: case: { inherit case out; }) {
         "4.2.1" = range "8.15" "9.0";
         "4.2.0" = range "8.14" "8.20";
diff --git a/pkgs/development/coq-modules/fourcolor/default.nix b/pkgs/development/coq-modules/fourcolor/default.nix
index 10f11f7f236b..9b45aa19dbfd 100644
--- a/pkgs/development/coq-modules/fourcolor/default.nix
+++ b/pkgs/development/coq-modules/fourcolor/default.nix
@@ -29,7 +29,7 @@ mkCoqDerivation {
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "1.4.1" = cmc (isGe "8.16") (isGe "2.0");
         "1.3.0" = cmc (isGe "8.16") "2.0.0";
diff --git a/pkgs/development/coq-modules/gaia/default.nix b/pkgs/development/coq-modules/gaia/default.nix
index 3157176a6e4b..ab5654dbde3f 100644
--- a/pkgs/development/coq-modules/gaia/default.nix
+++ b/pkgs/development/coq-modules/gaia/default.nix
@@ -29,7 +29,7 @@ mkCoqDerivation {
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "2.3" = cmc (range "8.16" "9.0") (range "2.0" "2.4");
         "2.2" = cmc (range "8.16" "9.0") (range "2.0" "2.3");
diff --git a/pkgs/development/coq-modules/graph-theory/default.nix b/pkgs/development/coq-modules/graph-theory/default.nix
index ab4eb73fc7e9..c3facdb99457 100644
--- a/pkgs/development/coq-modules/graph-theory/default.nix
+++ b/pkgs/development/coq-modules/graph-theory/default.nix
@@ -31,7 +31,7 @@ mkCoqDerivation {
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "0.9.6" = cmc (range "8.18" "9.0") (range "2.0.0" "2.4.0");
         "0.9.4" = cmc (range "8.16" "8.19") (range "2.0.0" "2.3.0");
diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
index fc57e1b44834..f20b38a1365c 100644
--- a/pkgs/development/coq-modules/hierarchy-builder/default.nix
+++ b/pkgs/development/coq-modules/hierarchy-builder/default.nix
@@ -15,7 +15,7 @@ let
     inherit version;
     defaultVersion =
       with lib.versions;
-      lib.switch coq.coq-version (lib.lists.sort (x: y: isLe x.out y.out) (
+      lib.switch coq.coq-version (lib.lists.sort (x: y: isLt x.out y.out) (
         lib.mapAttrsToList (out: case: { inherit case out; }) {
           "1.9.1" = range "8.20" "9.0";
           "1.8.0" = range "8.19" "8.20";
diff --git a/pkgs/development/coq-modules/hydra-battles/default.nix b/pkgs/development/coq-modules/hydra-battles/default.nix
index 648a6d3229fc..77e31f22184c 100644
--- a/pkgs/development/coq-modules/hydra-battles/default.nix
+++ b/pkgs/development/coq-modules/hydra-battles/default.nix
@@ -20,7 +20,7 @@
   inherit version;
   defaultVersion =
     with lib.versions;
-    lib.switch coq.coq-version (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch coq.coq-version (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: case: { inherit case out; }) {
         "0.9" = range "8.13" "8.16";
         "0.4" = range "8.11" "8.12";
diff --git a/pkgs/development/coq-modules/interval/default.nix b/pkgs/development/coq-modules/interval/default.nix
index 9ed1576170a0..8ba9f99bd806 100644
--- a/pkgs/development/coq-modules/interval/default.nix
+++ b/pkgs/development/coq-modules/interval/default.nix
@@ -19,7 +19,7 @@ mkCoqDerivation rec {
   inherit version;
   defaultVersion =
     with lib.versions;
-    lib.switch coq.coq-version (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch coq.coq-version (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: case: { inherit case out; }) {
         "4.11.1" = range "8.13" "8.20";
         "4.10.0" = range "8.12" "8.19";
diff --git a/pkgs/development/coq-modules/iris/default.nix b/pkgs/development/coq-modules/iris/default.nix
index 7bfdd94d3c27..e0bfd1222d07 100644
--- a/pkgs/development/coq-modules/iris/default.nix
+++ b/pkgs/development/coq-modules/iris/default.nix
@@ -13,7 +13,7 @@ mkCoqDerivation {
   inherit version;
   defaultVersion =
     with lib.versions;
-    lib.switch coq.coq-version (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch coq.coq-version (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: case: { inherit case out; }) {
         "4.3.0" = range "8.19" "9.0";
         "4.2.0" = range "8.18" "8.19";
diff --git a/pkgs/development/coq-modules/itauto/default.nix b/pkgs/development/coq-modules/itauto/default.nix
index e7183563d8d4..659733080900 100644
--- a/pkgs/development/coq-modules/itauto/default.nix
+++ b/pkgs/development/coq-modules/itauto/default.nix
@@ -23,7 +23,7 @@
   inherit version;
   defaultVersion =
     with lib.versions;
-    lib.switch coq.coq-version (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch coq.coq-version (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: case: { inherit case out; }) {
         "8.20.0" = isEq "8.20";
         "8.19.0" = isEq "8.19";
diff --git a/pkgs/development/coq-modules/jasmin/default.nix b/pkgs/development/coq-modules/jasmin/default.nix
index c53ab153f3e9..87b3196c3616 100644
--- a/pkgs/development/coq-modules/jasmin/default.nix
+++ b/pkgs/development/coq-modules/jasmin/default.nix
@@ -21,7 +21,7 @@ mkCoqDerivation {
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "2025.02.0" = cmc (range "8.19" "9.0") (range "2.2" "2.4");
         "2024.07.2" = cmc (isEq "8.18") (isEq "2.2");
diff --git a/pkgs/development/coq-modules/json/default.nix b/pkgs/development/coq-modules/json/default.nix
index b48b8de4ec89..a305ce07402f 100644
--- a/pkgs/development/coq-modules/json/default.nix
+++ b/pkgs/development/coq-modules/json/default.nix
@@ -15,9 +15,9 @@
 
   defaultVersion =
     let
-      inherit (lib.versions) isLe range;
+      inherit (lib.versions) isLt range;
     in
-    lib.switch coq.coq-version (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch coq.coq-version (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: case: { inherit case out; }) {
         "0.2.0" = range "8.14" "9.0";
         "0.1.3" = range "8.14" "8.20";
diff --git a/pkgs/development/coq-modules/mathcomp-abel/default.nix b/pkgs/development/coq-modules/mathcomp-abel/default.nix
index 925cbbdc62a7..8f6c2d966c2e 100644
--- a/pkgs/development/coq-modules/mathcomp-abel/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-abel/default.nix
@@ -25,7 +25,7 @@ mkCoqDerivation {
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "1.2.1" = cmc (range "8.10" "8.16") (range "1.12.0" "1.15.0");
         "1.2.0" = cmc (range "8.10" "8.15") (range "1.12.0" "1.14.0");
diff --git a/pkgs/development/coq-modules/mathcomp-algebra-tactics/default.nix b/pkgs/development/coq-modules/mathcomp-algebra-tactics/default.nix
index fc4cca84b4d0..1492144cd95b 100644
--- a/pkgs/development/coq-modules/mathcomp-algebra-tactics/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-algebra-tactics/default.nix
@@ -26,7 +26,7 @@ mkCoqDerivation {
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp-algebra.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp-algebra.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "1.2.5" = cmc (range "8.20" "9.0") (isGe "2.4");
         "1.2.4" = cmc (range "8.16" "9.0") (isGe "2.0");
diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
index b24c6fa18849..9d0d6c7fe63e 100644
--- a/pkgs/development/coq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
@@ -51,7 +51,7 @@ let
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "1.11.0" = cmc (range "8.20" "9.0") (range "2.1.0" "2.4.0");
         "1.9.0" = cmc (range "8.19" "8.20") (range "2.1.0" "2.3.0");
diff --git a/pkgs/development/coq-modules/mathcomp-bigenough/default.nix b/pkgs/development/coq-modules/mathcomp-bigenough/default.nix
index 357fd97d93cf..96cc841e913a 100644
--- a/pkgs/development/coq-modules/mathcomp-bigenough/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-bigenough/default.nix
@@ -23,7 +23,7 @@ mkCoqDerivation {
   inherit version;
   defaultVersion =
     with lib.versions;
-    lib.switch coq.coq-version (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch coq.coq-version (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: case: { inherit case out; }) {
         "1.0.2" = range "8.10" "9.0";
         "1.0.0" = range "8.5" "8.14";
diff --git a/pkgs/development/coq-modules/mathcomp-finmap/default.nix b/pkgs/development/coq-modules/mathcomp-finmap/default.nix
index 97dd95556200..bdea5c786ac7 100644
--- a/pkgs/development/coq-modules/mathcomp-finmap/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-finmap/default.nix
@@ -23,7 +23,7 @@ mkCoqDerivation {
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp-boot.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp-boot.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "2.2.0" = cmc (range "8.20" "9.0") (range "2.3" "2.4");
         "2.1.0" = cmc (range "8.16" "9.0") (range "2.0" "2.3");
diff --git a/pkgs/development/coq-modules/mathcomp-infotheo/default.nix b/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
index 25d3827a89e3..3667ec845606 100644
--- a/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
@@ -26,7 +26,7 @@
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp-analysis.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp-analysis.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "0.9.3" = cmc (range "8.20" "8.20") (isGe "1.10");
         "0.9.1" = cmc (range "8.19" "8.20") (isGe "1.9");
diff --git a/pkgs/development/coq-modules/mathcomp-tarjan/default.nix b/pkgs/development/coq-modules/mathcomp-tarjan/default.nix
index a8d233af7d3b..1797a97a1f78 100644
--- a/pkgs/development/coq-modules/mathcomp-tarjan/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-tarjan/default.nix
@@ -25,7 +25,7 @@ mkCoqDerivation {
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp-ssreflect.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp-ssreflect.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "1.0.3" = cmc (range "8.16" "9.0") (range "2.0.0" "2.4.0");
         "1.0.2" = cmc (range "8.16" "9.0") (range "2.0.0" "2.3.0");
diff --git a/pkgs/development/coq-modules/mathcomp-word/default.nix b/pkgs/development/coq-modules/mathcomp-word/default.nix
index c43d7a34f2f6..b5e2bc14492a 100644
--- a/pkgs/development/coq-modules/mathcomp-word/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-word/default.nix
@@ -63,7 +63,7 @@ mkCoqDerivation {
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "3.2" = cmc (range "8.16" "9.0") (isGe "2.0");
         "2.4" = cmc (range "8.12" "8.20") (range "1.12" "1.19");
diff --git a/pkgs/development/coq-modules/mathcomp-zify/default.nix b/pkgs/development/coq-modules/mathcomp-zify/default.nix
index 2c91a5056496..64c309a72658 100644
--- a/pkgs/development/coq-modules/mathcomp-zify/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-zify/default.nix
@@ -27,7 +27,7 @@ mkCoqDerivation {
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp-algebra.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp-algebra.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "1.5.0+2.0+8.16" = cmc (range "8.16" "9.0") (isGe "2.0.0");
         "1.3.0+1.12+8.13" = cmc (range "8.13" "8.20") (range "1.12" "1.19.0");
diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
index 0311a33a406c..609d8e48b91b 100644
--- a/pkgs/development/coq-modules/mathcomp/default.nix
+++ b/pkgs/development/coq-modules/mathcomp/default.nix
@@ -31,9 +31,9 @@ let
   withDoc = single && (args.withDoc or false);
   defaultVersion =
     let
-      inherit (lib.versions) isLe range;
+      inherit (lib.versions) isLt range;
     in
-    lib.switch coq.coq-version (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch coq.coq-version (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: case: { inherit case out; }) {
         "2.4.0" = range "8.20" "9.0";
         "2.3.0" = range "8.19" "9.0";
diff --git a/pkgs/development/coq-modules/metacoq/default.nix b/pkgs/development/coq-modules/metacoq/default.nix
index 2856547930ad..d2398c573b7f 100644
--- a/pkgs/development/coq-modules/metacoq/default.nix
+++ b/pkgs/development/coq-modules/metacoq/default.nix
@@ -10,7 +10,7 @@
 let
   repo = "metacoq";
   owner = "MetaCoq";
-  defaultVersion = lib.switch coq.coq-version (lib.lists.sort (x: y: lib.versions.isLe x.out y.out) (
+  defaultVersion = lib.switch coq.coq-version (lib.lists.sort (x: y: lib.versions.isLt x.out y.out) (
     lib.mapAttrsToList (out: case: { inherit case out; }) {
       "1.0-beta2-8.11" = "8.11";
       "1.0-beta2-8.12" = "8.12";
diff --git a/pkgs/development/coq-modules/multinomials/default.nix b/pkgs/development/coq-modules/multinomials/default.nix
index 6cb2adc7aba6..d9268d61a20c 100644
--- a/pkgs/development/coq-modules/multinomials/default.nix
+++ b/pkgs/development/coq-modules/multinomials/default.nix
@@ -27,7 +27,7 @@ mkCoqDerivation {
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "2.4.0" = cmc (range "8.18" "9.0") (range "2.1.0" "2.4.0");
         "2.3.0" = cmc (range "8.17" "9.0") (range "2.1.0" "2.3.0");
diff --git a/pkgs/development/coq-modules/odd-order/default.nix b/pkgs/development/coq-modules/odd-order/default.nix
index 9c0b721141fc..44c0839f3478 100644
--- a/pkgs/development/coq-modules/odd-order/default.nix
+++ b/pkgs/development/coq-modules/odd-order/default.nix
@@ -19,7 +19,7 @@ mkCoqDerivation {
   inherit version;
   defaultVersion =
     with lib.versions;
-    lib.switch mathcomp.character.version (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch mathcomp.character.version (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: case: { inherit case out; }) {
         "2.2.0" = (range "2.2.0" "2.4.0");
         "2.1.0" = (range "2.1.0" "2.3.0");
diff --git a/pkgs/development/coq-modules/reglang/default.nix b/pkgs/development/coq-modules/reglang/default.nix
index d3d1bfc15ff9..a0574eaf03e7 100644
--- a/pkgs/development/coq-modules/reglang/default.nix
+++ b/pkgs/development/coq-modules/reglang/default.nix
@@ -27,7 +27,7 @@ mkCoqDerivation {
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "1.2.2" = cmc (range "8.16" "9.0") (range "2.0.0" "2.4.0");
         "1.2.1" = cmc (range "8.16" "9.0") (range "2.0.0" "2.3.0");
diff --git a/pkgs/development/coq-modules/relation-algebra/default.nix b/pkgs/development/coq-modules/relation-algebra/default.nix
index d512613fad9b..4a04f98a7a3a 100644
--- a/pkgs/development/coq-modules/relation-algebra/default.nix
+++ b/pkgs/development/coq-modules/relation-algebra/default.nix
@@ -28,7 +28,7 @@ mkCoqDerivation {
   inherit version;
   defaultVersion =
     with lib.versions;
-    lib.switch coq.coq-version (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch coq.coq-version (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: case: { inherit case out; }) {
         "1.7.11" = isEq "8.20";
         "1.7.10" = range "8.18" "8.19";
diff --git a/pkgs/development/coq-modules/simple-io/default.nix b/pkgs/development/coq-modules/simple-io/default.nix
index d2a3ae0a26df..abc3161557d3 100644
--- a/pkgs/development/coq-modules/simple-io/default.nix
+++ b/pkgs/development/coq-modules/simple-io/default.nix
@@ -14,7 +14,7 @@
   inherit version;
   defaultVersion =
     with lib.versions;
-    lib.switch coq.coq-version (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch coq.coq-version (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: case: { inherit case out; }) {
         "1.10.0" = range "8.17" "9.0";
         "1.8.0" = range "8.11" "8.19";
diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
index b91ef56a36b7..44744fda5c64 100644
--- a/pkgs/development/coq-modules/ssprove/default.nix
+++ b/pkgs/development/coq-modules/ssprove/default.nix
@@ -25,7 +25,7 @@
         mc
       ];
     in
-    lib.switch [ coq.coq-version mathcomp-boot.version ] (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch [ coq.coq-version mathcomp-boot.version ] (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: cases: { inherit cases out; }) {
         "0.2.4" = cmc (range "8.18" "9.0") (range "2.3.0" "2.4.0");
         "0.2.3" = cmc (range "8.18" "8.20") (range "2.3.0" "2.3.0");
diff --git a/pkgs/development/coq-modules/stdpp/default.nix b/pkgs/development/coq-modules/stdpp/default.nix
index 41eaacb7fde9..7dddf1bfdcb7 100644
--- a/pkgs/development/coq-modules/stdpp/default.nix
+++ b/pkgs/development/coq-modules/stdpp/default.nix
@@ -13,7 +13,7 @@ mkCoqDerivation {
   owner = "iris";
   defaultVersion =
     with lib.versions;
-    lib.switch coq.coq-version (lib.lists.sort (x: y: isLe x.out y.out) (
+    lib.switch coq.coq-version (lib.lists.sort (x: y: isLt x.out y.out) (
       lib.mapAttrsToList (out: case: { inherit case out; }) {
         "1.11.0" = range "8.19" "9.0";
         "1.10.0" = range "8.18" "8.19";
