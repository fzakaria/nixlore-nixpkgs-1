From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Type checking is broken when using `oneOf`
Date: Sat, 24 Aug 2024 22:54:04 +0000
Message-ID: <337108.c2308564819@nixpkgs.nixlore.dev>
In-Reply-To: <337108@nixpkgs.nixlore.dev>
References: <337108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337108#issuecomment-2308564819
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: The correct repro has been edited into the issue description, this comment is left here for historic reasons.

Here is the correct repro:
```
{
  description = "nix-type-repro";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?ref=nixos-24.05";
  };
  outputs =
    { self
    , nixpkgs
    }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
      };
    in
    {
      packages.${system}.default = pkgs.nixosTest {
        name = "repro-test";
        nodes.machine = {
          imports = [
            ({ lib, config, ... }: {
              config.system.checks = [ pkgs.runCommand "repro" { } "echo ${builtins.toString config.example}" ];
              options.example = lib.mkOption {
                description = "repro issue";
                type = lib.types.oneOf
                  [
                    (lib.types.submodule {
                      options = {
                        foo = lib.mkOption { };
                      };
                    })
                    (lib.types.submodule {
                      options = {
                        bar = lib.mkOption { };
                      };
                    })
                  ];
              };
            })
          ];
          example = {
            bar = "hi";
          };
        };
        testScript = ''
          machine.start()
          machine.wait_for_unit("multi-user.target")
        '';
      };
    };
}
```
Note that if we comment out the first element of the list passed to `oneOf`, we get a correct evaluation instead.
