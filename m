From: "rskew" <rskew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logica: init at 1.3.14159265358
Date: Sat, 11 Jul 2026 00:56:29 +0000
Message-ID: <378389.rc3562736303@nixpkgs.nixlore.dev>
In-Reply-To: <378389.rc3550400631@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev> <378389.rc3550400631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389#discussion_r3562736303
X-GitHub-Login: rskew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "logica";
> +  version = "1.3.14159265358";
> +
> +  # This package is not buildable from the GitHub repo (no setup.py),

I tried to standardise the package structure upstream, but it wasn't deemed worth it (fair enough) https://github.com/EvgSkv/logica/issues/485

It's probably best to consume the standard release output of the project (pypi) rather than re-implement the [release logic](https://github.com/EvgSkv/logica/blob/main/.github/scripts/deploy.sh)?
