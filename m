From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.faust-nvim: init at 2022-06-01
Date: Tue, 18 Feb 2025 14:45:52 +0000
Message-ID: <383070.rc1959899511@nixpkgs.nixlore.dev>
In-Reply-To: <383070.patch.36016cf26b68@nixpkgs.nixlore.dev>
References: <383070@nixpkgs.nixlore.dev> <383070.patch.36016cf26b68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383070#discussion_r1959899511
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1099,6 +1099,17 @@ in
>      dependencies = [ self.nui-nvim ];
>    };
>  
> +  faust-nvim = super.faust-nvim.overrideAttrs {
> +    checkInputs = with self; [
> +      luasnip
> +      nvim-fzf
> +    ];

Looks like upstream lists `nvim-fzf` and a required dependency, not optional.
