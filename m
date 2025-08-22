From: "zorrobert" <zorrobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: declare ignore patterns (resolves #268282)
Date: Fri, 22 Aug 2025 08:50:44 +0000
Message-ID: <353770.rc2293122210@nixpkgs.nixlore.dev>
In-Reply-To: <353770.rc2289453591@nixpkgs.nixlore.dev>
References: <353770@nixpkgs.nixlore.dev> <353770.rc2289453591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353770#discussion_r2293122210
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

Yes, that is correct. This is not ideal, as you said it leaves stale state behind, but I don't think we should override existing patterns if the option is not defined. 
This option is new and if we were to override existing patterns, current users of the module would see their manually set ignore patterns "suddenly disappear" after they update the module. Removing the patterns could lead to a lot of data getting downloaded to a location where the user doesn't want it and cleaning that up would be very annoying.
Again, it's not ideal, but I think this solution is less likely to cause annoyance, because you can remove the patterns manually using the WebUI or set the option to be empty.
