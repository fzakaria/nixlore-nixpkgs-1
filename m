From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Use intersectAttrs
Date: Fri, 27 Jun 2025 16:33:14 +0000
Message-ID: <420575.patch.d2fceed140e9@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575/commits/d2fceed140e9c64ab1113ff0f0c2d40d4f39ce24
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 1e57cf0fd9f9..a1c96887b68c 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -17,11 +17,11 @@ let
     elemAt
     extendDerivation
     filter
-    filterAttrs
     findFirst
     getDev
     head
     imap1
+    intersectAttrs
     isAttrs
     isBool
     isDerivation
@@ -812,13 +812,13 @@ let
 
       derivationArg =
         let
-          preserveMetaFields = [
-            "identifiers"
-            "license"
-            "mainProgram"
-            "vendor"
-          ];
-          nixMeta = filterAttrs (n: _: (elem n preserveMetaFields)) meta;
+          preserveMetaFields = {
+            identifiers = null;
+            license = null;
+            mainProgram = null;
+            vendor = null;
+          };
+          nixMeta = intersectAttrs preserveMetaFields meta;
           nixMetaJSON = builtins.toJSON nixMeta;
           nixMetaJSONContext = builtins.getContext nixMetaJSON;
         in
@@ -851,7 +851,7 @@ let
 
       checkedEnv =
         let
-          overlappingNames = attrNames (builtins.intersectAttrs env' derivationArg);
+          overlappingNames = attrNames (intersectAttrs env' derivationArg);
           prettyPrint = lib.generators.toPretty { };
           makeError =
             name:
