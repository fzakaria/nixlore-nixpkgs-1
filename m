From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] neovim ruby_provider: 0.9.0 -> 0.10.0
Date: Sun, 04 Aug 2024 14:36:39 +0000
Message-ID: <332256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332256
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated neovim ruby_provider via `cd pkgs/applications/editors/neovim/ruby_provider && nix run ~/temp/rubyupdater` where ~/temp/rubyupdater contains the following flake.nix file

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
  };
  outputs = {nixpkgs, ... }@inputs: {
    packages = nixpkgs.lib.genAttrs nixpkgs.lib.platforms.all (system: let
      pkgs = import nixpkgs { inherit system; };
      rubyEnv = pkgs.ruby.withPackages (p: [ p.msgpack p.multi_json ]);
    in {
      default = pkgs.writeShellScriptBin "nvim_ruby_updater" ''
          echo "Running 'bundle update'..."
          ${rubyEnv}/bin/bundle update
          echo "Running 'bundix'..."
          ${pkgs.bundix}/bin/bundix
        '';
    });
  };
}
```

[This flake](https://github.com/BirdeeHub/neovim_ruby_updater) is based on this expression [from github:Gerg-L/mnw](https://github.com/Gerg-L/mnw/blob/4ea225024677e7c3a96080af8624fd3aa5dfa1b6/ruby_provider/update.nix) which I was informed about by [NicoElbers](https://github.com/NicoElbers)

NOTE:

It seems wrapped neovims using the neovim-unwrapped from nixpkgs cannot see the ruby env at all, before or after the update. 

However when you do exactly the same thing with neovim from neovim-nightly-overlay it works great.

In both cases, $GEM_HOME and vim.g.ruby_host_prog are set correctly, but it only works when using nightly neovim

It does not seem to matter which wrapper you use, it happens with the following 3 methods I tried. home-manager module, nixos module, and nixCats. all 3 have the issue. Again, on nightly it has no problems.

Possibly something is wrong with the packaging of neovim-unwrapped in the current nixpkgs? I have no idea what, and do not know about the ruby ecosystem, so I can only guess what this is even for, Im assuming its like the python one.

Regardless, this was out of date for either version of neovim

Edit: I can also add that nixCats users can actually just copy this directory to their config and pass it into a setting in the settings set if they want to update it themselves, update tool above to do so

---
GitHub: https://github.com/NixOS/nixpkgs/pull/332256
base-commit: e16b22c5daf92824b83b5bd2697bfee42bdb53b2
