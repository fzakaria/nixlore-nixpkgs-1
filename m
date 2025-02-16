From: "bath6" <bath6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emulationstation-de
Date: Sun, 16 Feb 2025 01:28:42 +0000
Message-ID: <380330.c2661179911@nixpkgs.nixlore.dev>
In-Reply-To: <380330@nixpkgs.nixlore.dev>
References: <380330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380330#issuecomment-2661179911
X-GitHub-Login: bath6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TimoVerbrugghe it goes into the actual system configuration, not the flake 

flake.nix

`   #Steam deck jovian nixos
    nixosConfigurations.sd = nixpkgs.lib.nixosSystem {
      specialArgs = {
        pkgs-stable = import nixpkgs-stable {
          inherit system;
          config.allowUnfree = true;
        };
      };
      modules =
        defModules
        ++ [
          ./nix/sd/sd.nix
          jovian.nixosModules.jovian
        ];
    };`

sd.nix

` {pkgs, pkgs-stable, ...}: {
   nixpkgs.overlays = [
    (self: super: {
      libgit2 = pkgs-stable.libgit2;
    })
  ];
}
`


this is not a good solution though, because it replaces libgit2 universally, which causes rebuilds for packages using libgit2, like nix (the package manager)
