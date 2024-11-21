From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Thu, 21 Nov 2024 06:30:30 +0000
Message-ID: <331011.rc1851437470@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1851355733@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1851355733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1851437470
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -68,24 +132,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      zig = finalAttrs.finalPackage;
> -    };
> -    stdenv = callPackage ./stdenv.nix {
> -      zig = finalAttrs.finalPackage;
> +    hook = callPackage ./hook.nix { zig = finalAttrs.finalPackage; };
> +
> +    bintools-unwrapped = callPackage ./bintools.nix { zig = finalAttrs.finalPackage; };
> +    bintools = wrapBintoolsWith { bintools = finalAttrs.finalPackage.bintools-unwrapped; };

I think that bintools typo caused this problem.
