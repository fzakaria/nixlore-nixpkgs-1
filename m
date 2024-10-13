From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lib.platform: optimise platform constraint algebra
Date: Sun, 13 Oct 2024 11:05:17 +0000
Message-ID: <348238.patch.cafb30bfd1fa@nixpkgs.nixlore.dev>
In-Reply-To: <348238@nixpkgs.nixlore.dev>
References: <348238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348238/commits/cafb30bfd1fa6cd91fd0d32da75ad1d999f5e09f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This originally had some more opinionated changes and was based on an older
state of my patches. I only kept the performance optimisations.

I was not able to measure a significant change in perf but these look like
they'd be better for perf to me and also improve the code.

Co-authored-by: Atemu <git@atemu.net>
---
 lib/meta.nix     |  3 ++-
 lib/platform.nix | 35 ++++++++++++++++++-----------------
 2 files changed, 20 insertions(+), 18 deletions(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index ad00241e7fd1..92d9aa8f800e 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -15,6 +15,7 @@ let
     assertMsg
     ;
   inherit (lib.attrsets) mapAttrs' filterAttrs;
+  inherit (lib.meta.platform) evalConstraints;
   inherit (builtins) isString match typeOf;
 
 in
@@ -295,7 +296,7 @@ rec {
   availableOn =
     platform: pkg:
     if pkg ? meta.platformConstraints then
-      lib.meta.platform.evalConstraints platform pkg.meta.platformConstraints
+      evalConstraints platform pkg.meta.platformConstraints
     else if pkg ? meta.platforms then
       # Legacy platform declarations
       any (platformMatch platform) pkg.meta.platforms
diff --git a/lib/platform.nix b/lib/platform.nix
index f999fef30120..d129ca5531ea 100644
--- a/lib/platform.nix
+++ b/lib/platform.nix
@@ -24,7 +24,19 @@
 #   (NOT isMusl)
 # ]
 
-{
+let
+  inherit (lib.meta) platformMatch;
+  inherit (lib) head;
+
+  operations = {
+    OR = lib.any lib.id;
+    AND = lib.all lib.id;
+    NOT = x: !(head x);
+  };
+
+in
+
+rec {
   /**
     A DSL to declare which platform properties constrain a package's function.
     Many packages only work on some platforms, CPUs or other properties of a platform.
@@ -128,20 +140,9 @@
 
   */
   evalConstraints =
-    platform: initialValue:
-    let
-      operations = {
-        OR = lib.any lib.id;
-        AND = lib.all lib.id;
-        NOT = x: !(lib.head x); # We have a list with one value
-      };
-      platformMatch' = lib.meta.platformMatch platform;
-      recurse =
-        expression:
-        if expression ? __operation then
-          operations.${expression.__operation} (map recurse expression.value)
-        else
-          platformMatch' expression;
-    in
-    recurse initialValue;
+    platform: constraint:
+    if constraint ? __operation then
+      operations.${constraint.__operation} (map (evalConstraints platform) constraint.value)
+    else
+      platformMatch platform constraint;
 }
