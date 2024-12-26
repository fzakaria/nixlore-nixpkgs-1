From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Thu, 26 Dec 2024 15:02:02 +0000
Message-ID: <366528.rc1897969787@nixpkgs.nixlore.dev>
In-Reply-To: <366528.rc1897861164@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev> <366528.rc1897861164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1897969787
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
> @@ -44,9 +45,22 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +let
> +  # Ease adding CUDA support. See:
> +  # https://github.com/lammps/lammps/issues/4420
> +  stdenv' =
> +    if overrideStdenv && (config.cudaSupport || ((extraCmakeFlags.GPU_API or "") == "cuda")) then

> In case the "cudaSupport" is true do you want to also set the corresponding `cmakeFlags` and `buildInputs` so that lammps gets build automatically with CUDA (i.e. in a similar way we do it in openmpi)?

I think it makes the logic pretty complicated and I'm not sure I want to delve into implementing this. How many details do we want to be taken care of automatically? What do we want to happen in case someone simply sets `config.cudaSupport`? TBH, I don't like this flag at all, as it makes package maintainers' life pretty complicated, especially for complex packages such as this, and since the cuda support for every package is different and users should read the docs of such packages anyway and not simply count on `config.cudaSupport` to do the job...

Here's a list of scenarios I was able to think about that we should handle:

```
  # config.cudaSupport | packages.GPU | extraCmakeFlags.GPU_API || use cudaPackages.backendStdenv? || is valid?
  # ------------------ | ------------ | ----------------------- || ------------------------------- || ---------
  #      false         |    false     |         "opencl"        ||                                 ||
  #      true          |    false     |         "opencl"        ||                                 ||
  #      false         |    true      |         "opencl"        ||                                 ||
  #      true          |    true      |         "opencl"        ||                                 ||
  #      false         |    false     |         "cuda"          ||                                 ||
  #      true          |    false     |         "cuda"          ||                                 ||
  #      false         |    true      |         "cuda"          ||                                 ||
  #      true          |    true      |         "cuda"          ||                                 ||
  #      false         |    false     |         "hip"           ||                                 ||
  #      true          |    false     |         "hip"           ||                                 ||
  #      false         |    true      |         "hip"           ||                                 ||
  #      true          |    true      |         "hip"           ||                                 ||
```

Not only that, there are the cases where `packages.GPU` is not specified, and/or `extraCmakeFlags.GPU_API` is not specified... And, when `opencl` GPU_API is used, you should add the `ocl-icd` package to `buildInputs`, and `cudaPackages.cudatoolkit` when `cuda` GPU_API is used.

I tried for an hour or so to implement a logic that would satisfy everyone and I got lost in the sea of options above. Not only that, I decided to revert the last revision which read the value of `config.cudaSupport`, as I want the expression to be left clean from heuristic decisions that are hard to figure out just from reading the Nix code.

I guess this is the price we pay for the full configurability of `extraCmakeFlags` (and `packages`) and `extraBuildInputs`. I added a `NOTE` comment explaining this decision.
