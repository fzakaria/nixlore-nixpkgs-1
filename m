From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 15:26:56 +0000
Message-ID: <324127.rc1713008307@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1712990698@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1712990698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1713008307
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,318 @@
> [...]
> +    inherit version;
> +    src = "${src}/machine-learning";
> +    pyproject = true;
> +
> +    postPatch = ''
> +      substituteInPlace pyproject.toml --replace-fail 'fastapi-slim' 'fastapi'
> +
> +      # Allow immich to use pydantic v2

> Is that really a good use of hydra resources?

No. I opened an upstream PR so we can use pydantic v2: https://github.com/immich-app/immich/pull/11701
