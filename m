From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: bundle treesitter parser for wrapper
Date: Tue, 27 Feb 2024 21:13:10 +0000
Message-ID: <291678.c1967598819@nixpkgs.nixlore.dev>
In-Reply-To: <291678@nixpkgs.nixlore.dev>
References: <291678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291678#issuecomment-1967598819
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nvim-treesitter issue can reproduced with following NixOS configuration:

```nix
programs.neovim = {
  enable = true;
  configure.customRC = "lua require'nvim-treesitter.configs'.setup { highlight = { enable = true } }";
  configure.packages.pkg.start = [ pkgs.vimPlugins.nvim-treesitter ];
};
```

Deploy the NixOS and edit a c file in neovim.
