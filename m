From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 23:39:50 +0000
Message-ID: <324127.rc1713080377@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1713012681@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1713012681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1713080377
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/machine-learning.nix b/pkgs/by-name/im/immich/machine-learning.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    makeWrapper ${lib.getExe python3.pkgs.gunicorn} $out/bin/machine-learning \
> +      --prefix PYTHONPATH : "$out/${python3.sitePackages}:$PYTHONPATH" \
> +      --set-default MACHINE_LEARNING_WORKERS 1 \
> +      --set-default MACHINE_LEARNING_WORKER_TIMEOUT 120 \
> +      --set-default MACHINE_LEARNING_CACHE_FOLDER /var/cache/immich \
> +      --set-default IMMICH_HOST 127.0.0.1 \
> +      --set-default IMMICH_PORT 3003 \

I don't think we have a precedent for wrapping packages with configuration envvars (other than ones we just made up ourselves, e.g. `NIXOS_OZONE_WL`). It'd be easy to cause subtle issues with the default upstream config and the user-set config by doing so, so I don't think we should start doing so, either.
