From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] mkDerivation: encode nixMeta as attrSet if __structuredAttrs is true
Date: Fri, 27 Jun 2025 16:33:13 +0000
Message-ID: <420575.patch.e42b2cd637d2@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575/commits/e42b2cd637d2a445eca611f0d8412ab91b4078ad
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 390aff566ea6..1e57cf0fd9f9 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -818,20 +818,12 @@ let
             "mainProgram"
             "vendor"
           ];
-          # For convenience, include some useful attributes (if present) plus existing meta attrSet.
-          nixMetaJSON = builtins.toJSON (
-            filterAttrs (n: _: (elem n preserveMetaFields)) meta
-            // {
-              # If the name is set via `baseNameOf`, string context may be present.
-              name = builtins.unsafeDiscardStringContext (attrs.pname or attrs.name);
-              version = attrs.version or null;
-            }
-          );
+          nixMeta = filterAttrs (n: _: (elem n preserveMetaFields)) meta;
+          nixMetaJSON = builtins.toJSON nixMeta;
           nixMetaJSONContext = builtins.getContext nixMetaJSON;
         in
-        assert assertMsg (
-          nixMetaJSONContext == { }
-        ) "String context not allowed in nixMeta of ${attrs.pname or attrs.name}-${attrs.version or "none"}: ${builtins.toJSON nixMetaJSONContext}";
+        assert assertMsg (nixMetaJSONContext == { })
+          "String context not allowed in nixMeta of ${attrs.name or (attrs.pname + "-" + attrs.version or "none")}: ${builtins.toJSON nixMetaJSONContext}";
         makeDerivationArgument (
           removeAttrs attrs [
             "meta"
@@ -841,7 +833,7 @@ let
           ]
           // optionalAttrs __structuredAttrs { env = checkedEnv; }
           // {
-            inherit nixMetaJSON;
+            nixMeta = if __structuredAttrs then nixMeta else nixMetaJSON;
             cmakeFlags = makeCMakeFlags attrs;
             mesonFlags = makeMesonFlags attrs;
           }
