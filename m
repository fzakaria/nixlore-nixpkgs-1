From: "CnTeng" <CnTeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: init at 2024-09-30
Date: Fri, 13 Sep 2024 05:40:09 +0000
Message-ID: <332758.rc1758211193@nixpkgs.nixlore.dev>
In-Reply-To: <332758.rc1758171516@nixpkgs.nixlore.dev>
References: <332758@nixpkgs.nixlore.dev> <332758.rc1758171516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332758#discussion_r1758211193
X-GitHub-Login: CnTeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -911,6 +911,15 @@
>      passthru.python3Dependencies = ps: [ ps.jupytext ];
>    };
>  
> +  kulala-nvim = super.kulala-nvim.overrideAttrs {
> +    dependencies = with self; [ (nvim-treesitter.withPlugins (p: [ p.http ])) ];

What is the right way? I don't known.
https://github.com/NixOS/nixpkgs/blob/1355a0cbfeac61d785b7183c0caaec1f97361b43/pkgs/applications/editors/vim/plugins/overrides.nix#L1413
https://github.com/NixOS/nixpkgs/blob/1355a0cbfeac61d785b7183c0caaec1f97361b43/pkgs/applications/editors/vim/plugins/overrides.nix#L1448
https://github.com/NixOS/nixpkgs/blob/1355a0cbfeac61d785b7183c0caaec1f97361b43/pkgs/applications/editors/vim/plugins/overrides.nix#L1491

If it overwrites user configuration, those plugins are all broken.
