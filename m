From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Sun, 08 Jun 2025 17:31:10 +0000
Message-ID: <414837.rc2134780429@nixpkgs.nixlore.dev>
In-Reply-To: <414837.patch.a59d2ae679c4@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev> <414837.patch.a59d2ae679c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#discussion_r2134780429
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-bun-deps/bun-config-hook.sh b/pkgs/build-support/node/fetch-bun-deps/bun-config-hook.sh
> @@ -0,0 +1,89 @@
> [...]
> +
> +bunConfigHook() {
> +    echo "Executing bunConfigHook"
> +
> +    # Use a constant HOME directory
> +    local home_dir
> +    home_dir=$(mktemp -d)
> +    export HOME="$home_dir"

Perhaps you could add the `writableTmpDirAsHomeHook` and get rid of this?
