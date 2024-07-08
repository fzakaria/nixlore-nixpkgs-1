From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Mon, 08 Jul 2024 07:38:56 +0000
Message-ID: <322573.rc1668138677@nixpkgs.nixlore.dev>
In-Reply-To: <322573.rc1667626984@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.rc1667626984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1668138677
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  postBuild = ''
> +    rm -fr packages/vitest-pool-workers
> +    NODE_ENV="production" pnpm --filter miniflare run build
> +    NODE_ENV="production" pnpm --filter wrangler run build
> +    # pnpm --offline deploy --frozen-lockfile  --ignore-script  --filter=bash-language-server server-deploy
> +    '';
> +
> +  # this was taken from a previous script which was generated somehow

I see this has been completely changed so I guess there is nothing to do here - thantks @dezren39!
