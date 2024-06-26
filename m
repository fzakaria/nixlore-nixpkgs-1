From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix Darwin build on staging-next
Date: Wed, 26 Jun 2024 17:33:24 +0000
Message-ID: <322388.rc1655276984@nixpkgs.nixlore.dev>
In-Reply-To: <322388.rc1654690273@nixpkgs.nixlore.dev>
References: <322388@nixpkgs.nixlore.dev> <322388.rc1654690273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322388#discussion_r1655276984
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -83,10 +83,24 @@ impure-cmds // appleSourcePackages // chooseLibs // {
> [...]
> +  # The clang integrated assembler recognises this as valid,
> +  # but unfortunately the cctools^gas GNU assembler does not;
> +  # it instead uses MOVD as the mnemonic.
> +  # The assembly that a GCC build emits is determined at build time
> +  # and cannot be changed afterwards.
> +  #
> +  # To build GNAT on x86-64 Darwin, therefore,
> +  # we need both the clang _and_ the cctools^gas assemblers to be available:

> I think maybe this entire comment fits better on binutilsDualAs than on binutils?

I can move it down. Probably a copy-paste error moving it from the old darwin.binutils definition.
