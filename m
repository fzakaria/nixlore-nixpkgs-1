From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Mon, 12 Aug 2024 00:03:27 +0000
Message-ID: <324127.rc1713084804@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1713012681@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1713012681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1713084804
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

> If possible things in `pkgs` shouldn't be developed with too many assumptions around what the `nixos/` will do with them.

Exactly, not-wrapping would provide the least assumptions.
