From: "juanibiapina" <juanibiapina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovimUtils: make installing queries in treesitter grammars optional
Date: Tue, 01 Oct 2024 07:58:51 +0000
Message-ID: <344849.c2385058241@nixpkgs.nixlore.dev>
In-Reply-To: <344849@nixpkgs.nixlore.dev>
References: <344849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2385058241
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for trying to fix this! :heart: 

I'm currently doing this: https://github.com/juanibiapina/dotfiles/blob/master/nix/packages/nvim.nix

```nix
# Link together all treesitter grammars into single derivation
treesitterPath = symlinkJoin {
  name = "nvim-nix-treesitter-parsers";
  paths = vimPlugins.nvim-treesitter.withAllGrammars.dependencies;
};
```

and then in vimrc:
```nix
      " Add nvim-treesitter grammars to runtimepath
      set rtp^=${treesitterPath}
```

I was wondering if this PR would fix it for me or not, or if there's a better way to do it.
