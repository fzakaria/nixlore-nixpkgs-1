From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: handle duplicate grammars
Date: Tue, 03 Sep 2024 03:51:29 +0000
Message-ID: <339076.rc1741393150@nixpkgs.nixlore.dev>
In-Reply-To: <339076.patch.a3fe631e5218@nixpkgs.nixlore.dev>
References: <339076@nixpkgs.nixlore.dev> <339076.patch.a3fe631e5218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339076#discussion_r1741393150
X-GitHub-Login: stephen-huan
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

Should we log the drop here, e.g. `(lib.warn "ignoring duplicate grammar ${lib.getName res}" res)` or is that too noisy? If we warn, then we could have _both_ this filtering mechanism (which provides the warnings) _and_ `ln -sf` (which guarantees the build always succeeds).
