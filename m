From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Wed, 03 Jul 2024 00:49:27 +0000
Message-ID: <324127.rc1663339290@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1663339290
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +      rm poetry.lock
> +
> +      # opencv is named differently
> +      substituteInPlace pyproject.toml \
> +        --replace-fail 'opencv-python-headless = ">=4.7.0.72,<5.0"' "" \
> +        --replace-fail 'setuptools = "^68.0.0"' 'setuptools = "*"' \
> +        --replace-fail 'fastapi-slim' 'fastapi' \
> +        --replace-fail 'pydantic = "^1.10.8"' 'pydantic = "*"'

```suggestion
    pyproject = true;

    postPatch = ''
      rm poetry.lock

      substituteInPlace pyproject.toml \
        --replace-fail 'fastapi-slim' 'fastapi'
```

also, is the upstream lockfile broken? any reason to remove it?
