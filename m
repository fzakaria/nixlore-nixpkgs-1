From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.windows-nvim: update overrides
Date: Wed, 06 Mar 2024 12:56:55 +0000
Message-ID: <292970.rc1514421947@nixpkgs.nixlore.dev>
In-Reply-To: <292970.rc1510230406@nixpkgs.nixlore.dev>
References: <292970@nixpkgs.nixlore.dev> <292970.rc1510230406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292970#discussion_r1514421947
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1774,6 +1774,10 @@
>      dependencies = with self; [ vimwiki fzf-vim ];
>    };
>  
> +  windows-nvim = super.windows-nvim.overrideAttrs {
> +    dependencies = with self; [ luajitPackages.middleclass animation-nvim ];

the luajitPackages is a mistake that should not have been merged. This will disappear once we consistently can run tests for neovim plugins.
