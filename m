From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ipylab: init at 1.0.0
Date: Thu, 13 Feb 2025 17:31:51 +0000
Message-ID: <381707.rc1954935368@nixpkgs.nixlore.dev>
In-Reply-To: <381707.rc1954870501@nixpkgs.nixlore.dev>
References: <381707@nixpkgs.nixlore.dev> <381707.rc1954870501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381707#discussion_r1954935368
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipylab/default.nix b/pkgs/development/python-modules/ipylab/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  env.HATCH_BUILD_NO_HOOKS = true;
> +
> +  dependencies = [
> +    hatch-nodejs-version
> +    ipywidgets
> +    jupyterlab
> +    numpy
> +    pillow

`hatch-nodejs-version` and `jupyterlab` had to be added to `build-system` (as it checks at build time for it), but `numpy` and `pillow` definitely are not needed. I dropped them.

Technically, `ipylab` also imports `traitlets`, but it's not specified and probably available in the environment that the notebooks run in.
