From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r2r,pythonPackages311.{flupy,vecs}: init at 0.2.51
Date: Fri, 12 Jul 2024 14:50:33 +0000
Message-ID: <326237.rc1676053061@nixpkgs.nixlore.dev>
In-Reply-To: <326237.r2175082755@nixpkgs.nixlore.dev>
References: <326237@nixpkgs.nixlore.dev> <326237.r2175082755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326237#discussion_r1676053061
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r2/r2r/package.nix b/pkgs/by-name/r2/r2r/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'fastapi = "^0.109.2"' 'fastapi = "*"' \
> +      --replace-fail 'redis = "^5.0.4"' 'redis = "*"' \
> +      --replace-fail 'fsspec = "^2024.6.0"' 'fsspec = "*"' \
> +      --replace-fail 'uvicorn = "^0.27.0.post1"' 'uvicorn = "*"'
> +  '';

Can we use `pythonRelaxDeps`?
