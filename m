From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.ollama-nvim: init at 2023-12-03
Date: Tue, 19 Dec 2023 16:05:33 +0000
Message-ID: <275437.rc1431625483@nixpkgs.nixlore.dev>
In-Reply-To: <275437.patch.e7009ef00cab@nixpkgs.nixlore.dev>
References: <275437@nixpkgs.nixlore.dev> <275437.patch.e7009ef00cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275437#discussion_r1431625483
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -920,6 +920,10 @@ self: super: {
>      dependencies = with self; [ telescope-nvim plenary-nvim ];
>    };
>  
> +  ollama-nvim = super.ollama-nvim.overrideAttrs {
> +    dependencies = with super; [ plenary-nvim ];

good reflex to hink about the override !  as there is only one dependency super.plenary-nvim would have been shorter. In fact I also  think it should use the final plenary-nvim in case it's customized, so that would be self.plenary-nvim.
