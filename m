From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Mon, 12 May 2025 21:34:11 +0000
Message-ID: <406531.c2874210171@nixpkgs.nixlore.dev>
In-Reply-To: <406531@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#issuecomment-2874210171
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


There are three separate things here: data, configuration, and helper
functions. I'd like to have public the data (I should push a draft today
still...) and a single function: `DB -> Configuration -> PackageSet`. Wdyt?

On 12/05/2025 21.09, Connor Baker wrote:
> @ConnorBaker commented on this pull request.
>
>
>
>> +  cudaLib = import ../development/cuda-modules/lib;
> +
>    cudaPackages_11_0 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.0"; };
>    cudaPackages_11_1 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.1"; };
>
> I would like to have `cudaLib` exposed outside of the CUDA package set since it does not depend on the CUDA version or architecture. Having it at the top level is also important because if out-of-tree consumers modify it (e.g., by adding new GPUs), those changes are propagated to all consumers of `cudaLib`. One such example where that's important is the `pkgsCuda` attribute set I'd like to introduce in https://github.com/NixOS/nixpkgs/pull/406568: https://github.com/NixOS/nixpkgs/pull/406568/commits/eb044ff0e142cfe5cef8f57d0d1557ac4d1bb253.
>
--
SomeoneSerge <https://someonex.net>
