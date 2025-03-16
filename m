From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julec: init at 0.1.3
Date: Sun, 16 Mar 2025 09:51:05 +0000
Message-ID: <379891.c2727304446@nixpkgs.nixlore.dev>
In-Reply-To: <379891@nixpkgs.nixlore.dev>
References: <379891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379891#issuecomment-2727304446
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would suggest to change as below.

1. abort should not be used, as it cannot be caught
2. instead of specifying clang++, make the derivation work for other compilers too (use `(julec.override { stdenv = clangStdenv; })` to get a clang-compiled version)
3. correct platform list based on the if statement at the start
4. other best practices

```diff
diff --git a/pkgs/by-name/ju/julec/package.nix b/pkgs/by-name/ju/julec/package.nix
index 50007c3a5f97..68457a72960a 100644
--- a/pkgs/by-name/ju/julec/package.nix
+++ b/pkgs/by-name/ju/julec/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  clang,
 }:
 
 let
@@ -18,7 +17,7 @@ let
     else if stdenv.hostPlatform.system == "aarch64-darwin" then
       "darwin-arm64.cpp"
     else
-      abort "Unsupported platform: ${stdenv.hostPlatform.system}";
+      throw "Unsupported platform: ${stdenv.hostPlatform.system}";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "julec";
@@ -35,13 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
   irSrc = fetchFromGitHub {
     owner = "julelang";
     repo = "julec-ir";
+    # revision determined by: ?
     rev = "a274782922e4275c4a036d63acffd3369dbc382f";
     name = "jule-ir-${finalAttrs.version}";
     hash = "sha256-TXMSXTGTzZntPUhT6QTmn3nD2k855ZoAW9aQWyhrE8s=";
   };
 
   dontConfigure = true;
-  buildInputs = [ clang ];
 
   unpackPhase = ''
     runHook preUnpack
@@ -61,14 +60,14 @@ stdenv.mkDerivation (finalAttrs: {
 
     echo "Building ${finalAttrs.pname} v${finalAttrs.version} for ${stdenv.hostPlatform.system}..."
     mkdir -p bin
-    clang++ ir.cpp \
+    ${stdenv.cc.targetPrefix}c++ ir.cpp \
       --std=c++17 \
       -Wno-everything \
       -O3 \
       -flto \
       -DNDEBUG \
       -fomit-frame-pointer \
-      -o "bin/${finalAttrs.pname}"
+      -o "bin/${finalAttrs.meta.mainProgram}"
 
     runHook postBuild
   '';
@@ -81,13 +80,13 @@ stdenv.mkDerivation (finalAttrs: {
     cp -R api $out/lib/jule/api
     cp -R std $out/lib/jule/std
     cp -R bin $out/lib/jule/bin
-    ln -s $out/lib/jule/bin/${finalAttrs.pname} $out/bin/${finalAttrs.pname}
+    ln -s $out/lib/jule/bin/${finalAttrs.meta.mainProgram} $out/bin/${finalAttrs.meta.mainProgram}
 
     runHook postInstall
   '';
 
   meta = {
-    description = "The Jule Programming Language Compiler";
+    description = "Jule Programming Language Compiler";
     longDescription = ''
       Jule is an effective programming language designed to build efficient, fast, reliable and safe software while maintaining simplicity.
       It is a statically typed, compiled language with a syntax influenced by Go, Rust, and C++.
@@ -95,7 +94,13 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://jule.dev";
     changelog = "https://github.com/julelang/manual/releases/tag/jule${finalAttrs.version}";
     license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "i686-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
     mainProgram = "julec";
     maintainers = with lib.maintainers; [
       adamperkowski
```
