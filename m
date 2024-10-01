From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Tue, 01 Oct 2024 12:53:08 +0000
Message-ID: <344665.rc1782717170@nixpkgs.nixlore.dev>
In-Reply-To: <344665.rc1782659106@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev> <344665.rc1782659106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#discussion_r1782717170
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -171,12 +171,23 @@ let
> [...]
>        export HOSTLD=$LD_FOR_BUILD
>  
> +      # Absolute paths for tools avoid any PATH-clobbering issues.
> +      export CC=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc
> +      export LD=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}ld
> +      export AR=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}ar
> +      export NM=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}nm
> +      export STRIP=${stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}strip

There is just no strip in `stdenv.cc.bintools`.

Could this be the reason? I have difficulty navigating this, so I might be wrong, but here the strip wrapper is only generated if it's needed:

https://github.com/NixOS/nixpkgs/blame/master/pkgs/build-support/bintools-wrapper/default.nix#L361

All the other tools that don't need a wrapper, just get symlinked here:

https://github.com/NixOS/nixpkgs/blame/master/pkgs/build-support/bintools-wrapper/default.nix#L225
