From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-worktree-switcher: init at 0.2.4
Date: Thu, 05 Dec 2024 00:43:23 +0000
Message-ID: <355484.rc1870463907@nixpkgs.nixlore.dev>
In-Reply-To: <355484.rc1865004550@nixpkgs.nixlore.dev>
References: <355484@nixpkgs.nixlore.dev> <355484.rc1865004550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355484#discussion_r1870463907
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/git-worktree-switcher.nix b/nixos/modules/programs/git-worktree-switcher.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +
> +let
> +  prg = config.programs;
> +  cfg = prg.git-worktree-switcher;
> +
> +  initScript = ''
> +    eval "$(command ${pkgs.git-worktree-switcher}/bin/wt init $(basename $SHELL))"

May I ask why would you want use 2 different scripts when we can just use `eval $(${getExe pkgs.git-worktree-switcher} init ${shell})` for everything? I'd keep one script for all to keep it simple but if there's a reason why this is better I'll gladly learn something.
