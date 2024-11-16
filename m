From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimUtils: plugins shouldn't be overrided by dependencies
Date: Sat, 16 Nov 2024 17:50:47 +0000
Message-ID: <355680.c2480685445@nixpkgs.nixlore.dev>
In-Reply-To: <355680@nixpkgs.nixlore.dev>
References: <355680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355680#issuecomment-2480685445
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Try using vimPlugins.nvim-treesitter.withAllGrammars directly instead, that should put all the dependencies in a passthru and wouldn't collide with the original nvim-treesitter
> 
> I do the symlinkJoin trick to make it work properly with lazy.nvim.

You don't have to use lazy.nvim as it doesn't play well with nix. There are better tools for lazy loading (if you want to use Nix as dependency manager for your plugins), e.g. [lz.n](https://github.com/nvim-neorocks/lz.n) or [lze](https://github.com/BirdeeHub/lze). If you really really *really* want to use lazy.nvim, you can use [nixCats](https://github.com/BirdeeHub/nixCats-nvim/) which works perfectly with lazy

Symlinking all grammars only improves startup performance a bit, but it creates a lot of other problems
