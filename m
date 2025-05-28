From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] mkDerivation: Reuse toFunction
Date: Wed, 28 May 2025 15:09:31 +0000
Message-ID: <411760.patch.754c8e4b29a0@nixpkgs.nixlore.dev>
In-Reply-To: <411760@nixpkgs.nixlore.dev>
References: <411760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411760/commits/754c8e4b29a03d6d5dcfacaea646a0d0ab2fc1eb
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 5fae0012db0e..e9760ee1be27 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -24,7 +24,6 @@ let
     isAttrs
     isBool
     isDerivation
-    isFunction
     isInt
     isList
     isString
@@ -37,6 +36,7 @@ let
     remove
     splitString
     subtractLists
+    toFunction
     unique
     zipAttrsWith
     ;
@@ -62,14 +62,7 @@ let
     Most arguments are also passed through to the underlying call of [`builtins.derivation`](https://nixos.org/manual/nix/stable/language/derivations).
     :::
   */
-  mkDerivation =
-    fnOrAttrs:
-    makeDerivationExtensible (
-      if isFunction fnOrAttrs then
-        fnOrAttrs
-      else
-        (_: fnOrAttrs)
-    );
+  mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
 
   checkMeta = import ./check-meta.nix {
     inherit lib config;
