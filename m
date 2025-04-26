From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Sat, 26 Apr 2025 01:34:54 +0000
Message-ID: <401798.rc2061100010@nixpkgs.nixlore.dev>
In-Reply-To: <401798.patch.fd7cdab61f9f@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.patch.fd7cdab61f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2061100010
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +        --prefix PYTHONPATH : "${pythonPath}"
> +      makeWrapper ${lib.getExe python.pkgs.celery} $out/bin/celery \
> +        --prefix PYTHONPATH : "${pythonPath}:$out/lib/docs/src"
> +      makeWrapper ${lib.getExe python.pkgs.gunicorn} $out/bin/gunicorn \
> +        --prefix PYTHONPATH : "${pythonPath}:$out/lib/docs/src"
> +
> +      runHook postInstall
> +    '';

Do we need to overwrite the complete installPhase? Is installing docs into `${python.sitePackages` a problem? Is the install incomplete otherwise? I would imagine we would just need to create the wrapper and maybe fix permissions.
