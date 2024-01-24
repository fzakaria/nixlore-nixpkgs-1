From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenvAdapters.useLibsFrom: consider reverting or changing the interface
Date: Wed, 24 Jan 2024 21:11:45 +0000
Message-ID: <283517.c1908922404@nixpkgs.nixlore.dev>
In-Reply-To: <283517@nixpkgs.nixlore.dev>
References: <283517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283517#issuecomment-1908922404
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  From the process standpoint...

Blocking nixpkgs-unstable is probably reasonable, but blocking python-updates/staging/master is somewhat unrealistic: it's too many constraints, and way too few maintainers on the python side of things (often just one if we should be honest). Blocking the unstable branches sounds reasonable, I'll check if we do.

> Does cuda compiler target x86_64? Where does it differ compared to gcc / libstdc++? 

- We support `x86_64-linux` and `aarch64-linux`.
- We so far only have the experience with nvidia's "compiler driver", `nvcc`.
- There are also cuda targets in LLVM, which we haven't yet any experience with.
- The nvcc "compiler driver" relies either gcc or clang as a back-end. It splices the sources into host and device parts. It imposes major version upperbounds on the compatible back-end compilers
- We maintain several package scopes under `cudaPackages_XX_Y`, corresponding to nvidia's releases. Each pins its own back-end gcc. When a package (say, `torch`) is configured with CUDA support, it takes its stdenv from `cudaPackages` instead of `pkgs` (this also looks pretty cumbersome, we'd be happy to remove this)
- We wrap the compilers so as to use the newest possible libstdc++ even when using an old toolchain. Up until a week ago we've been doing this ad hoc, right now we (ab)use the stdenv adapter under question

To sum up, cuda-stuff requiring old toolchains is no different from tensorflow requiring old toolchains

> Otherwise it makes sense to hold back the package on a previous compiler version (if we had a mechanism for that today).

Yes. My suggestion is that we introduce a mechanism for that (`useLibsFrom` is a possible implementation), and deliberately use it during the gcc updates instead of leaving broken packages behind or doing the upstreams' job of patching to support the new toolchain.
