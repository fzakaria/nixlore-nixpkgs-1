From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.luau-lsp-nvim: init at 2025-02-01
Date: Tue, 06 May 2025 14:16:29 +0000
Message-ID: <404504.rc2075582466@nixpkgs.nixlore.dev>
In-Reply-To: <404504.patch.ced8683b7c27@nixpkgs.nixlore.dev>
References: <404504@nixpkgs.nixlore.dev> <404504.patch.ced8683b7c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404504#discussion_r2075582466
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1688,6 +1688,10 @@ in
>      checkInputs = [ self.luasnip ];
>    };
>  
> +  luau-lsp-nvim = super.luau-lsp-nvim.overrideAttrs {
> +    dependencies = [ self.plenary-nvim ];

Something like this

```suggestion
    dependencies = [ self.plenary-nvim ];
    
    # TODO: add luau-lsp to nixpkgs (#395892)
    # runtimeDeps = [ luau-lsp ];
```
