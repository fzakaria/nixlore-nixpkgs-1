From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovimUtils: make installing queries in treesitter grammars optional
Date: Sun, 29 Sep 2024 18:08:24 +0000
Message-ID: <344849.c2381447839@nixpkgs.nixlore.dev>
In-Reply-To: <344849@nixpkgs.nixlore.dev>
References: <344849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> perhaps you could give a succinct explanation?

Treesitter grammars consist of two components: parser and queries. Parse is `.so` file and queries is multiple `.scm` files. I didn't dig too deep to know the function of those, and it doesn't matter. 

`koka` grammar required queries to be installed as well, but previous implementation completely ignored them and only installed a parser. https://github.com/NixOS/nixpkgs/pull/321550 fixes this by installing queries for every grammar.

But that PR introduced serious regression (https://github.com/NixOS/nixpkgs/issues/332580). Queries in standard grammars are not compatible with `nvim-tressitter` (`nvim-treesitter` and `tree-sitter` are different implementations). To fix this, `nvim-treesitter` is [bundled with all queries](https://github.com/nvim-treesitter/nvim-treesitter/tree/master/queries) for every supported out-of-the-box language (those are listed [here](https://github.com/nvim-treesitter/nvim-treesitter/blob/master/lockfile.json); in nixpkgs, those are available in `vimPlugins.nvim-treesitter-parsers.*`).

For niche languages, custom tree-sitter grammars are available. They are not listed in nvim-treesitter's list of grammars and thus in Nixpkgs they are available in `tree-sitter-grammars.tree-sitter-*`. This is why user has to call `grammarToPlugin` on those (the function makes a vim plugin from provided grammar).

> My understanding is nu, koka, and the built-in grammars are special, why is installQueries not set to true for these grammars by default?

I would set installQueries to true for every custom grammar, but I am afraid it is a breaking change that fixes niche use-case. As we saw, it breaks many grammars, and the fact that queries are not installed didn't disturb anyone for years.

I reference `nu` here, only because it's queries were copied to `queries/nu/nu/` instead `queries/nu/` (https://github.com/NixOS/nixpkgs/pull/321550#issuecomment-2283363308). It was a one character bug

> Could you add a test in pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix? This would clarify what bug this PR addresses with a minimum working example and make sure it doesn't arise again in the future.

I am afraid I don't really know how to add a test here. Though I will think about this next time I will have some time for the PR
