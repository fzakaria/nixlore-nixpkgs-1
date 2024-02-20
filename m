From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Tue, 20 Feb 2024 21:22:21 +0000
Message-ID: <288857.rc1496530259@nixpkgs.nixlore.dev>
In-Reply-To: <288857.patch.1e239b3ae211@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev> <288857.patch.1e239b3ae211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#discussion_r1496530259
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -204,50 +270,80 @@ let
> [...]
> +      #
> +      # Note: We should try just running https://github.com/google/jax/blob/ceb198582b62b9e6f6bdf20ab74839b0cf1db16e/build/build.py#L259-L266
> +      # instead of duplicating the logic here. Perhaps we can leverage the
> +      # `--configure_only` flag (https://github.com/google/jax/blob/ceb198582b62b9e6f6bdf20ab74839b0cf1db16e/build/build.py#L544-L548)?
> +      ''
> +        cat <<CFG > ./.jax_configure.bazelrc
> +        build --strategy=Genrule=standalone
> +        build --repo_env PYTHON_BIN_PATH="${python}/bin/python"

I think this one is also native/executed at build time... although it's not like cross-compilation currently works with python packages at all
