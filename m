From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codecompanion.nvim: init at 2024-10-09
Date: Wed, 18 Sep 2024 08:18:08 +0000
Message-ID: <334011.rc1764608211@nixpkgs.nixlore.dev>
In-Reply-To: <334011.rc1762791533@nixpkgs.nixlore.dev>
References: <334011@nixpkgs.nixlore.dev> <334011.rc1762791533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334011#discussion_r1764608211
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -341,6 +341,10 @@
>      src = "${nodePackages."@yaegassy/coc-nginx"}/lib/node_modules/@yaegassy/coc-nginx";
>    };
>  
> +  codecompanion-nvim = super.codecompanion-nvim.overrideAttrs {
> +    dependencies = with self; [ curl plenary-nvim nvim-treesitter ];

@teto maybe we should replace all those patches with just adding the program to dependencies? Seems much better than patching (== providing debug hell for upstream devs) and much better UX than `passthru.initLua` (initLua is hard to find)
