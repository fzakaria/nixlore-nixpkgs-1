From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: added support for plugin alias handling
Date: Mon, 07 Jul 2025 11:12:56 +0000
Message-ID: <417247.rc2189746778@nixpkgs.nixlore.dev>
In-Reply-To: <417247.patch.b5b6e0193d93@nixpkgs.nixlore.dev>
References: <417247@nixpkgs.nixlore.dev> <417247.patch.b5b6e0193d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417247#discussion_r2189746778
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
> @@ -83,40 +84,72 @@ caddy.overrideAttrs (
> [...]
> +            done < <(echo "$build_info_output")
> +
> +            if (( found == 0 )); then
> +              echo "Plugin \"$base\" not found in build:"
> +              echo "  specified: \"$base@$specified\""
> +              echo "  plugin does not exist in the xcaddy build output:"
> +              echo "  - if you are using `go.mod` alias or other advanced usage(s), set `doInstallCheck = false` or write your own `installCheckPhase` in `caddy.withPlugins` call"
> +              echo "  - if you are sure this error is caused by packaging, or caused by caddy/xcaddy, raise an issue with nixpkgs or upstream"

kinda duplicated with above
