From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Allow preserving meta fields in derivation
Date: Fri, 27 Jun 2025 16:33:10 +0000
Message-ID: <420575.patch.0c6cb9d972e1@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575/commits/0c6cb9d972e1a50b4f2e49806c3ca106c3cb16ee
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 50 ++++++++++++++++++-------
 1 file changed, 37 insertions(+), 13 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 24c1287b8744..390aff566ea6 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -17,6 +17,7 @@ let
     elemAt
     extendDerivation
     filter
+    filterAttrs
     findFirst
     getDev
     head
@@ -809,19 +810,42 @@ let
       mainProgram = meta.mainProgram or null;
       env' = env // lib.optionalAttrs (mainProgram != null) { NIX_MAIN_PROGRAM = mainProgram; };
 
-      derivationArg = makeDerivationArgument (
-        removeAttrs attrs [
-          "meta"
-          "passthru"
-          "pos"
-          "env"
-        ]
-        // lib.optionalAttrs __structuredAttrs { env = checkedEnv; }
-        // {
-          cmakeFlags = makeCMakeFlags attrs;
-          mesonFlags = makeMesonFlags attrs;
-        }
-      );
+      derivationArg =
+        let
+          preserveMetaFields = [
+            "identifiers"
+            "license"
+            "mainProgram"
+            "vendor"
+          ];
+          # For convenience, include some useful attributes (if present) plus existing meta attrSet.
+          nixMetaJSON = builtins.toJSON (
+            filterAttrs (n: _: (elem n preserveMetaFields)) meta
+            // {
+              # If the name is set via `baseNameOf`, string context may be present.
+              name = builtins.unsafeDiscardStringContext (attrs.pname or attrs.name);
+              version = attrs.version or null;
+            }
+          );
+          nixMetaJSONContext = builtins.getContext nixMetaJSON;
+        in
+        assert assertMsg (
+          nixMetaJSONContext == { }
+        ) "String context not allowed in nixMeta of ${attrs.pname or attrs.name}-${attrs.version or "none"}: ${builtins.toJSON nixMetaJSONContext}";
+        makeDerivationArgument (
+          removeAttrs attrs [
+            "meta"
+            "passthru"
+            "pos"
+            "env"
+          ]
+          // optionalAttrs __structuredAttrs { env = checkedEnv; }
+          // {
+            inherit nixMetaJSON;
+            cmakeFlags = makeCMakeFlags attrs;
+            mesonFlags = makeMesonFlags attrs;
+          }
+        );
 
       meta = checkMeta.commonMeta {
         inherit validity attrs pos;
