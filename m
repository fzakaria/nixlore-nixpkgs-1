From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Thu, 13 Jun 2024 23:37:53 +0000
Message-ID: <319325.c2166958839@nixpkgs.nixlore.dev>
In-Reply-To: <319325@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#issuecomment-2166958839
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, from what I gather, this is for doing it automatically when plugins declare propagated build inputs so that things like jsregexp will be added automatically? If so thats cool and good for user experience.

That's correct.

> This issue aside, maybe this option should be exposed in the module options for programs.neovim? 

Rather the opposite. I would have to check the history but I am pretty sure `extraLuaPackages` was introduced as a workaround for the issue this PR fixes. I plan changes to the neovim wrapper for 24.11 and I will ask you and nixvim authors for feedback but let's leave that for another issue.

@GaetanLepage @mrcjkb Could you test please (cherry-pick on top of unstable) ? I reverted much of my local changes and looks like it's working here aka the neovim wrapper adds entries in LUA_PATH / LUA_CPATH with the wrapper.

I tested with (there is a test for it in `nix-build -A neovim.tests` as well. One  of the test is broken but it's already the case on master). I used:
```
let
  pluginsMap = pkgs.callPackage ../../hm/profiles/neovim/plugins.nix {};
  
  # a list of [ { plugin = DRV; config (optional) =  string } ] 
# for instance [ { plugin = vimPlugins.luasnip' } ]
  allPlugins = 
       pluginsMap.basePlugins
    ++ pluginsMap.luaPlugins
    ++ pluginsMap.colorschemePlugins
    ++ pluginsMap.filetypePlugins
  ;

  myNvimConfig = pkgs.neovimUtils.makeNeovimConfig {
    plugins = allPlugins;
  };
  myNvim = pkgs.wrapNeovimUnstable pkgs.neovim-unwrapped myNvimConfig;

in {
  environment.systemPackages = [
    (builtins.trace "${myNvim}" myNvim)
  ];
```
After rebuilding, `less PRINTED_NVIM_PATH/bin/nvim` shows jsregexp added to LUA_PATH.
Loading the executable worked too: `/nix/store/m7qjpvyax1wb4zj6ccn4a051f5d4z0w3-neovim-0.10.0/bin/nvim --clean +'lua require"jsregexp"'`.
