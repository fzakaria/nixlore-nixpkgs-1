From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dsym: init at 1.0.3
Date: Wed, 25 Jun 2025 17:07:56 +0000
Message-ID: <419494.rc2167213404@nixpkgs.nixlore.dev>
In-Reply-To: <419494.rc2167019038@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev> <419494.rc2167019038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494#discussion_r2167213404
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dsym.nix b/nixos/modules/programs/dsym.nix
> @@ -0,0 +1,59 @@
> [...]
> +      type = lib.types.str;
> +      example = "https://github.com/username/dotfiles";
> +      description = "The URL to your dotfile Git repository.";
> +    };
> +
> +    dotfilePath = lib.mkOption {
> +      type = lib.types.path;
> +      default = "/home/${config.users.users.${config.users.defaultUser}.name}/.config/";

It is.

I see two ways forward:
- Simplify it and remove the defaults
- Have another option to specify the user, use it to also run the unit under that user and default the path to this users home

I'm happy to help if you need some more input.
