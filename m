From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/stdenv/adapters.nix: Do not evaluate unoverridden derivation
Date: Thu, 21 Mar 2024 13:28:50 +0000
Message-ID: <297716.patch.ad60a0c6fd2c@nixpkgs.nixlore.dev>
In-Reply-To: <297716@nixpkgs.nixlore.dev>
References: <297716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297716/commits/ad60a0c6fd2ce65daa00199bfcf6405e34016a1e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be a little bit quicker, and by avoiding the intermediate
package evaluation, it might also be more robust (but perhaps not
robust against changes to overrideAttrs in make-derivation.nix, which
probably should not be changed at all, considering its existing
baggage).
---
 pkgs/stdenv/adapters.nix | 36 +++++++++++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 10ed96acc209..6654f9a213e4 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -19,9 +19,43 @@ let
   in
     k stdenvSelf mkDerivationSuper;
 
+  /**
+    Compose an overrideAttrs callback onto a mkDerivation callback (base layer),
+    returning a new mkDerivation callback.
+
+    Type:
+        (Attrs | final@Attrs -> Attrs) ->
+        (Attrs | prev@Attrs -> Attrs | final@Attrs -> prev@Attrs -> Attrs) ->
+        (final@Attrs -> Attrs)
+   */
+  composeOverrider =
+    # layer composition arguments
+    base: override:
+    # layer composition return value, fixpoint argument function
+    finalAttrs:
+    let
+      baseFn =
+        if # analogous to the conditional in `mkDerivation` in `make-derivation.nix`
+          builtins.isFunction base
+        then base
+        else finalAttrs: base;
+      prevAttrs =
+        baseFn finalAttrs;
+
+      # analogous to `x` in `makeDerivationExtensible` in `make-derivation.nix`
+      x = override prevAttrs;
+
+    in
+    if builtins.isFunction x
+    then
+      # Can't reuse `x`, because `finalAttrs` comes first.
+      # Looks inefficient, but `f0 prevAttrs` was a cheap thunk.
+      prevAttrs // override finalAttrs prevAttrs
+    else prevAttrs // x;
+
   # Wrap the original `mkDerivation` providing extra args to it.
   extendMkDerivationArgs = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
-    (mkDerivationSuper args).overrideAttrs f);
+    mkDerivationSuper (composeOverrider args f));
 
   # Wrap the original `mkDerivation` transforming the result.
   overrideMkDerivationResult = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
