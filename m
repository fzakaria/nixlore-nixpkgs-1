From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Type checking is broken when using `oneOf`
Date: Sat, 24 Aug 2024 22:45:41 +0000
Message-ID: <337108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337108
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The module system's type-checking is broken when using `oneOf`.

### Steps To Reproduce

Save this as `flake.nix`:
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
This was the original incorrect repro, the correct one is edited-in above ^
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
                    lib.types.int
                    (lib.types.submodule {   
                      bar = lib.mkOption { };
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
Then run `nix build`.

This shows:
```
$ nix build
error:
       … while evaluating the attribute 'drvPath'

         at /nix/store/5z81la6av4j0ckp0w1949lxiwjyyykks-source/lib/customisation.nix:365:7:

          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The option `nodes.machine.example.bar' does not exist. Definition values:
       - In `makeTest parameters': "hi"

       However there are no options defined in `nodes.machine.example'. Are you sure you've
       declared your options properly? This can happen if you e.g. declared your options in `types.submodule'
       under `config' rather than `options'.

```
### Expected behavior

Succesful evaluation

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.05 (Uakari), 24.05.20240810.a781ff3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/61502m9h1jl40j7sxbcyjdm6qi1k7x97-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337108
