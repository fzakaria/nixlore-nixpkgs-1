From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Tue, 12 Mar 2024 13:23:25 +0000
Message-ID: <272895.rc1521459265@nixpkgs.nixlore.dev>
In-Reply-To: <272895.r1930987681@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev> <272895.r1930987681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#discussion_r1521459265
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-access-server/update.sh b/pkgs/by-name/wg/wg-access-server/update.sh
> @@ -0,0 +1,24 @@
> [...]
> +    exit 0
> +fi
> +
> +rm -f package-lock.json
> +wget "$url/web/package-lock.json"
> +npm_hash=$(prefetch-npm-deps package-lock.json)
> +sed -i 's#npmDepsHash = "[^"]*"#npmDepsHash = "'"$npm_hash"'"#' default.nix
> +trap 'rm -f package-lock.json' EXIT

I think SuperSandro2000 meant replacing the above `rm -f` line with the trap, so it gets cleaned up even if the update script gets interrupted or errors out for whatever reason. Not too important, though.
