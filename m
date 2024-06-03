From: "Johannes Kirschbauer" <hsjobeki+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Apply suggestions from code review
Date: Mon, 03 Jun 2024 10:02:14 +0000
Message-ID: <316862.patch.645a3c64734c@nixpkgs.nixlore.dev>
In-Reply-To: <316862@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862/commits/645a3c64734c329e5ca8260c7766a75e3c2b95fe
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 lib/options.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index d89f0ad148fa..36f8f8c9b530 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -1,5 +1,5 @@
 /**
-  Nixpkgs/NixOS option handling.
+  Module System option handling.
 */
 { lib }:
 
@@ -69,7 +69,7 @@ rec {
     # Type
 
     ```
-    isOption :: a -> bool
+    isOption :: a -> Bool
     ```
 
   */
@@ -82,8 +82,8 @@ rec {
 
     # Inputs
 
-    Structured function argument
-    : Attribute set containing the following attributes.
+    Structured attribute set
+    : Attribute set containing none or some of the following attributes.
 
       `default`
       : Optional default value used when no definition is given in the configuration.
@@ -347,7 +347,7 @@ rec {
   mkPackageOptionMD = lib.warn "mkPackageOptionMD is deprecated and will be removed in 25.05; please use mkPackageOption." mkPackageOption;
 
   /**
-    This option accepts anything, but it does not produce any result.
+    This option accepts arbitrary definitions, but it does not produce an option value.
 
     This is useful for sharing a module across different module sets
     without having to implement similar features as long as the
@@ -358,7 +358,7 @@ rec {
 
     `attrs`
 
-    : 1\. Function argument
+    : Attribute set whose attributes override the argument to `mkOption`.
   */
   mkSinkUndeclaredOptions = attrs: mkOption ({
     internal = true;
@@ -374,8 +374,9 @@ rec {
   } // attrs);
 
   /**
-    Merges multiple definitions of an option into a single value
+    A merge function that merges multiple definitions of an option into a single value
     by checking that they are all equal.
+    Merge functions are typically used for constructing option types.
 
     # Inputs
 
