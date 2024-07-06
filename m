From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Sat, 06 Jul 2024 20:29:50 +0000
Message-ID: <322573.rc1667435521@nixpkgs.nixlore.dev>
In-Reply-To: <322573.patch.5c5b65579976@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.patch.5c5b65579976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1667435521
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  # @cloudflare/vitest-pool-workers wanted to run a server as part of the build process
> +  # so I simply removed it
> +  postBuild = ''
> +    rm -fr packages/vitest-pool-workers
> +    NODE_ENV="production" pnpm --filter miniflare run build
> +    NODE_ENV="production" pnpm --filter wrangler run build
> +    # pnpm --offline deploy --frozen-lockfile  --ignore-script  --filter=bash-language-server server-deploy

This line doesn't need to be here, right?
