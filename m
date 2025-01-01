From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.libtorch-ffi: Fix the link to libtorch
Date: Wed, 01 Jan 2025 17:57:35 +0000
Message-ID: <367998.rc1900439213@nixpkgs.nixlore.dev>
In-Reply-To: <367998.rc1897431500@nixpkgs.nixlore.dev>
References: <367998@nixpkgs.nixlore.dev> <367998.rc1897431500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367998#discussion_r1900439213
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -144090,275 +144090,89 @@ self: {
> [...]
> +     }) ({
> +       c10 = pkgs.libtorch-bin;
> +       torch_cpu = pkgs.libtorch-bin;
> +       torch = pkgs.libtorch-bin;
> +     } // lib.optionalAttrs (pkgs.config.cudaSupport) {
> +       torch_cuda = pkgs.libtorch-bin;
> +     });
> +

> AFAIK python3Packages.torch uses pre-cxx11 ABI. It needs the extra option for compiling and linking.
So it uses the libtorch.

Huh. I wonder if we should introduce another attribute for cxx11-abi source-built torch, or just make cxx11-abi the default. "There are no stupid questions", but: could the latter cause symbol collisions with other native extensions? The new attribute, otoh, could be named `libtorch` to contrast it with `libtorch-bin`. We definitely should do one of the two, but not in this PR
