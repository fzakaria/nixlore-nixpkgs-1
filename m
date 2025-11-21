From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable profiler in rustc on darwin
Date: Fri, 21 Nov 2025 00:37:23 +0000
Message-ID: <352990.c3560798610@nixpkgs.nixlore.dev>
In-Reply-To: <352990@nixpkgs.nixlore.dev>
References: <352990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352990#issuecomment-3560798610
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested enabling this today applying this patch to nixpkgs 25.05 on my Arm64 Mac:

```diff
--- a/pkgs/development/compilers/rust/rustc.nix	1969-12-31 16:00:01.000000000 -0800
+++ b/pkgs/development/compilers/rust/rustc.nix	2025-11-20 16:17:38.495784440 -0800
@@ -238,7 +238,7 @@
       # doesn't work) to build a linker.
       "--disable-llvm-bitcode-linker"
     ]
-    ++ optionals (stdenv.targetPlatform.isLinux && !(stdenv.targetPlatform.useLLVM or false)) [
+    ++ optionals ((stdenv.targetPlatform.isLinux || stdenv.targetPlatform.isDarwin) && !(stdenv.targetPlatform.useLLVM or false)) [
       "--enable-profiler" # build libprofiler_builtins
     ]
     ++ optionals stdenv.buildPlatform.isMusl [
```

It successfully built the first stage, but then failed to build `profiler_builtins` for the `wasm32-unknown-unknown` target with the following error:

```
/nix/var/nix/builds/nix-94864-2118477443/rustc-1.86.0-src/src/llvm-project/compiler-rt/lib/profile/GCDAProfiling.c:24:10: fatal error: 'errno.h' file not found
```

After additionally disabling building of the extra wasm32 and bpfe targets and trying again, the build completed successfully.

On the one hand, it's not terribly surprising that profiling support wouldn't work on the `wasm32-unknown-unknown` target. On the other hand, this rustc clearly builds on Linux with both profiling and the wasm targets enabled, so I'm not sure why Darwin would be any different in that respect.
