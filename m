From: "mgnsk" <mgnsk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridgectl: could not find yabridge-host.exe
Date: Thu, 22 May 2025 20:45:01 +0000
Message-ID: <399465.c2902523608@nixpkgs.nixlore.dev>
In-Reply-To: <399465@nixpkgs.nixlore.dev>
References: <399465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399465#issuecomment-2902523608
X-GitHub-Login: mgnsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mapperfr Your last comment is this issue: https://github.com/robbert-vdh/yabridge/issues/345, it is fixed in master and waiting for a new release.

Meanwhile, I found a solution by setting `NIX_PROFILES` and `PATH` env vars in my shell to fix the Rust panic and not finding `yabridge-host.exe` respectively.

Here's a minimal snippet from a flake I use as `nix develop ".#audio"`:

```nix
{
  description = "shell with yabridge";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { self, ... }@inputs:
    let
      system = "x86_64-linux";
      pkgs = import inputs.nixpkgs {
        inherit system;
      };
    in
    {
      audio = pkgs.mkShell {
        packages = [
          pkgs.yabridge
          pkgs.yabridgectl
          pkgs.wineWowPackages.yabridge
        ];
        shellHook = ''
          export NIX_PROFILES="${pkgs.yabridge} $NIX_PROFILES"
          export PATH="${pkgs.yabridge}/bin:$PATH"
          exec bash
        '';
      };
    };
}
```
