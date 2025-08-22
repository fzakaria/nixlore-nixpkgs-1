From: "zorrobert" <zorrobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: declare ignore patterns (resolves #268282)
Date: Fri, 22 Aug 2025 09:03:20 +0000
Message-ID: <353770.rc2293151610@nixpkgs.nixlore.dev>
In-Reply-To: <353770.rc2289453591@nixpkgs.nixlore.dev>
References: <353770@nixpkgs.nixlore.dev> <353770.rc2289453591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353770#discussion_r2293151610
X-GitHub-Login: zorrobert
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

I just noticed that using `ignorePatterns = [];` as default value causes some issues, I'm going to change it to be null instead. That way, if the option is undefined (null) the current ignore patterns won't be overridden. If the option is defined, the user hopefully read the option description and is aware that the current ignore patterns will be overridden.
Also, now you can use `ignorePatterns = [];` if the pattern should be empty, previously you had to use `ignorePatterns = [ "// comment as filler" ];` to get around the `ignorePatterns != [ ]` check you highlighted.
Thank you for the review, I wouldn't have found this issue otherwise and the change makes the option more intuitive.
