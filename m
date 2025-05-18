From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pluginupdate.py: GITHUB_API_TOKEN -> GITHUB_TOKEN; nvim-treesitter/update.py: source from nurr; vimPlugins.nvim-treesitter: update grammars
Date: Sun, 18 May 2025 14:12:38 +0000
Message-ID: <405955.rc2094537992@nixpkgs.nixlore.dev>
In-Reply-To: <405955.rc2094518304@nixpkgs.nixlore.dev>
References: <405955@nixpkgs.nixlore.dev> <405955.rc2094518304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405955#discussion_r2094537992
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
> @@ -1,66 +1,97 @@
> [...]
> +
> +def generate_grammar(lang, parser_info):
> +    """Generate grammar for a language based on the parser info"""
> +    try:
> +        # Some parsers might have a different structure
> +        if "install_info" not in parser_info:
> +            log.warning(f"Parser {lang} does not have install_info, skipping")
> +            return ""

We don't provide those in this set, currently. If you're interested in pursuing, feel free.
