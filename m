From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Tue, 01 Oct 2024 23:39:12 +0000
Message-ID: <344665.rc1783645664@nixpkgs.nixlore.dev>
In-Reply-To: <344665.rc1782659106@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev> <344665.rc1782659106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#discussion_r1783645664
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

Yes. That works.
