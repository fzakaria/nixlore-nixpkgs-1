From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] add nixos/ly module and package update
Date: Wed, 20 Mar 2024 11:12:57 +0000
Message-ID: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Tow notes:
1. I updated ly to the unstable one due to the fixes of config reading.
2. I made a wrapper for all ly necessary files which is linked into `/run/current-system/sw/` due to the line length restriction of configator used by ly.

### Test method
#### NixOS Test
`nix-build -A nixosTests.ly <your nixpkgs repo on this pr>`

This is successed.

#### NixOS VM
An example flake is here:
```nix
{
  inputs = {
    nixpkgs.url = "github:Vonfry/nixpkgs/init-ly-module";
  };
  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { localSystem = system; };
      flakeSpecialConfig = { pkgs, ... }: {
        nix = {
          package = pkgs.nixFlakes;
          registry = {
            sys.flake = nixpkgs;
            nixpkgs.flake = nixpkgs;
            nixos.flake = nixpkgs;
          };
          channel.enable = false;
          nixPath = [ "nixos-config=${./.}" "nixpkgs=${nixpkgs}" ];
          extraOptions = ''
            flake-registry = /etc/nix/registry.json
            experimental-features = nix-command flakes
          '';
        };
      };

      nixosConfig = { ... }: {
        nixpkgs.hostPlatform = "x86_64-linux";

        users.users.alice = {
          isNormalUser = true;
          description = "Alice Foobar";
          password = "foobar";
          uid = 1000;
          extraGroups = [ "wheel" ];
        };

        i18n.defaultLocale = "en_US.UTF-8";
        time.timeZone = "Asia/Shanghai";
        console.keyMap = "dvorak-programmer";

        virtualisation.vmVariant.virtualisation.cores = 8;
        virtualisation.vmVariant.virtualisation.memorySize = 8192;
        services.xserver.enable = true;
        services.xserver.displayManager.ly.enable = true;
        services.xserver.displayManager.ly.settings = {
          load = false;
          save = false;
        };
        services.xserver.displayManager.defaultSession = "none+icewm";
        services.xserver.windowManager.icewm.enable = true;

        environment.systemPackages = with pkgs; [ vim ];
      };
      nixosOutputs = {
        nixosConfigurations.nixos-desktop = nixpkgs.lib.nixosSystem {
          modules = [
            flakeSpecialConfig
            nixosConfig
          ];
        };
      };
    in nixosOutputs // {
      devShells."${system}".default = pkgs.mkShell {
        packages = [ ];
        SHARED_DIR = "/tmp/shared";
        NIX_DISK_IMAGE = "/tmp/nixos.qcow2";
      };
    };
}
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/297434
base-commit: 84eede11329d8f96dc6c9c10cb2943a3a90fe87d
