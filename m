From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Mon, 08 Jul 2024 07:31:57 +0000
Message-ID: <322573.rc1668130144@nixpkgs.nixlore.dev>
In-Reply-To: <322573.rc1667626984@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.rc1667626984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1668130144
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

I copied this from a previous version of `wrangler` somehow but now I can't find it; at the time, the point was to see if we could get it working at all, so it was a quick and dirty way to move forward.

Having looked a little more carefully, I think it could be possible to use the `wrangler.js` file directly which is put in `bin` (ie renaming it to `wrangler`)...I can try this out @dezren39 and it could make things a bit cleaner.
