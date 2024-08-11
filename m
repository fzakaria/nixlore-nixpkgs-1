From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 15:30:49 +0000
Message-ID: <324127.rc1713008819@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1713008819
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,351 @@
> [...]
> +      substituteInPlace pyproject.toml --replace-fail 'fastapi-slim' 'fastapi'
> +
> +      # Allow immich to use pydantic v2
> +      substituteInPlace app/schemas.py --replace-fail 'pydantic' 'pydantic.v1'
> +      substituteInPlace app/main.py --replace-fail 'pydantic' 'pydantic.v1'
> +      substituteInPlace app/config.py \
> +        --replace-fail 'pydantic' 'pydantic.v1' \
> +        --replace-fail '/cache' '/var/cache/immich'

We should instead set `MACHINE_LEARNING_CACHE_FOLDER` in the module.
