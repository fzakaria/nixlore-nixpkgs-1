From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: bundle treesitter parser for wrapper
Date: Wed, 06 Mar 2024 17:45:56 +0000
Message-ID: <291678.c1981458057@nixpkgs.nixlore.dev>
In-Reply-To: <291678@nixpkgs.nixlore.dev>
References: <291678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291678#issuecomment-1981458057
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's because nvim-treesitter brings more recent queries than the grammars installed by neovim-unwrapped so if you use nvim-treesitter, you must also install the grammars specified by nvim-treesitter that match the queries else you use the stable grammars with unstable queries, which results in the errors you see.
Treesitter support is experimental, we should not deteriorate the stable package for the sake of advanced users.

Are you sure you need nvim-treesitter anyway ? the goal for it is to become a lspconfig-like, aka just a list of grammars without any code. You should be able to have a working setup with neovim unstable. If you insist on keeping nvim-treesitter, install up-to-date grammars (either via `:TSInstall` or           via nix with `pkgs.vimPlugins.nvim-treesitter.grammarPlugins.FILETYPE`)/
