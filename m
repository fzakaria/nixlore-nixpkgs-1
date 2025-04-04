From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tiny-cuda-nn: mark as broken when !cudaSupport
Date: Fri, 04 Apr 2025 19:35:33 +0000
Message-ID: <395593.c2779589888@nixpkgs.nixlore.dev>
In-Reply-To: <395593@nixpkgs.nixlore.dev>
References: <395593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395593#issuecomment-2779589888
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the delay -- here's why passing the config is important:

CUDA redistributables from NVIDIA (`cuda_cudart`, `cuda_nvcc`, etc. -- most of `cudaPackages`) are unfree binaries. (Usually the license permits redistribution of the binaries, but not modification -- that's problematic for us because we `patchelf` them so they can find each other.)

In order to build them, `allowUnfree` must be set to `true` in the `config` argument provided when importing Nixpkgs -- from what I've seen, users (myself included) will having something like the following in `~/.config/nixpkgs/config.nix` (below is a snippet of mine):

```nix
{
  allowUnfree = true;
  cudaCapabilities = [ "8.9" ];
  cudaSupport = true;
}
```

`nixpkgs-review` may provide `allowUnfree` automatically -- I haven't looked at the source recently.

(`cudaCapabilities` specifies the GPU architectures to target -- in this case, since I am building for my 4090 I use `"8.9"` which corresponds to the Ada architecture. Specifying `cudaCapabilities` yields smaller closures, faster build times, and potentially better performance given NVCC can specialize for your intended hardware rather than using a default set of capabilities for broad support.)

`cudaSupport` should be enabled because a number of packages can be built with CUDA but do not require it to function and conditionally enable that support using when `cudaSupport` is `true`.

As an example, `python3Packages.torch` uses this pattern: https://github.com/NixOS/nixpkgs/blob/2c8d3f48d33929642c1c12cd243df4cc7d2ce434/pkgs/development/python-modules/torch/default.nix#L12

Packages like `python3Packages.torchWithCuda` are typically overrides of a base package (i.e., `python3Packages.torch`) with `cudaSupport` set to `true`: https://github.com/NixOS/nixpkgs/blob/2c8d3f48d33929642c1c12cd243df4cc7d2ce434/pkgs/top-level/python-packages.nix#L17279-L17283. That's problematic because it's not a *deep* override -- all dependencies (including transitive) the package pulls in are still built with whatever the global value of `config.cudaSupport` is. (That's why `python3Packages.torchWithCuda` also overrides `triton`, replacing it with `triton-cuda`.)

CC'ing @GaetanLepage -- what do you use when reviewing PRs for CUDA with `nixpkgs-review`?
