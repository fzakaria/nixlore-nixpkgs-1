From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Wed, 14 Feb 2024 23:00:48 +0000
Message-ID: <287846.c1944929927@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#issuecomment-1944929927
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a few more fixes and the `composable_kernel`, `miopen`and `rocmlir` builds succeed now if is set `gpuTarget` to target only my RX 7600 XT (`gfx1102`) with a bunch of code along these lines:

```diff
--- a/pkgs/development/rocm-modules/6/default.nix
+++ b/pkgs/development/rocm-modules/6/default.nix
@@ -16,6 +16,7 @@
 let
   rocmUpdateScript = callPackage ./update.nix { };
 in rec {
+  gpuTargets = [ "gfx1102" ];
   ## ROCm ##
   llvm = recurseIntoAttrs (callPackage ./llvm/default.nix { inherit rocmUpdateScript rocm-device-libs rocm-runtime rocm-thunk clr; });
 
@@ -73,7 +74,7 @@ in rec {
 
   # Broken, too many errors
   rdc = callPackage ./rdc {
-    inherit rocmUpdateScript rocm-smi rocm-runtime;
+    inherit rocmUpdateScript rocm-smi rocm-runtime gpuTargets;
     stdenv = gcc12Stdenv;
     # stdenv = llvm.rocmClangStdenv;
   };
+[... and so on ...]
```

I can see that `composable_kernel` still has some issue (besides taking a loong time to build) and fails if I build for all the `gpuTargets`.
