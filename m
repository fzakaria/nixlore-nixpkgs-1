From: "N-R-K" <N-R-K@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] u-config: wrap with pkg-config-wrapper and update to 0.33.3
Date: Sat, 15 Mar 2025 19:36:38 +0000
Message-ID: <357648.rc1997256708@nixpkgs.nixlore.dev>
In-Reply-To: <357648.patch.d734cff4c6d6@nixpkgs.nixlore.dev>
References: <357648@nixpkgs.nixlore.dev> <357648.patch.d734cff4c6d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357648#discussion_r1997256708
X-GitHub-Login: N-R-K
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

Just a heads up: `pc_path`, `pc_system_includedirs` & `pc_system_libdirs` virtual variables are expected to output the ["compiled in" paths and not change due to runtime configuration](https://github.com/skeeto/u-config/commit/ccd27ff688208c19bb2fbb8869876a295350c8af). Some build systems or whatnot may try to query it.

But I'm not a nix user though, so I cannot comment on whether this is fine or not. If it's fine to output `/var/empty[/...]` for these virtual variables then you can ignore this.
