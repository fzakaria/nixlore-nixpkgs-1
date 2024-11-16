From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimUtils: plugins shouldn't be overrided by dependencies
Date: Sat, 16 Nov 2024 18:07:15 +0000
Message-ID: <355680.c2480693304@nixpkgs.nixlore.dev>
In-Reply-To: <355680@nixpkgs.nixlore.dev>
References: <355680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355680#issuecomment-2480693304
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does it work if you put vimPlugins.nvim-treesitter.withAllGrammars.dependencies in lazyPkgs.all.start alongside the regular nvim-treesitter?

lazy.nvim lazy loads the plugin from specified path. So it only loads the nvim-treesitter plugin but not those grammars.

> If not, could you try using vimPlugins.extend to override the nvim-treesitter in vimPlugins?

I thought this should work. I'm not sure how `extend` works though. IIUC I can use overlay direcly. This is a good workaround, thanks!

> You don't have to use lazy.nvim as it doesn't play well with nix. There are better tools for lazy loading (if you want to use Nix as dependency manager for your plugins), e.g. [lz.n](https://github.com/nvim-neorocks/lz.n) or [lze](https://github.com/BirdeeHub/lze). If you really really really want to use lazy.nvim, you can use [nixCats](https://github.com/BirdeeHub/nixCats-nvim/) which works perfectly with lazy

I use lazy.nvim because I use LazyVim... Thanks for your suggestion!
