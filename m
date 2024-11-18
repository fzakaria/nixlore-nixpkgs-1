From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.grammarToPlugin: improve error message on invalid grammarPlugins
Date: Mon, 18 Nov 2024 20:23:57 +0000
Message-ID: <357062.rc1847222284@nixpkgs.nixlore.dev>
In-Reply-To: <357062.patch.600f8504be7f@nixpkgs.nixlore.dev>
References: <357062@nixpkgs.nixlore.dev> <357062.patch.600f8504be7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357062#discussion_r1847222284
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -176,7 +176,11 @@ let
> [...]
>        ];
>  
> -      nvimGrammars = lib.mapAttrsToList (name: value: value.origGrammar) vimPlugins.nvim-treesitter.grammarPlugins;
> +      nvimGrammars = lib.mapAttrsToList (
> +        name: value:
> +        (value.origGrammar or builtins.throw
> +          "additions to `pkgs.vimPlugins.nvim-treesitter.grammarPlugins` set should be passed through `pkgs.neovimUtils.grammarToPlugin` first")
> +      ) vimPlugins.nvim-treesitter.grammarPlugins;

```suggestion
      nvimGrammars = lib.mapAttrsToList (
        name: value:
        value.origGrammar
          or (builtins.throw "additions to `pkgs.vimPlugins.nvim-treesitter.grammarPlugins` set should be passed through `pkgs.neovimUtils.grammarToPlugin` first")
      ) vimPlugins.nvim-treesitter.grammarPlugins;
```

Sorry, it was just the throw needing to be grouped, was able to just test it locally and tweak and verify it worked.
