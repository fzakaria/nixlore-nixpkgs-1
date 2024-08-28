From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/foot: init
Date: Wed, 28 Aug 2024 12:46:28 +0000
Message-ID: <333390.rc1734613016@nixpkgs.nixlore.dev>
In-Reply-To: <333390.patch.89f10dc1a8b5@nixpkgs.nixlore.dev>
References: <333390@nixpkgs.nixlore.dev> <333390.patch.89f10dc1a8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333390#discussion_r1734613016
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    };
> +    programs = {
> +      foot.settings.globalSection.include = lib.optionals (cfg.theme != null) [
> +        "${pkgs.foot.themes}/share/foot/themes/${cfg.theme}"
> +      ];
> +      # https://codeberg.org/dnkl/foot/wiki#user-content-shell-integration
> +      bash.interactiveShellInit = lib.mkIf cfg.enableBashIntergration ". ${./bashrc}";
> +      fish.interactiveShellInit = lib.mkIf cfg.enableFishIntergration ". ${./config.fish}";

```suggestion
      fish.interactiveShellInit = lib.mkIf cfg.enableFishIntergration "source ${./config.fish}";
```


> . (a single period) is an alias for the source command. The use of . is deprecated in favour of source, and . will be removed in a future version of fish.

https://fishshell.com/docs/current/cmds/source.html
