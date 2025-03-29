From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.wrapNeovim: nixpkgs plugin .dependencies can be filtered improperly
Date: Sat, 29 Mar 2025 01:16:33 +0000
Message-ID: <394157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394157
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following flake and its up-to-date lockfile throws a hard error when running `:checkhealth`

When a plugin in nixpkgs declares nvim-lspconfig and possibly others in `.dependencies`, it includes it with a different hash than is given to the nvim-lspconfig in this list, its not just otter. That is then NOT filtered out by lib.subtractLists [here in nixpkgs](https://github.com/NixOS/nixpkgs/blob/9faa007f4150762472a76fe57e17cb7c6f6404b1/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix#L201), causing 2 nvim-lspconfigs to be installed, one in opt and one in start, and the failed healthcheck

This issue would apply to `pkgs.wrapNeovimUnstable` as well, as they both use the same function.

My proposed fix when I get around to putting it in a PR would be something sorta like what nixCats added [here](https://github.com/BirdeeHub/nixCats-nvim/blob/7cf13e3215570450a432cf32a5ae7dd82a4f63e1/builder/normalizePlugins.nix#L67-L84) to address this issue that filters them by name instead, and makes sure plugins that users provide that have the same name always win, unsure what others would have to say about that

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
  };
  outputs = { nixpkgs, ...}@inputs: {
    packages = nixpkgs.lib.genAttrs nixpkgs.lib.platforms.all (system: let
      pkgs = import nixpkgs { inherit system; };
    in {
      default = pkgs.wrapNeovim pkgs.neovim-unwrapped {
        configure = {
          customRC = ''packadd nvim-lspconfig'';
          packages.all.opt = with pkgs.vimPlugins; [
            nvim-lspconfig
            otter-nvim
          ];
        };
      };
    });
  };
}
```
lockfile:

```
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1743076231,
        "narHash": "sha256-yQugdVfi316qUfqzN8JMaA2vixl+45GxNm4oUfXlbgw=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "6c5963357f3c1c840201eda129a99d455074db04",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394157
