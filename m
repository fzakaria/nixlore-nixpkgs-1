From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python3Packages.torch: general cleanups and fixups
Date: Fri, 14 Jun 2024 15:14:18 +0000
Message-ID: <319711.rc1639978619@nixpkgs.nixlore.dev>
In-Reply-To: <319711.rc1639834568@nixpkgs.nixlore.dev>
References: <319711@nixpkgs.nixlore.dev> <319711.rc1639834568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319711#discussion_r1639978619
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -7,17 +7,9 @@
> [...]
>    autoAddDriverRunpath,
> -  effectiveMagma ?
> -    if cudaSupport then
> -      magma-cuda-static
> -    else if rocmSupport then
> -      magma-hip
> -    else
> -      magma,

I wanted to limit the override surface of the package and make it easier to override:

- by having a single argument for a package, it's unambiguous which will be used; the alternative is to know to override either `effectiveMagma` or whichever argument `effectiveMagma` selects
- moving the selection logic to the caller gives us more room to express it (since we don't need to put it all inside an expression to the right of a `?`)
- `callPackage` pulls packages from the scope it was constructed with in a strict fashion, so missing packages cause evaluation errors (even if they're unused)
- overrides of `torch` (e.g., `torchWithCuda` or `torchWithoutRocm`) are in `python-packages.nix`, so it made sense to me that the selection logic should belong in the same file (since we use package selection to ensure packages are built with proper versions of their dependencies)

I had thought about trying to do the same in the function argument attribute set in the expression itself, but even if `pkgs` was in scope for me to do the selection argument, I'd still need to use `effective*` values in the attribute set for each of the packages with selection logic. I say that because I'm not aware of a way to tell callPackages not to provide a value for some value: within the expression, I'd have no way of knowing whether arguments like `cudaPackages` were supplied by `callPackage` from `pkgs`, or if they're an override, and therefore no way of knowing whether to set `effectiveCudaPackages` to the value of `cudaPackages` or ignore it and use the package selection logic to get what should be the default value.

I'm also hesitant to use versioned package names; `torch` can build with CUDA 11.8 or 12.1, but it feels odd to require both exist by adding them as arguments to the attribute set fed to `callPackage`. I don't like the idea of picking just one of them either, as `torch.override { cudaPackages_11_8 = cudaPackages_12_1; }` feels bad to me.

What are your thoughts?
