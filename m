From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NeoVim: LazyVim plugin in :checkhealth, but not loaded
Date: Mon, 03 Jun 2024 06:23:31 +0000
Message-ID: <316733.c2144369959@nixpkgs.nixlore.dev>
In-Reply-To: <316733@nixpkgs.nixlore.dev>
References: <316733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316733#issuecomment-2144369959
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LazyVim is just a plugin packaged as is. You can't install the whole LazyVim configuration in this way. Here is my config

```nix
let
  lazyPkgs.all.start = with pkgs.vimPlugins; [
    LazyVim
    # and other plugins
  ];
  lazyPluginPath = "${pkgs.vimUtils.packDir lazyPkgs}/pack/all/start";
  treesitterParserPath = pkgs.symlinkJoin {
    name = "allGrammars";
    paths = pkgs.vimPlugins.nvim-treesitter.withAllGrammars.dependencies;
  };
in
{
  enable = true;
  configure = {
    customRC = ''
      set runtimepath=/etc/xdg/nvim/,$VIMRUNTIME,${pkgs.neovim-unwrapped}/lib/nvim
      set runtimepath^=${pkgs.vimPlugins.lazy-nvim}
      set runtimepath^=${treesitterParserPath}
      let g:lazyPluginPath = "${lazyPluginPath}"
      lua require("config.lazy" )
    '';
  };
}
```
