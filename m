From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option... again
Date: Thu, 15 May 2025 23:08:47 +0000
Message-ID: <402399.rc2092082029@nixpkgs.nixlore.dev>
In-Reply-To: <402399.rc2091554465@nixpkgs.nixlore.dev>
References: <402399@nixpkgs.nixlore.dev> <402399.rc2091554465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402399#discussion_r2092082029
X-GitHub-Login: r-vdp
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

The code in the global direnvrc takes care of sourcing `~/.config/direnv/.direnvrc`, but not `~/.config/direnv/.direnv.toml`, so I'm still not convinced that this is actually the right thing to do.
