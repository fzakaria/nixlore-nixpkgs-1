From: "uttarayan21" <uttarayan21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.rest-nvim: 0.2-1 -> 2.0.1-1
Date: Fri, 03 May 2024 18:59:03 +0000
Message-ID: <297505.c2093599005@nixpkgs.nixlore.dev>
In-Reply-To: <297505@nixpkgs.nixlore.dev>
References: <297505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297505#issuecomment-2093599005
X-GitHub-Login: uttarayan21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plugin still doesn't work on the master / unstable with the following nvim 
```nix
{
  description = "A very basic flake";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    systems.url = "github:nix-systems/x86_64-linux";
    flake-utils.url = "github:numtide/flake-utils";
    flake-utils.inputs.systems.follows = "systems";
  };

  outputs = {
    flake-utils,
    nixpkgs,
    nixvim,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {
        inherit system;
        overlays = [nixvim.overlays.default];
      };
    in {
      packages = rec {
        nvim = pkgs.nixvim.makeNixvim {
          plugins.rest.enable = true;
          # extraPlugins = with pkgs.vimPlugins; [
          #   rest-nvim
          # ];
        };
        default = nvim;
      };
    });
}
```

which gives the following output on `:checkhealth rest-nvim`
```

==============================================================================
rest-nvim: require("rest-nvim.health").check()

- ERROR Failed to run healthcheck for "rest-nvim" plugin. Exception:
  function health#check, line 25
  Vim(eval):E5108: Error executing lua ...yNeovimPackages/start/rest.nvim/lua/rest-nvim/health.lua:37: bad argument #1 to 'pairs' (table expected, got nil)
  stack traceback:
  [C]: in function 'pairs'
  ...yNeovimPackages/start/rest.nvim/lua/rest-nvim/health.lua:37: in function 'install_health'
  ...yNeovimPackages/start/rest.nvim/lua/rest-nvim/health.lua:125: in function 'check'
  [string "luaeval()"]:1: in main chunk

```
