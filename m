From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kitty-scrollback-nvim: init at 2025-03-20
Date: Thu, 20 Mar 2025 16:54:40 +0000
Message-ID: <391582.rc2006076375@nixpkgs.nixlore.dev>
In-Reply-To: <391582@nixpkgs.nixlore.dev>
References: <391582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391582#discussion_r2006076375
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1521,6 +1521,12 @@ in
> [...]
>    };
>  
> +  kitty-scrollback-nvim = super.kitty-scrollback-nvim.overrideAttrs {
> +    # Make it easier to add it to your Kitty config, e.g., using home-manager:
> +    # programs.kitty.actionAliases."kitty_scrollback_nvim" = "kitten ${pkgs.vimPlugins.kitty-scrollback-nvim.kittenPath}";
> +    passthru.kittenPath = "${super.kitty-scrollback-nvim}/python/kitty_scrollback_nvim.py";
> +  };
> +

Not sure how I feel about this part. Without testing in place, this will break anytime upstream changes how they handle this internally. Looks to just be a small shortcut to save adding 20 characters.
