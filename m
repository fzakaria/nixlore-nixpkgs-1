From: "caspervk" <caspervk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim-unwrapped: attribute 'maintainers' missing
Date: Wed, 07 May 2025 00:34:22 +0000
Message-ID: <402998.c2856679475@nixpkgs.nixlore.dev>
In-Reply-To: <402998@nixpkgs.nixlore.dev>
References: <402998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402998#issuecomment-2856679475
X-GitHub-Login: caspervk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on @hallettj's comment, I have the following overlay to use the unstable neovim home-manager module and package (I want everything neovim unstable):

```nix
{
  home-manager,
  home-manager-unstable,
  nixpkgs-unstable,
  ...
}: {
  home-manager.users.caspervk = {
    disabledModules = ["${home-manager}/modules/programs/neovim.nix"];
    imports = ["${home-manager-unstable}/modules/programs/neovim.nix"];
  };
  nixpkgs.overlays = [
    (final: prev: {
      neovim-unwrapped = nixpkgs-unstable.legacyPackages.${prev.system}.neovim-unwrapped;
      neovimUtils = nixpkgs-unstable.legacyPackages.${prev.system}.neovimUtils;
      vimPlugins = nixpkgs-unstable.legacyPackages.${prev.system}.vimPlugins;
      wrapNeovimUnstable = nixpkgs-unstable.legacyPackages.${prev.system}.wrapNeovimUnstable;
    })
  ];
}
```
It seems kinda brittle that I need to inspect the module to find out which packages it is using. Is there a way to (re)import the unstable module with nixpkgs-unstable as `pkgs` for all usages automatically?
