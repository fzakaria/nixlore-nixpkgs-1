From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: handle duplicate grammars
Date: Mon, 02 Sep 2024 19:17:35 +0000
Message-ID: <339076.rc1741210898@nixpkgs.nixlore.dev>
In-Reply-To: <339076.patch.a3fe631e5218@nixpkgs.nixlore.dev>
References: <339076@nixpkgs.nixlore.dev> <339076.patch.a3fe631e5218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339076#discussion_r1741210898
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -40,6 +40,15 @@ let
>          let
>            grammars = map grammarToPlugin
>              (f (tree-sitter.builtGrammars // builtGrammars));
> +          filterDuplicateGrammars = lib.lists.foldl' (
> +            res: new-el:
> +              if lib.lists.any (old-el:
> +                # `meta.name` contains something like `c-grammar-0.0.0+rev=be23d2c`
> +                new-el.meta.name == old-el.meta.name

```suggestion
                lib.getName new-el == lib.getName old-el
```

This seems to solve the error with norg for me, possibly also ones on different revisions
