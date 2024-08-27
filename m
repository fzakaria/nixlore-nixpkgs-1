From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/foot: init
Date: Tue, 27 Aug 2024 13:25:16 +0000
Message-ID: <333390.rc1732849391@nixpkgs.nixlore.dev>
In-Reply-To: <333390.patch.89f10dc1a8b5@nixpkgs.nixlore.dev>
References: <333390@nixpkgs.nixlore.dev> <333390.patch.89f10dc1a8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333390#discussion_r1732849391
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    };
> +    programs = {
> +      foot.settings.globalSection.include = lib.optionals (cfg.theme != null) [
> +        "${pkgs.foot.themes}/share/foot/themes/${cfg.theme}"
> +      ];
> +      # https://codeberg.org/dnkl/foot/wiki#user-content-shell-integration
> +      bash.interactiveShellInit = lib.mkIf cfg.shellIntegration ". ${./bashrc}";
> +      fish.interactiveShellInit = lib.mkIf cfg.shellIntegration ". ${./config.fish}";

Could this be more fine-grained? Like providing options for separately enabling different shell integrations.
