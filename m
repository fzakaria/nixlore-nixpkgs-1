From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Mon, 12 Aug 2024 03:05:42 +0000
Message-ID: <324127.rc1713131409@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1713012681@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1713012681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1713131409
X-GitHub-Login: D4ndellion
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

Right, but it's not being consumed by the python script, this is recreating https://github.com/immich-app/immich/blob/30aa2c9b82a2817170cf275b24ad8b3021107bf1/machine-learning/start.sh#L17 inside our wrapper. The names chosen are just the same
