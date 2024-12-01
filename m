From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-worktree-switcher: init at 0.2.4
Date: Sun, 01 Dec 2024 20:24:17 +0000
Message-ID: <355484.rc1865004918@nixpkgs.nixlore.dev>
In-Reply-To: <355484.patch.3318aa52de01@nixpkgs.nixlore.dev>
References: <355484@nixpkgs.nixlore.dev> <355484.patch.3318aa52de01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355484#discussion_r1865004918
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/git-worktree-switcher.nix b/nixos/modules/programs/git-worktree-switcher.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = with pkgs; [ git-worktree-switcher ];
> +
> +    programs.bash.interactiveShellInit = initScript;
> +    programs.zsh.interactiveShellInit = lib.mkIf prg.zsh.enable initScript;
> +    programs.fish.interactiveShellInit = lib.mkIf prg.fish.enable initScript;

```suggestion
    programs.fish.interactiveShellInit = lib.optionalString config.programs.fish.enable (initScript "fish");
```
