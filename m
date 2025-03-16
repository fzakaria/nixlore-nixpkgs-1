From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] u-config: wrap with pkg-config-wrapper and update to 0.33.3
Date: Sun, 16 Mar 2025 19:53:07 +0000
Message-ID: <357648.rc1997694209@nixpkgs.nixlore.dev>
In-Reply-To: <357648.rc1997256708@nixpkgs.nixlore.dev>
References: <357648@nixpkgs.nixlore.dev> <357648.rc1997256708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357648#discussion_r1997694209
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

Thanks for the heads up. NixOS doesn't follow FHS so there is no sensible path to set there, `pkg-config` has it set to some non-existent directories. I set it to `/var/empty` to be explicit about it and to avoid picking up non-nixpkgs `.pc` files when nix is installed on non-NixOS systems.

Just to make sure, I've tried compiling `glib` and `gobject-introspection` with pkg-config pointing to u-config and I was successful but only after applying https://github.com/skeeto/u-config/commit/62c88c0803f05ba33deb6151a20ca5d6b61598b6. I don't know enough about bootstrapping to understand this but similar patch is currently applied to `pkg-config` in nixpkgs and it [was causing some problems](https://github.com/NixOS/nixpkgs/issues/334195#issuecomment-2428781605). I see that it's reverted in `u-config` now.
