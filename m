From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins.nvim-compe: deprecate for nvim-cmp
Date: Tue, 19 Nov 2024 18:12:17 +0000
Message-ID: <357347.rc1848833821@nixpkgs.nixlore.dev>
In-Reply-To: <357347.patch.f2ef8616ad1c@nixpkgs.nixlore.dev>
References: <357347@nixpkgs.nixlore.dev> <357347.patch.f2ef8616ad1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357347#discussion_r1848833821
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2604,7 +2579,8 @@ in
>    };
>  
>    tmux-complete-vim = super.tmux-complete-vim.overrideAttrs {
> -    dependencies = with self; [ nvim-compe ];
> +    # Vim plugin with optional nvim-compe lua module
> +    doCheck = false;

Technically does nothing until https://github.com/NixOS/nixpkgs/pull/352277 is implemented.
