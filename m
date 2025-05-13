From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Tue, 13 May 2025 22:59:46 +0000
Message-ID: <406531.rc2087746442@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2085382953@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2085382953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2087746442
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2732,6 +2732,8 @@ with pkgs;
>  
>    cron = isc-cron;
>  
> +  cudaLib = import ../development/cuda-modules/lib;
> +
>    cudaPackages_11_0 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.0"; };
>    cudaPackages_11_1 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.1"; };

Following up on the discussions we've had asynchronously:

- Out-of-tree support as such requires two public pieces of information:
  - (extendible) static data, and
  - the package set constructor (`Data -> Configuration -> PackageSet`,

  where `Configuration` is version/tag constraints but may include extra extensions, extra fixups, etc.). Implicit here are the "fixups" and "shims", hidden inside the "constructor" (keep this way?). This PR gathers the data we've used so far into `data.nix`. https://github.com/NixOS/nixpkgs/pull/406740 is to unify `data.nix` with the machine-readable part of the "knowledge". We're yet to sketch the "constructor".
- DX-wise we do want to establish a few fixpoints to facilitate propagation of overrides to the multiple ps instances used by Nixpkgs: a fixpoint for extensions, for fixups, for "static data". We do want to keep them to the minimum though, so as not to commit to supporting a wider interface. Connor you mentioned you had a PR for `cudaPackagesExtensions` open?
- In the current form it's a bit backward that `cudaLib` is defined outside `cudaPackages` but is only used inside. In the formalism established above, the motivation is obscured by the fact we haven't isolated the "constructor" yet.
- I'd also potentially abstain from exposing anything that doesn't need to be a fixpoint
