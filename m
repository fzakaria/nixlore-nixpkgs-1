From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: handle duplicate grammars
Date: Tue, 03 Sep 2024 04:40:10 +0000
Message-ID: <339076.rc1741415934@nixpkgs.nixlore.dev>
In-Reply-To: <339076.rc1741393150@nixpkgs.nixlore.dev>
References: <339076@nixpkgs.nixlore.dev> <339076.rc1741393150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339076#discussion_r1741415934
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -40,6 +40,15 @@ let
> [...]
>              (f (tree-sitter.builtGrammars // builtGrammars));
> +          filterDuplicateGrammars = lib.lists.foldl' (
> +            res: new-el:
> +              if lib.lists.any (old-el:
> +                # `meta.name` contains something like `c-grammar-0.0.0+rev=be23d2c`
> +                new-el.meta.name == old-el.meta.name
> +              ) res
> +              then res

for reference, heres what it looks like when you trace the removed ones and use withAllGrammars hahaha

```
nix build --show-trace .
warning: Git tree '/home/birdee/birdeeSystems' is dirty
trace: vimplugin-treesitter-grammar-c_sharp
trace: vimplugin-treesitter-grammar-embedded_template
trace: vimplugin-treesitter-grammar-git_config
trace: vimplugin-treesitter-grammar-git_rebase
trace: vimplugin-treesitter-grammar-godot_resource
trace: vimplugin-treesitter-grammar-haskell_persistent
trace: vimplugin-treesitter-grammar-janet_simple
trace: vimplugin-treesitter-grammar-markdown_inline
trace: vimplugin-treesitter-grammar-nim_format_string
trace: vimplugin-treesitter-grammar-ocaml_interface
trace: vimplugin-treesitter-grammar-php_only
trace: vimplugin-treesitter-grammar-poe_filter
trace: vimplugin-treesitter-grammar-ssh_config
trace: vimplugin-treesitter-grammar-ada
trace: vimplugin-treesitter-grammar-agda
trace: vimplugin-treesitter-grammar-angular
trace: vimplugin-treesitter-grammar-apex
trace: vimplugin-treesitter-grammar-arduino
trace: vimplugin-treesitter-grammar-asm
trace: vimplugin-treesitter-grammar-astro
trace: vimplugin-treesitter-grammar-authzed
trace: vimplugin-treesitter-grammar-awk
trace: vimplugin-treesitter-grammar-bash
trace: vimplugin-treesitter-grammar-bass
trace: vimplugin-treesitter-grammar-beancount
trace: vimplugin-treesitter-grammar-bibtex
trace: vimplugin-treesitter-grammar-bicep
trace: vimplugin-treesitter-grammar-bitbake
trace: vimplugin-treesitter-grammar-blueprint
trace: vimplugin-treesitter-grammar-bp
trace: vimplugin-treesitter-grammar-c
trace: vimplugin-treesitter-grammar-c_sharp
trace: vimplugin-treesitter-grammar-c_sharp
trace: vimplugin-treesitter-grammar-cairo
trace: vimplugin-treesitter-grammar-capnp
trace: vimplugin-treesitter-grammar-chatito
trace: vimplugin-treesitter-grammar-clojure
trace: vimplugin-treesitter-grammar-cmake
trace: vimplugin-treesitter-grammar-comment
trace: vimplugin-treesitter-grammar-commonlisp
trace: vimplugin-treesitter-grammar-cooklang
trace: vimplugin-treesitter-grammar-corn
trace: vimplugin-treesitter-grammar-cpon
trace: vimplugin-treesitter-grammar-cpp

...

I think you get the idea, its ALL of em
```
