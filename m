From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Sun, 08 Jun 2025 21:15:08 +0000
Message-ID: <414837.rc2134828723@nixpkgs.nixlore.dev>
In-Reply-To: <414837.patch.a59d2ae679c4@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev> <414837.patch.a59d2ae679c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#discussion_r2134828723
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-bun-deps/bun-config-hook.sh b/pkgs/build-support/node/fetch-bun-deps/bun-config-hook.sh
> @@ -0,0 +1,144 @@
> [...]
> +    echo "test" > "$bun_cache_dir/test-cache.txt"
> +    echo "test" > "$HOME/.bun/test-bun.txt"
> +
> +    echo "DEBUG: Created test files to verify directories are writable"
> +
> +    # Create a bunfig.toml file to explicitly configure Bun
> +    cat > "$PWD/bunfig.toml" << EOF
> +[install]

As far as I am aware, unfortunately bun currently can't install from an offline cache and properly guarantee that nothing is fetched without a workaround, you can opt to install it manually and create `node_modules` yourself or wait for offline tarball support.

See [here](https://github.com/oven-sh/bun/issues/7956)
