From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option... again
Date: Fri, 16 May 2025 00:14:11 +0000
Message-ID: <402399.rc2092127517@nixpkgs.nixlore.dev>
In-Reply-To: <402399.rc2091554465@nixpkgs.nixlore.dev>
References: <402399@nixpkgs.nixlore.dev> <402399.rc2091554465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402399#discussion_r2092127517
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -138,20 +154,11 @@ in
> [...]
> -              --set-default 'DIRENV_CONFIG' '/etc/direnv'
> -            rm -rf "$out/share/fish"
> -          '';
> -        })
> +        cfg.finalPackage
>        ];
>  
> +      variables.DIRENV_CONFIG = "/etc/direnv";

This is a partial reversion of #398717. this is the existing state of the direnv module in nixos. except it actually works. the direnv module currently does not work at all.

ideally eventually someone could PR to direnv upstream to set `/etc/direnv` to be looked for by default along with the current default config locaion
