From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Sun, 08 Jun 2025 22:06:26 +0000
Message-ID: <414837.rc2134838381@nixpkgs.nixlore.dev>
In-Reply-To: <414837.rc2134826611@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev> <414837.rc2134826611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#discussion_r2134838381
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-bun-deps/bun-config-hook.sh b/pkgs/build-support/node/fetch-bun-deps/bun-config-hook.sh
> @@ -0,0 +1,144 @@
> [...]
> +
> +    # Install dependencies from the offline cache
> +    # Using the bunfig.toml for configuration
> +    bun install \
> +        --frozen-lockfile \
> +        --no-progress \
> +        --no-save \
> +        --offline \

What I ended up doing for mine was a manual implementation of `bun install` in nix which might be useful to reference [here](https://github.com/baileyluTCD/bun2nix/blob/master/nix/lib/mkBunNodeModules.nix), however I purposely didn't contribute to nixpkgs with it since a. it looks like it would probably be a big maintenance burden and someone is likely to do a proper `--offline` flag for bun eventually and b. it wasn't feature complete i.e missing support for stuff like git packages
