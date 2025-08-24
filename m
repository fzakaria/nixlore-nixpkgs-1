From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: declare ignore patterns (resolves #268282)
Date: Sun, 24 Aug 2025 06:12:15 +0000
Message-ID: <353770.rc2296524795@nixpkgs.nixlore.dev>
In-Reply-To: <353770.rc2289453591@nixpkgs.nixlore.dev>
References: <353770@nixpkgs.nixlore.dev> <353770.rc2289453591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353770#discussion_r2296524795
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

That definitely sounds like an improvement!
