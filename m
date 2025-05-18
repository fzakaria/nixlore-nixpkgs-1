From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pluginupdate.py: GITHUB_API_TOKEN -> GITHUB_TOKEN; nvim-treesitter/update.py: source from nurr; vimPlugins.nvim-treesitter: update grammars
Date: Sun, 18 May 2025 12:34:23 +0000
Message-ID: <405955.rc2094511368@nixpkgs.nixlore.dev>
In-Reply-To: <405955.patch.34970867e2e6@nixpkgs.nixlore.dev>
References: <405955@nixpkgs.nixlore.dev> <405955.patch.34970867e2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405955#discussion_r2094511368
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
> @@ -78,31 +109,39 @@ def update_grammars(nvim_treesitter_dir: str):
> [...]
> +            return ""
>  
> -        generated_file += "}\n"
> +    # Process parsers in parallel for better performance
> +    for generated in ThreadPoolExecutor(max_workers=5).map(
> +        _generate_grammar, parsers_info
> +    ):
> +        generated_file += generated

This will probably forget to close `ThreadPoolExecutor` -- memory leakage and probably debug hell

```suggestion
    with ThreadPoolExecutor(max_workers=5) as executor:
        for generated in executor.map(_generate_grammar, parsers_info):
            generated_file += generated
```
