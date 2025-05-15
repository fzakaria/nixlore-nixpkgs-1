From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option... again
Date: Thu, 15 May 2025 16:18:04 +0000
Message-ID: <402399.rc2091554465@nixpkgs.nixlore.dev>
In-Reply-To: <402399.patch.487d1383c883@nixpkgs.nixlore.dev>
References: <402399@nixpkgs.nixlore.dev> <402399.patch.487d1383c883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402399#discussion_r2091554465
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

Will this not affect everyone having a `~/.config/direnv/direnv.toml` file?

If I'm reading https://github.com/direnv/direnv/blob/dfdbc97a38cb72d3cf93e22ec4b573faafef30b5/internal/cmd/config.go#L94-L97 correctly, then the path in the home dir will not be used when this variable is set globally.
