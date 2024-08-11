From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 13:46:44 +0000
Message-ID: <324127.rc1712990698@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1712990698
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

Why not use `packageOverrides` as in e.g. [pkgs/applications/video/frigate/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/frigate/default.nix)?
