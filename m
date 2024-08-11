From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 15:22:19 +0000
Message-ID: <324127.rc1713007468@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1712990698@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1712990698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1713007468
X-GitHub-Login: jvanbruegge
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

I am testing that but it basically rebuilds the whole python world. Is that really a good use of hydra resources?
