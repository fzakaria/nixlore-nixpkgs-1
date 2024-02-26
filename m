From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: bundle treesitter parser for wrapper
Date: Mon, 26 Feb 2024 23:12:01 +0000
Message-ID: <291678.c1965495371@nixpkgs.nixlore.dev>
In-Reply-To: <291678@nixpkgs.nixlore.dev>
References: <291678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291678#issuecomment-1965495371
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neovim must embed a few core parsers, vimdoc etc. When you run an unwrapped neovim, it must by design be able to find the parsers selected for that version of neovim so 4/ is wrong (making 3/ irrelevant). 

> The parsers are outdated and fail with latest nvim-treesitter plugin.

you dont need nvim-treesitter to use tree-sitter with neovims so this eludes me.

> The parsers are already defined in vimPlugins.

these are not the same versions I think: in vimPlugins you find the versions referenced by nvim-treesitter while neovim-unwrapped uses the version from the neovim release.

I think your problem comes from a wrong setup of your treesitter grammars: you must be careful about how you setup your runtimepath such that nvim-treesitter grammars override both the queries and the libraries. I dont like how it's done, I dont think anyone does but this is a neovim experimental feature and people are working towards the versioning of grammar/queries (I hope xD)
