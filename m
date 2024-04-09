From: "d73027e7" <d73027e7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: klee - stucking building at 99%
Date: Tue, 09 Apr 2024 13:54:45 +0000
Message-ID: <285896.c2045236931@nixpkgs.nixlore.dev>
In-Reply-To: <285896@nixpkgs.nixlore.dev>
References: <285896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285896#issuecomment-2045236931
X-GitHub-Login: d73027e7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the advice in https://github.com/klee/klee/issues/1690#issuecomment-1974806812 and looking at their Flake https://github.com/danielschemmel/nix-klee/blob/main/flake.nix I used the following flake for a local development environment

```nix
{
  description = "Klee";

  inputs = { nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable"; };

  outputs = { self, nixpkgs }:
    let
      inherit (nixpkgs.lib) genAttrs;
      supportedSystems = [ "x86_64-linux" ];
      forAllSystems = f: genAttrs supportedSystems (system: f system);
    in {
      devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs {
            inherit system;
            overlays = [

              # Change hardening settings relative to nixpkgs
              (final: prev: {
                klee = prev.klee.overrideAttrs rec {
                  hardeningDisable = [ "fortify" ];
                };
              })

            ];
          };
        in { default = pkgs.mkShell { buildInputs = [ pkgs.klee ]; }; });
    };
}
```
