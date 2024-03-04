From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] make-derivation: Clean mkDerivation attributes in a separate function
Date: Mon, 04 Mar 2024 05:51:46 +0000
Message-ID: <293179.patch.84045f0b0e93@nixpkgs.nixlore.dev>
In-Reply-To: <293179@nixpkgs.nixlore.dev>
References: <293179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293179/commits/84045f0b0e93c32b893edd9b0a09d883fab10f0e
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is so that we don't have to recreate lists.
---
 pkgs/stdenv/generic/make-derivation.nix | 28 +++++++++++++++++--------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index c750d8f9950a..832cf0b8c825 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -113,6 +113,24 @@ let
     (if stdenv.hasCC then stdenv.cc else {}).defaultHardeningFlags or
       # fallback safe-ish set of flags
       (remove "pie" knownHardeningFlags);
+
+  # Clean up arguments
+  cleanAttrs = let
+    attrs' = [
+      "meta" "passthru" "pos"
+       "checkInputs" "installCheckInputs"
+       "nativeCheckInputs" "nativeInstallCheckInputs"
+       "__contentAddressed"
+       "__darwinAllowLocalNetworking"
+       "__impureHostDeps" "__propagatedImpureHostDeps"
+       "sandboxProfile" "propagatedSandboxProfile"
+    ];
+    attrsWithEnv' = attrs' ++ [ "env" ];
+  in {
+    withEnv = attrs: removeAttrs attrs attrsWithEnv';
+    default = attrs: removeAttrs attrs attrs';
+  };
+
   # Based off lib.makeExtensible, with modifications:
   makeDerivationExtensible = rattrs:
     let
@@ -390,15 +408,7 @@ else let
   envIsExportable = isAttrs env && !isDerivation env;
 
   derivationArg =
-    (removeAttrs attrs
-      (["meta" "passthru" "pos"
-       "checkInputs" "installCheckInputs"
-       "nativeCheckInputs" "nativeInstallCheckInputs"
-       "__contentAddressed"
-       "__darwinAllowLocalNetworking"
-       "__impureHostDeps" "__propagatedImpureHostDeps"
-       "sandboxProfile" "propagatedSandboxProfile"]
-       ++ optional (__structuredAttrs || envIsExportable) "env"))
+    ((if (__structuredAttrs || envIsExportable) then cleanAttrs.withEnv else cleanAttrs.default) attrs)
     // (optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
       name =
         let
