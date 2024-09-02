From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: handle duplicate grammars
Date: Mon, 02 Sep 2024 18:49:42 +0000
Message-ID: <339076.rc1741200729@nixpkgs.nixlore.dev>
In-Reply-To: <339076.rc1741176576@nixpkgs.nixlore.dev>
References: <339076@nixpkgs.nixlore.dev> <339076.rc1741176576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339076#discussion_r1741200729
X-GitHub-Login: PerchunPak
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

> I think ln -sf would be best because then it would be guaranteed to filter ALL cases where the collision would have occured, as hacky as it feels.

I don't think so, yes it filters all cases, but it actually just silently fails (who knows which grammar it will choose?). I think norg overlay should use grammar from nixpkgs or somehow remove nixpkgs' norg grammar. Will explore solutions tomorrow
