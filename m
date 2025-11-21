From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable profiler in rustc on darwin
Date: Fri, 21 Nov 2025 23:21:13 +0000
Message-ID: <352990.c3564967272@nixpkgs.nixlore.dev>
In-Reply-To: <352990@nixpkgs.nixlore.dev>
References: <352990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352990#issuecomment-3564967272
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this patch builds and leaves the wasm and bpfe targets in place (without trying to build profiler support for those platforms):

```diff
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -238,9 +238,15 @@ stdenv.mkDerivation (finalAttrs: {
       # doesn't work) to build a linker.
       "--disable-llvm-bitcode-linker"
     ]
-    ++ optionals (stdenv.targetPlatform.isLinux && !(stdenv.targetPlatform.useLLVM or false)) [
-      "--enable-profiler" # build libprofiler_builtins
-    ]
+    ++
+      optionals
+        (
+          (stdenv.targetPlatform.isLinux || stdenv.targetPlatform.isDarwin)
+          && !(stdenv.targetPlatform.useLLVM or false)
+        )
+        [
+          "${setTarget}.profiler=true" # build libprofiler_builtins
+        ]
     ++ optionals stdenv.buildPlatform.isMusl [
       "${setBuild}.musl-root=${pkgsBuildBuild.targetPackages.stdenv.cc.libc}"
     ]
```

This patch does mean that profile_builtins will no longer be built for wasm and bpfe on Linux either, but I don't believe instrumented profiling is actually supported on those platforms in any event. (Let me know if I'm mistaken here @Mic92  @winterqt @zowoq @tjni)
