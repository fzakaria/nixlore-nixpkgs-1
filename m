From: "frankitox" <frankitox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts - complains about issue with steamwebhelper
Date: Tue, 24 Dec 2024 00:12:08 +0000
Message-ID: <362525.c2560457248@nixpkgs.nixlore.dev>
In-Reply-To: <362525@nixpkgs.nixlore.dev>
References: <362525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362525#issuecomment-2560457248
X-GitHub-Login: frankitox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using the unstable branch and got to this problem too. To fix I brought back the 24.05 version via `programs.steam.package`. Something like this:

```nix
{
  inputs = {
    nixpkgs = {
      url = "github:NixOS/nixpkgs/nixos-unstable";
    };

    nixpkgs-stable = {
      url = "github:NixOS/nixpkgs/nixos-24.05";
    };
  };

  outputs = { nixpkgs, nixpkgs-stable }:
    let
      system = "x86_64-linux";
      username = "self";
      pkgs = import nixpkgs {
        config = {
          allowUnfree = true;
        };
        system = system;
      };
      pkgs-stable = import nixpkgs-stable {
        config = {
          allowUnfree = true;
        };
        system = system;
      };
    in
    {
      nixosConfigurations = {
        g14 = nixpkgs.lib.nixosSystem {
          system = system;
          modules = [
            ({ config, ... }: {
              programs = {
                steam = {
                  enable = true;
                  remotePlay.openFirewall = true;
                  dedicatedServer.openFirewall = true;
                  package = pkgs-stable.steam;
                };
              };
            })
          ];
        };
      };
    };
}
```

I'm uploading the output of `strace -o steam.log steam` in case anyone finds it useful
[steam.log](https://github.com/user-attachments/files/18234298/steam.log)
