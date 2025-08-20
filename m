From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: declare ignore patterns (resolves #268282)
Date: Wed, 20 Aug 2025 22:42:19 +0000
Message-ID: <353770.rc2289453591@nixpkgs.nixlore.dev>
In-Reply-To: <353770.patch.7a223b26858a@nixpkgs.nixlore.dev>
References: <353770@nixpkgs.nixlore.dev> <353770.patch.7a223b26858a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353770#discussion_r2289453591
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -209,6 +211,13 @@ let
> [...]
>                  ''
> +                /*
> +                  Check if we are configuring a folder which has ignore patterns.
> +                  If it does, write the ignore patterns to the rest API.
> +                */
> +                + lib.optionalString ((conf_type == "dirs") && (new_cfg.ignorePatterns != [ ])) ''
> +                  curl -d '{"ignore": ${builtins.toJSON new_cfg.ignorePatterns}}' -X POST ${s.ignoreAddress}?folder=${new_cfg.id}
> +                ''

What happens if I configure some ignore patterns, and then remove the code that configures the ignore patterns? IIUC, won't I still have the ignore patterns configured?
