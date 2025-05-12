From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages: introduce cudaLib and switch from backendStdenv to cudaStdenv
Date: Mon, 12 May 2025 16:24:24 +0000
Message-ID: <405751.c2873215992@nixpkgs.nixlore.dev>
In-Reply-To: <405751@nixpkgs.nixlore.dev>
References: <405751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405751#issuecomment-2873215992
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. IMO we should reserve the name `cudaStdenv` for when it's actually sufficient to build a package with CUDA support. The reason `backendStdenv` was not named that is because it isn't a "cuda stdenv". Let's brainstorm what's missing: having to _simultaneously_ add nvcc and cudart (and the custom stdenv) is one part of the puzzle

Fair point -- I'm thinking:

```nix
{
  # NVCC is required to compile CUDA code.
  nativeBuildInputs = [ cuda_nvcc ];
  # The CUDA runtime is required by most CUDA applications and depends on the headers
  # provided by CCCL.
  buildInputs =
    [
      cuda_cudart
      cuda_cccl
    ]
    # CUDA compat is included when non-null and available on the host platform.
    ++ lib.optionals (cuda_compat != null && lib.availableOn stdenv.hostPlatform cuda_compat) [
      cuda_compat
    ];
}
```

> 2. I think we should make as many of the helpers we have "private" as we can: this applies to most of the content of `cudaFlags` (`flags`? let's delete one of these too) and I think should apply to `cudaLib`. By "making private" I mean changing the names to begin with `__` and documenting them as private (subject to change, including in a backport) in the manual.

My intention with introducing `cudaLib` was to create a centralized library of functions and data necessary to create, modify, or extend CUDA package sets, both to float out commonalities in our packaging in-tree and to enable out-of-tree users to make use of our tooling without needing to vendor or duplicate a bunch of stuff we don't otherwise expose. I'm not opposed to making some of them private (or migrating them to `lib` proper), but I feel that doing that for the majority would be counter to what I want for `cudaLib`. Does that make sense, and or do you have thoughts on how to expose a minimal public interface which still allows for re-use?

On the topic of `flags`, I've had a `TODO` hanging around for a while to remove `cudaFlags` -- do you have a preference for one name over the other? I like `flags` because it's short, but `cudaFlags` makes it more clear what it is in cases where it's inherited in package expressions outside of the `cudaPackages` scope. In the same vein, I'm supposing we'd call our standard environment `cudaStdenv` and not just `stdenv`. On the other hand, having the `cuda` prefix within the `cudaPackages` scope feels repetitive... but at least you know which scope it's coming from!
