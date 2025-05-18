From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pluginupdate.py: GITHUB_API_TOKEN -> GITHUB_TOKEN; nvim-treesitter/update.py: source from nurr; vimPlugins.nvim-treesitter: update grammars
Date: Sun, 18 May 2025 12:44:08 +0000
Message-ID: <405955.rc2094513776@nixpkgs.nixlore.dev>
In-Reply-To: <405955.patch.34970867e2e6@nixpkgs.nixlore.dev>
References: <405955@nixpkgs.nixlore.dev> <405955.patch.34970867e2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405955#discussion_r2094513776
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
> @@ -78,31 +109,39 @@ def update_grammars(nvim_treesitter_dir: str):
> [...]
> -            lang, lock = item
> -            cfg = configs.get(lang)
> -            if not cfg:
> +    def _generate_grammar(parser_info):
> +        try:
> +            # Make sure the parser info has a lang field
> +            if "lang" not in parser_info:
> +                log.warning(f"Parser info missing lang field: {parser_info}")

There is not a single one instance of parser that doesn't have `lang` in it. It will just (some day) remove a parser (in case of NURR changing the format of the file, `lang` may be missing in some parser, which instead of raising an error for us (this is an unexpected change), will just delete the parser (replace it with an empty line instead of actual code)) and cause a debug hell
```suggestion
```
