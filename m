From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: added support for plugin alias handling
Date: Sat, 21 Jun 2025 17:17:57 +0000
Message-ID: <417247.rc2160089550@nixpkgs.nixlore.dev>
In-Reply-To: <417247.patch.b5b6e0193d93@nixpkgs.nixlore.dev>
References: <417247@nixpkgs.nixlore.dev> <417247.patch.b5b6e0193d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417247#discussion_r2160089550
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
> @@ -89,34 +89,62 @@ caddy.overrideAttrs (
> [...]
> +              fi
> +            done < <(echo "$build_info_output")
> +
> +            if (( found == 0 )); then
> +              echo "Plugin \"$base\" not found in build:"
> +              echo "  specified: \"$base@$specified\""
> +              echo "  plugin does not exist in the xcaddy build output, open an issue in nixpkgs or upstream"
> +            fi

I'd say we should add another check at the end to inform users they can disable this check as specified in https://github.com/NixOS/nixpkgs/pull/417247#issuecomment-2984917685 if they hit any error

To do this, add `doInstallCheck ? true,` inside https://github.com/NixOS/nixpkgs/blob/8e686eb5001cef2ea459ae458ea8ffa5f27a7846/pkgs/by-name/ca/caddy/plugins.nix#L29L32, and change https://github.com/NixOS/nixpkgs/blob/8e686eb5001cef2ea459ae458ea8ffa5f27a7846/pkgs/by-name/ca/caddy/plugins.nix#L86C5-L86C19 to `inherit doInstallCheck;`
