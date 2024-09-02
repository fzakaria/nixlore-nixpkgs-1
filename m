From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: handle duplicate grammars
Date: Mon, 02 Sep 2024 18:36:34 +0000
Message-ID: <339076.rc1741192503@nixpkgs.nixlore.dev>
In-Reply-To: <339076.rc1741176576@nixpkgs.nixlore.dev>
References: <339076@nixpkgs.nixlore.dev> <339076.rc1741176576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339076#discussion_r1741192503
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

nope actually didnt solve it apparently. It solved it for a good portion of them but its still hitting ones like norg and failing.

I had been having the new issue with withAllGrammars and so I went to the workaround of installing nvim-treesitter.grammarPlugins directly and that works.

When I went to test your pull, I put withAllGrammars back to test if there was improvement.

I'm still getting the same error, but it made it through more of the list than before at least!

```
ln: failed to create symbolic link '/nix/store/53675h88qcprjj3q3lck8w461r3pvh3v-vimplugin-treesitter-grammars/parser/norg.so
```
