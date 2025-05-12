From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages: introduce cudaLib and switch from backendStdenv to cudaStdenv
Date: Mon, 12 May 2025 16:49:44 +0000
Message-ID: <405751.c2873282342@nixpkgs.nixlore.dev>
In-Reply-To: <405751@nixpkgs.nixlore.dev>
References: <405751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405751#issuecomment-2873282342
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fair point -- I'm thinking:


Ja-ja, are we brainstorming already? Great. Here come some more 
considerations.


**Minor**:


- I'd move `propagatedBuildInputs = [ setupCudaHook ]` from NVCC to 
`*Stdenv` (unless cf. **Major**)

- It must be possible  to use `*Stdenv` with NVC++ and Clang instead of NVCC


**Major**


This is in response to


> In the same vein, I'm supposing we'd call our standard environment 
|cudaStdenv| and not just |stdenv|


- The difference I anticipate for `backendStdenv` and 
`cudaPackages.stdenv` is that the latter should be fit for using in 
Nixpkgs' `overrideStdenv` and should treat `cuda{Support,Capabilities` 
as part of the `hostPlatform`:

   - Rebuilding something non-CUDA, like `chromium`, with 
`cudaPackages.stdenv` should not trigger a rebuild (i.e. overlay reduces 
to a no-op and uses the modern stdenv's tools, libs, and hooks)

   - Building a real CUDA package, like `torch` and it must have a way 
to signal it "can be built with CUDA support" (NVCC in 
nativeBuildInputs? Maybe, I don't like this), enforces the compatible 
stdenv, prevents lib{c,stdc++} leakages, and adds NVCC & CUDA hooks.

   - `cudaPackages.stdenv.cudaSupport` can be used to test whether the 
platform we're building for "supports CUDA" at all; it can be used 
instead of `{ config, cudaSupport ? config.cudaSupport }` to test for 
"what's hypothetically supported" (this somehow needs to be disentangled 
from "whether the _current_package is requested to be built with CUDA 
kernels on")


Onto `cudaLib`.


> a centralized library of functions and data necessary to create, 
modify, or extend CUDA package sets


:+1: I was thinking along the same lines (would you like some 
`libcudb.nix`?), I'm surely pro-change. But this time I want to clearly 
disclaim liabilities


> I like |flags| because it's short, but |cudaFlags| makes it more 
clear what it is in cases where it's inherited in package expressions 
outside of the |cudaPackages| scope


My vote is definitely `flags`: if we inherit outside the scope we can 
choose a longer local name.
