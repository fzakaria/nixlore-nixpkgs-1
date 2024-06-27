From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix Darwin build on staging-next
Date: Thu, 27 Jun 2024 11:36:12 +0000
Message-ID: <322388.rc1656975603@nixpkgs.nixlore.dev>
In-Reply-To: <322388.rc1654690273@nixpkgs.nixlore.dev>
References: <322388@nixpkgs.nixlore.dev> <322388.rc1654690273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322388#discussion_r1656975603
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

It was there twice, and I’d only changed it in one place. I fixed it and force-pushed, which shouldn’t affect the hydra job because it’s just a comment that changed.
