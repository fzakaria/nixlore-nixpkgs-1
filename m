From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Mon, 28 Apr 2025 08:39:39 +0000
Message-ID: <401798.rc2063190584@nixpkgs.nixlore.dev>
In-Reply-To: <401798.rc2061100010@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.rc2061100010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2063190584
X-GitHub-Login: soyouzpanda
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

If we do not overwrite the installPhase, it does not copy the Django's `manage.py` file.
I'm not going to lie that I took example on glitchtip and tandoor-recipes to see what they did, and they completely overwrite the installPhase.

I think we could copy the `manage.py` afterwards, but don't know if it is correct to do so.
