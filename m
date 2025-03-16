From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] u-config: wrap with pkg-config-wrapper and update to 0.33.3
Date: Sun, 16 Mar 2025 21:19:22 +0000
Message-ID: <357648.rc1997713277@nixpkgs.nixlore.dev>
In-Reply-To: <357648.rc1997256708@nixpkgs.nixlore.dev>
References: <357648@nixpkgs.nixlore.dev> <357648.rc1997256708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357648#discussion_r1997713277
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    # Every pkg-config implementation needs distro-specific configuration for where the .pc
> +    # files are installed, hence the default Makefile does not contain target for building
> +    # and installation, only for development. Instead of using it, we build the u-config via
> +    # manual CC invocation. Since on NixOS there is no global pc-path we set it to /var/empty
> +    # and rely on pkg-config-wrapper to provide the correct search path at runtime.

If I understood correctly then similar shenanigans are already done by the `pkg-config-wrapper`. The problem in NixOS is that transitive dependencies are hidden so their `.pc` files can't be found by `pkg-config` when listed by direct dependencies in `Requires.private`. This would have to be fixed by either propagating private deps or patching absolute paths into `.pc` file like the comment linked above suggested – I've managed to build glib without the patch by propagating some private dependencies in its direct dependencies.
