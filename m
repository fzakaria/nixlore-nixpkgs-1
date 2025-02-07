From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: restore output of static lib
Date: Fri, 07 Feb 2025 03:10:58 +0000
Message-ID: <379188.c2641831125@nixpkgs.nixlore.dev>
In-Reply-To: <379188@nixpkgs.nixlore.dev>
References: <379188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379188#issuecomment-2641831125
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this against the expected behavior of stdenv? I prefer to adapt `stdenv` with `makeStaticLibraries`:
```diff
diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
index 60e33859afee..73c4d5d00357 100644
--- a/pkgs/development/interpreters/racket/minimal.nix
+++ b/pkgs/development/interpreters/racket/minimal.nix
@@ -19,7 +19,7 @@
 let
   manifest = lib.importJSON ./manifest.json;
 
-  inherit (stdenv.hostPlatform) isDarwin isStatic;
+  inherit (stdenv.hostPlatform) isDarwin;
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
       "--enable-libz"
     ]
     ++ lib.optional disableDocs "--disable-docs"
-    ++ lib.optionals (!isStatic) [
+    ++ lib.optionals (!(finalAttrs.dontDisableStatic or false)) [
       # instead of `--disable-static` that `stdenv` assumes
       "--disable-libs"
       # "not currently supported" in `configure --help-cs` but still emphasized in README
@@ -87,6 +87,9 @@ stdenv.mkDerivation (finalAttrs: {
       "--enable-xonx"
     ];
 
+  # The upstream script builds static libraries by default.
+  dontAddStaticConfigureFlags = true;
+
   dontStrip = isDarwin;
 
   postFixup =
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 828d58d9390f..92258aa7656f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7284,7 +7284,9 @@ with pkgs;
   wireplumber = callPackage ../development/libraries/pipewire/wireplumber.nix { };
 
   racket = callPackage ../development/interpreters/racket { };
-  racket-minimal = callPackage ../development/interpreters/racket/minimal.nix { };
+  racket-minimal = callPackage ../development/interpreters/racket/minimal.nix {
+    stdenv = stdenvAdapters.makeStaticLibraries stdenv;
+  };
 
   rakudo = callPackage ../development/interpreters/rakudo { };
   moarvm = darwin.apple_sdk_11_0.callPackage ../development/interpreters/rakudo/moarvm.nix {
```
(This is based on #375992, and can't be applied directly to #365194)
