From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Sat, 06 Jul 2024 20:54:47 +0000
Message-ID: <322573.rc1667440488@nixpkgs.nixlore.dev>
In-Reply-To: <322573.rc1667435521@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.rc1667435521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1667440488
X-GitHub-Login: dezren39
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

It definitely doesn't, I think it's there because that is what the normal example is for what a standard pnpm nixos build "should" look like. This should be removed before merging but also we need to figure out if what we have above this line is actually "good enough".
