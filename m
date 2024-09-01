From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.nvim-treesitter.tests.check-queries
Date: Sun, 01 Sep 2024 13:34:13 +0000
Message-ID: <333372.c2323342991@nixpkgs.nixlore.dev>
In-Reply-To: <333372@nixpkgs.nixlore.dev>
References: <333372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333372#issuecomment-2323342991
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now its bundling ALL the grammars into a single vimplugin-treesitter-grammars DRV, and another one of my plugins is somehow adding in duplicates causing a collision and I cannot figure out why, or what changed....

If I build a neovim with JUST nvim-treesitter.withAllGrammars it builds, and groups them all into a vimplugin-treesitter-grammars drv which it did not before, it used to just put them all in the packpath as their own plugin.

If I try to build my config, something is adding more stuff in there to it and its conflicting, all I get is a single line saying it cant use ln because the parser exists already... doing a trace shows several duplicates. And none of the duplicates are from the builtin ones....

its not the norg overlay I tried disabling that...

Pretty confused rn

Any chance this is a related issue or should I be opening a new one?
