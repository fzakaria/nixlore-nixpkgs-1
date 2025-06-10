From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] formats: extract things needed from pkgs in the let binding
Date: Tue, 10 Jun 2025 23:45:46 +0000
Message-ID: <415719.patch.a822df313f4d@nixpkgs.nixlore.dev>
In-Reply-To: <415719@nixpkgs.nixlore.dev>
References: <415719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415719/commits/a822df313f4d687d897767f5612f860398dfd41e
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an attempt to solve the NixOS manual failures seen in https://github.com/NixOS/nixpkgs/pull/415662
---
 pkgs/pkgs-lib/formats.nix | 40 +++++++++++++++++++--------------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 096000cba925..9113d8ec3307 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -52,26 +52,26 @@ let
 
   # Attributes added accidentally in https://github.com/NixOS/nixpkgs/pull/335232 (2024-08-18)
   # Deprecated in https://github.com/NixOS/nixpkgs/pull/415666 (2025-06)
-  aliases =
-    lib.mapAttrs (name: lib.warn "`formats.${name}` is deprecated; use `lib.types.${name}` instead.")
-      {
-        inherit
-          attrsOf
-          bool
-          coercedTo
-          either
-          float
-          int
-          listOf
-          luaInline
-          mkOptionType
-          nonEmptyListOf
-          nullOr
-          oneOf
-          path
-          str
-          ;
-      };
+  allowAliases = pkgs.config.allowAliases or false;
+  aliasWarning = name: warn "`formats.${name}` is deprecated; use `lib.types.${name}` instead.";
+  aliases = mapAttrs aliasWarning {
+    inherit
+      attrsOf
+      bool
+      coercedTo
+      either
+      float
+      int
+      listOf
+      luaInline
+      mkOptionType
+      nonEmptyListOf
+      nullOr
+      oneOf
+      path
+      str
+      ;
+  };
 in
 optionalAttrs allowAliases aliases
 // rec {
