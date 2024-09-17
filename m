From: "david-r-cox" <david-r-cox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codecompanion.nvim: init at 2024-10-09
Date: Tue, 17 Sep 2024 17:50:41 +0000
Message-ID: <334011.rc1763650839@nixpkgs.nixlore.dev>
In-Reply-To: <334011.rc1762791533@nixpkgs.nixlore.dev>
References: <334011@nixpkgs.nixlore.dev> <334011.rc1762791533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334011#discussion_r1763650839
X-GitHub-Login: david-r-cox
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

Not sure I follow -- why's that?

I've added a `nixpkgs-review` report and tested the plugin with my home-manager config against Ollama:
https://github.com/david-r-cox/nixos-config/compare/main...codecompanion.nvim

Both the plugin itself and text generation appear to be working as expected.
