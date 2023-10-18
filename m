From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windmill: 1.160.0 -> 1.184.0
Date: Wed, 18 Oct 2023 11:39:07 +0000
Message-ID: <261813.c1768267252@nixpkgs.nixlore.dev>
In-Reply-To: <261813@nixpkgs.nixlore.dev>
References: <261813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261813#issuecomment-1768267252
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

marking as draft as this fails with
```
l-ui> 11: 0xe78e2d v8::internal::Factory::NewFillerObject(int, v8::internal::Allo
windmill-ui> 12: 0x12611cb v8::internal::Runtime_AllocateInYoungGeneration(int, unsigned
windmill-ui> 13: 0x16ab8f9  [/nix/store/x8vrc1c6r8nn454whr99bxc5hdy5ybjf-nodejs-18.18.0/
windmill-ui> /nix/store/04skzfj94zkh62h2c592nivc7vj0ld84-npm-build-hook/nix-support/setu
p-hook: line 3:  1375 Aborted                 (core dumped) npm run ${npmWorkspace+--wor
kspace=$npmWorkspace} "$npmBuildScript" $npmBuildFlags "${npmBuildFlagsArray[@]}" $npmFl
ags "${npmFlagsArray[@]}"
windmill-ui>
windmill-ui> ERROR: `npm build` failed
windmill-ui>
windmill-ui> Here are a few things you can try, depending on the error:
windmill-ui> 1. Make sure your build script (build) exists
windmill-ui>   If there is none, set `dontNpmBuild = true`.
windmill-ui> 2. If the error being thrown is something similar to "error:0308010C:digita
l envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to y
our derivation
windmill-ui>   See https://github.com/webpack/webpack/issues/14532 for more information.
windmill-ui>
error: builder for '/nix/store/m2y8xa299l3ccxnzks0sgh7wbfrck1vr-windmill-ui-1.184.0.drv'
 failed with exit code 1;
       last 25 log lines:
       >
       > FATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - Java
Script heap out of memory
       >  1: 0xab4728 node::Abort() [/nix/store/x8vrc1c6r8nn454whr99bxc5hdy5ybjf-nodejs-
18.18.0/bin/node]
       >  2: 0x9a4839  [/nix/store/x8vrc1c6r8nn454whr99bxc5hdy5ybjf-nodejs-18.18.0/bin/n
ode]
       >  3: 0xcc1ec0 v8::Utils::ReportOOMFailure(v8::internal::Isolate*, char const*, b
ool) [/nix/store/x8vrc1c6r8nn454whr99bxc5hdy5ybjf-nodejs-18.18.0/bin/node]
       >  4: 0xcc228b v8::internal::V8::FatalProcessOutOfMemory(v8::internal::Isolate*,
       >  5: 0xea67a5  [/nix/store/x8vrc1c6r8nn454whr99bxc5hdy5ybjf-nodejs-18.18.0/bin/n
       >  6: 0xea687b  [/nix/store/x8vrc1c6r8nn454whr99bxc5hdy5ybjf-nodejs-18.18.0/bin/n
       >  7: 0xeb9c6a v8::internal::Heap::PerformGarbageCollection(v8::internal::Garbage
       >  8: 0xebaa85 v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace,
       >  9: 0xe9737a v8::internal::HeapAllocator::AllocateRawWithLightRetrySlowPath(int
       > 10: 0xe98724 v8::internal::HeapAllocator::AllocateRawWithRetryOrFailSlowPath(in
       > 11: 0xe78e2d v8::internal::Factory::NewFillerObject(int, v8::internal::Allocati
       > 12: 0x12611cb v8::internal::Runtime_AllocateInYoungGeneration(int, unsigned lon
       > 13: 0x16ab8f9  [/nix/store/x8vrc1c6r8nn454whr99bxc5hdy5ybjf-nodejs-18.18.0/bin/
       > /nix/store/04skzfj94zkh62h2c592nivc7vj0ld84-npm-build-hook/nix-support/setup-ho
       >
       > ERROR: `npm build` failed
       >
       > Here are a few things you can try, depending on the error:
       > 1. Make sure your build script (build) exists
       >   If there is none, set `dontNpmBuild = true`.
       > 2. If the error being thrown is something similar to "error:0308010C:digital en
       >   See https://github.com/webpack/webpack/issues/14532 for more information.
       >
       For full logs, run 'nix log /nix/store/m2y8xa299l3ccxnzks0sgh7wbfrck1vr-windmill-
error: 1 dependencies of derivation '/nix/store/7s66hw4rgd3h1ipw8w8b89c1kd9ncxwx-windmil
l-1.184.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/byg7419ka6fzf6ydkg2fkv7bb67i2vpi-review-
shell.drv' failed to build
┏━ 1 Errors:
 ⋮
┃        >   If there is none, set `dontNpmBuild = true`.
┃        > 2. If the error being thrown is something similar to "error:0308010C:digital…
┃        >   See https://github.com/webpack/webpack/issues/14532 for more information.
┃        >
┃        For full logs, run 'nix log /nix/store/m2y8xa299l3ccxnzks0sgh7wbfrck1vr-windmi…
┣━ Dependency Graph:
```

I'll try updating again later on. I've never seen this js error.
