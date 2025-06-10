From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formats: deprecate accidental `lib.types` aliases
Date: Tue, 10 Jun 2025 19:39:02 +0000
Message-ID: <415666.patch.feef690b05cf@nixpkgs.nixlore.dev>
In-Reply-To: <415666@nixpkgs.nixlore.dev>
References: <415666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415666/commits/feef690b05cf2d16e711e4df16b14c56d5815378
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in https://github.com/NixOS/nixpkgs/pull/335232
(commit 1f6ce17b6d6e41e3a68cffe54442aff985fd49c9)
---
 pkgs/pkgs-lib/formats.nix | 63 ++++++++++++++++++++++++++-------------
 1 file changed, 43 insertions(+), 20 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 1e2061027c76..dc5118c537a1 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -1,5 +1,47 @@
 { lib, pkgs }:
-rec {
+let
+  inherit (lib.types)
+    attrsOf
+    bool
+    coercedTo
+    either
+    float
+    int
+    listOf
+    luaInline
+    mkOptionType
+    nonEmptyListOf
+    nullOr
+    oneOf
+    path
+    str
+    ;
+
+  # Attributes added accidentally in https://github.com/NixOS/nixpkgs/pull/335232 (2024-08-18)
+  # Deprecated in https://github.com/NixOS/nixpkgs/pull/415666 (2025-06)
+  aliases =
+    lib.mapAttrs (name: lib.warn "`formats.${name}` is deprecated; use `lib.types.${name}` instead.")
+      {
+        inherit
+          attrsOf
+          bool
+          coercedTo
+          either
+          float
+          int
+          listOf
+          luaInline
+          mkOptionType
+          nonEmptyListOf
+          nullOr
+          oneOf
+          path
+          str
+          ;
+      };
+in
+lib.optionalAttrs pkgs.config.allowAliases aliases
+// rec {
 
   /*
     Every following entry represents a format for program configuration files
@@ -43,25 +85,6 @@ rec {
 
   php = (import ./formats/php/default.nix { inherit lib pkgs; }).format;
 
-  inherit (lib) mkOptionType;
-  inherit (lib.types)
-    nullOr
-    oneOf
-    coercedTo
-    listOf
-    nonEmptyListOf
-    attrsOf
-    either
-    ;
-  inherit (lib.types)
-    bool
-    int
-    float
-    str
-    path
-    luaInline
-    ;
-
   json =
     { }:
     {
