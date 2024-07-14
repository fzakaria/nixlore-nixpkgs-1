From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.windows-nvim: dependency not found
Date: Sun, 14 Jul 2024 17:11:20 +0000
Message-ID: <312050.c2227417137@nixpkgs.nixlore.dev>
In-Reply-To: <312050@nixpkgs.nixlore.dev>
References: <312050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312050#issuecomment-2227417137
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way it is implemented in nixpkgs is that when the neovim wrapper creates the packpath directory with the plugins, it looks at the propagedBuildInputs and puts the lua dependencies into the LUA_PATH wrapped with neovim.


```
  windows-nvim = super.windows-nvim.overrideAttrs {
    dependencies = with self; [ luaPackages.middleclass animation-nvim ];
  };
```
wont work because it will copy middleclass files in the packpath directory with the prepended lua files. Either you convert `luaPackages.middleclass` to a neovim plugin (it takes the lua package and removes the lua folder prefixes) or you make windows.nvim a luarocks package. Uploading a windows.nvim rockspec to luarocks.org has the added benefit that nixpkgs can automatically deduce its dependencies, same with rocks.nvim and more recently lazy.nvim. 
It's quite easy to add a package to luarocks.org via NURR see https://github.com/nvim-neorocks/rocks.nvim/wiki/Plugin-support
