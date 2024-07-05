From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: v2.34.0 -> v3.63.2
Date: Fri, 05 Jul 2024 15:51:05 +0000
Message-ID: <324811.rc1666954130@nixpkgs.nixlore.dev>
In-Reply-To: <324811@nixpkgs.nixlore.dev>
References: <324811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324811#discussion_r1666954130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shopify-cli_3/update.sh b/pkgs/by-name/sh/shopify-cli_3/update.sh
> @@ -0,0 +1,42 @@
> [...]
> +# Make a temporary directory and make sure it's removed when the script exits
> +tmp=$(mktemp -d)
> +trap "rm -rf $tmp" EXIT
> +
> +package_dir="$(dirname "${BASH_SOURCE[0]}")"
> +pushd "$package_dir"
> +
> +curl -sf https://api.github.com/repos/Shopify/cli/releases/latest > $tmp/latest.json

```suggestion
curl -sfL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/Shopify/cli/releases/latest > $tmp/latest.json
```
