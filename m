From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Sun, 08 Jun 2025 21:04:23 +0000
Message-ID: <414837.rc2134826611@nixpkgs.nixlore.dev>
In-Reply-To: <414837.patch.a59d2ae679c4@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev> <414837.patch.a59d2ae679c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#discussion_r2134826611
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

Bun does not have a `--offline` flag, but also does not error if one is given so that it can be aliases as node properly.

See [the last attempt at a bun.fetchDeps PR](https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1965258306).
