From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Thu, 21 Nov 2024 05:44:10 +0000
Message-ID: <331011.rc1851393169@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1851355733@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1851355733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1851393169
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

This one is strange to me since it should be just pulling the default bintools.
