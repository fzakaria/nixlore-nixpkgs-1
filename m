From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimUtils: plugins shouldn't be overrided by dependencies
Date: Wed, 13 Nov 2024 19:15:01 +0000
Message-ID: <355680.c2474510313@nixpkgs.nixlore.dev>
In-Reply-To: <355680@nixpkgs.nixlore.dev>
References: <355680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355680#issuecomment-2474510313
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use flake but you can use this package

```nix
{
  symlinkJoin,
  vimPlugins,
  vimUtils,
}:

let
  nvim-treesitter-with-grammars = symlinkJoin {
    name = "nvim-treesitter";
    paths = [
      vimPlugins.nvim-treesitter
    ] ++ vimPlugins.nvim-treesitter.withAllGrammars.dependencies;
  };

  lazyPkgs.all.start = with vimPlugins; [
    nvim-treesitter-with-grammars
    orgmode
  ];
in
vimUtils.packDir lazyPkgs
```
