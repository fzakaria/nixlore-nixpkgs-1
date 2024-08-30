From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/foot: init
Date: Fri, 30 Aug 2024 11:27:10 +0000
Message-ID: <333390.rc1738459475@nixpkgs.nixlore.dev>
In-Reply-To: <333390.patch.89f10dc1a8b5@nixpkgs.nixlore.dev>
References: <333390@nixpkgs.nixlore.dev> <333390.patch.89f10dc1a8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333390#discussion_r1738459475
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +      systemPackages = [ cfg.package ];
> +      etc."xdg/foot/foot.ini".source = settingsFormat.generate "foot.ini" cfg.settings;
> +    };
> +    programs = {
> +      foot.settings.main.include = lib.optionals (cfg.theme != null) [
> +        "${pkgs.foot.themes}/share/foot/themes/${cfg.theme}"
> +      ];
> +      # https://codeberg.org/dnkl/foot/wiki#user-content-shell-integration

@sternenseemann 

> Where do the shell integration snippets come from

Please see the link above :)

> and what license do they have?

Nice catch.  I am not sure about that.

> I'm also not sure if it is the best behavior automatically injecting extra code into user's shells without them requesting it…

We had an discussion here: https://github.com/NixOS/nixpkgs/pull/333390#discussion_r1734610257.  I would say it is the convention.  As I said, I do not have a strong opinion on this.  Free feel to revert it if you want.
