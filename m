From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: added support for plugin alias handling
Date: Sat, 21 Jun 2025 17:09:03 +0000
Message-ID: <417247.rc2160087803@nixpkgs.nixlore.dev>
In-Reply-To: <417247.patch.b5b6e0193d93@nixpkgs.nixlore.dev>
References: <417247@nixpkgs.nixlore.dev> <417247.patch.b5b6e0193d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417247#discussion_r2160087803
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
> @@ -89,34 +89,62 @@ caddy.overrideAttrs (
> [...]
> +
> +          if [[ "$user_plugin" == *"="* ]]; then
> +            expected_in_build="''${user_plugin#*=}"
> +          fi
> +
> +          if [[ "$expected_in_build" == "$module_from_build" ]]; then
>              unset 'notfound[i]'
> +            break

Probably no need to break here since this is already the last statement of the while loop
