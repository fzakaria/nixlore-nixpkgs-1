From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] make-derivation: Don't dynamically compute hostSuffix & staticMarker on every call
Date: Mon, 04 Mar 2024 05:51:47 +0000
Message-ID: <293179.patch.4808ea102681@nixpkgs.nixlore.dev>
In-Reply-To: <293179@nixpkgs.nixlore.dev>
References: <293179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293179/commits/4808ea102681b069ea9efc2fff29211e0deb5c8a
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 37 ++++++++++++-------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 832cf0b8c825..dff323ee8d31 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -131,6 +131,22 @@ let
     default = attrs: removeAttrs attrs attrs';
   };
 
+  # Indicate the host platform of the derivation if cross compiling.
+  # Fixed-output derivations like source tarballs shouldn't get a host
+  # suffix. But we have some weird ones with run-time deps that are
+  # just used for their side-affects. Those might as well since the
+  # hash can't be the same. See #32986.
+  hostSuffix = optionalString
+    (stdenv.hostPlatform != stdenv.buildPlatform)
+    "-${stdenv.hostPlatform.config}";
+
+  # Disambiguate statically built packages. This was originally
+  # introduce as a means to prevent nix-env to get confused between
+  # nix and nixStatic. This should be also achieved by moving the
+  # hostSuffix before the version, so we could contemplate removing
+  # it again.
+  staticMarker = optionalString stdenv.hostPlatform.isStatic "-static";
+
   # Based off lib.makeExtensible, with modifications:
   makeDerivationExtensible = rattrs:
     let
@@ -411,30 +427,13 @@ else let
     ((if (__structuredAttrs || envIsExportable) then cleanAttrs.withEnv else cleanAttrs.default) attrs)
     // (optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
       name =
-        let
-          # Indicate the host platform of the derivation if cross compiling.
-          # Fixed-output derivations like source tarballs shouldn't get a host
-          # suffix. But we have some weird ones with run-time deps that are
-          # just used for their side-affects. Those might as well since the
-          # hash can't be the same. See #32986.
-          hostSuffix = optionalString
-            (stdenv.hostPlatform != stdenv.buildPlatform && !dontAddHostSuffix)
-            "-${stdenv.hostPlatform.config}";
-
-          # Disambiguate statically built packages. This was originally
-          # introduce as a means to prevent nix-env to get confused between
-          # nix and nixStatic. This should be also achieved by moving the
-          # hostSuffix before the version, so we could contemplate removing
-          # it again.
-          staticMarker = optionalString stdenv.hostPlatform.isStatic "-static";
-        in
         lib.strings.sanitizeDerivationName (
           if attrs ? name
-          then attrs.name + hostSuffix
+          then attrs.name + optionalString (!dontAddHostSuffix) hostSuffix
           else
             # we cannot coerce null to a string below
             assert assertMsg (attrs ? version && attrs.version != null) "The ‘version’ attribute cannot be null.";
-            "${attrs.pname}${staticMarker}${hostSuffix}-${attrs.version}"
+            "${attrs.pname}${staticMarker}${optionalString (!dontAddHostSuffix) hostSuffix}-${attrs.version}"
         );
     }) // optionalAttrs __structuredAttrs { env = checkedEnv; } // {
       builder = attrs.realBuilder or stdenv.shell;
