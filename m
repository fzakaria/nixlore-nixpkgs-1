From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/foot: init
Date: Wed, 28 Aug 2024 15:54:11 +0000
Message-ID: <333390.rc1734934782@nixpkgs.nixlore.dev>
In-Reply-To: <333390.rc1734928301@nixpkgs.nixlore.dev>
References: <333390@nixpkgs.nixlore.dev> <333390.rc1734928301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333390#discussion_r1734934782
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +      etc."xdg/foot/foot.ini".source = settingsFormat.generate "foot.ini" cfg.settings;
> +    };
> +    programs = {
> +      foot.settings.main.include = lib.optionals (cfg.theme != null) [
> +        "${pkgs.foot.themes}/share/foot/themes/${cfg.theme}"
> +      ];
> +      # https://codeberg.org/dnkl/foot/wiki#user-content-shell-integration
> +      bash.interactiveShellInit = lib.mkIf cfg.enableBashIntegration ". ${./bashrc}";

Good idea! I use such file names for syntax highlight so I add comments.
