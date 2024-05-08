From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: fix linking with `lld` 17+
Date: Wed, 08 May 2024 07:54:47 +0000
Message-ID: <309887.r2044927390@nixpkgs.nixlore.dev>
In-Reply-To: <309887@nixpkgs.nixlore.dev>
References: <309887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309887#pullrequestreview-2044927390
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM tho could avoid the rebuilds using `configureFlags`

nit.diff
```diff
diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index 4a90733fc805..8d4bbed34d7f 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -24,7 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [ "out" "dev" "man" ];
   setOutputFlags = false; # some aren't supported
 
-  configureFlags = [
+  configureFlags = let
+    lld17Plus = stdenv.cc.bintools.isLLVM
+      && lib.versionAtLeast stdenv.cc.bintools.version "17";
+  in [
     (lib.withFeature (!enableStatic) "shared")
     "--without-debug"
     "--enable-pc-files"
@@ -51,21 +54,16 @@ stdenv.mkDerivation (finalAttrs: {
       ]}"
   ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     "--with-build-cc=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc"
+  ] ++ lib.optionals lld17Plus [
+    # lld17+ passes `--no-undefined-version` by default and makes this a hard
+    # error; ncurses' `resulting.map` version script makes reference to symbols
+    # that aren't present. For now we allow this with `--undefined-version`:
+    "LDFLAGS=-Wl,--undefined-version"
   ];
 
   # Only the C compiler, and explicitly not C++ compiler needs this flag on solaris:
   CFLAGS = lib.optionalString stdenv.isSunOS "-D_XOPEN_SOURCE_EXTENDED";
 
-  # lld17+ passes `--no-undefined-version` by default and makes this a hard
-  # error; ncurses' `resulting.map` version script makes reference to symbols
-  # that aren't present. For now we allow this with `--undefined-version`:
-  env = let
-    lld17Plus = stdenv.cc.bintools.isLLVM
-      && lib.versionAtLeast stdenv.cc.bintools.version "17";
-  in {
-    NIX_LDFLAGS = lib.optionalString lld17Plus "--undefined-version";
-  };
-
   strictDeps = true;
 
   nativeBuildInputs = [
```

Reviewed-by: ghost <ghost@users.noreply.github.com>
