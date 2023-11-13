From: "fundon" <fundon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gettext on aarch64-darwin
Date: Mon, 13 Nov 2023 10:36:50 +0000
Message-ID: <267188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267188
X-GitHub-Login: fundon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix build .#darwinConfigurations.c3po.system --show-trace

### Build log
```
bash-3.2$ nix build .#darwinConfigurations.c3po.system --show-trace
error: builder for '/nix/store/dswglvh0pl56wlrxf5nhrkm0hgpznshi-gettext-0.21.1.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/814ql2bfkwdfb73rmd9fi3d9vfdjhcap-bootstrap-tools/bin/bash: line 1: 96943 Killed: 9               xz -c -5 < '.'/archive.dir.tar > archive.dir.tar.xz-t
       > make[4]: *** [Makefile:3108: archive.dir.tar.xz] Error 137
       > make[4]: Leaving directory '/private/tmp/nix-build-gettext-0.21.1.drv-11/gettext-0.21.1/gettext-tools/misc'
       > make[3]: *** [Makefile:3029: all-recursive] Error 1
       > make[3]: Leaving directory '/private/tmp/nix-build-gettext-0.21.1.drv-11/gettext-0.21.1/gettext-tools'
       > make[2]: *** [Makefile:2897: all] Error 2
       > make[2]: Leaving directory '/private/tmp/nix-build-gettext-0.21.1.drv-11/gettext-0.21.1/gettext-tools'
       > make[1]: *** [Makefile:406: all-recursive] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-gettext-0.21.1.drv-11/gettext-0.21.1'
       > make: *** [Makefile:362: all] Error 2
       For full logs, run 'nix log /nix/store/dswglvh0pl56wlrxf5nhrkm0hgpznshi-gettext-0.21.1.drv'.
```
### Additional context

Why does installing bun select the case to install gettext?

In `~/.config/nix/flake.nix`
```nix
{
  description = "fundon's NixOS configuration";

  nixConfig = {
    substituters = [
      "https://mirrors.ustc.edu.cn/nix-channels/store"
    ];
  };

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixOS/nixpkgs/nixos-unstable-small";

    flake-utils.url = "github:numtide/flake-utils";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, flake-utils, home-manager, darwin, ... }:
    let
    in
    {

      darwinConfigurations = {
        c3po = darwin.lib.darwinSystem {
          system = "x86_64-darwin";
          modules = [
            ({ config, pkgs, lib, ... }: {
              nix.settings = {
                substituters = [
                  "https://mirrors.ustc.edu.cn/nix-channels/store"
                ];

                # https://github.com/NixOS/nix/issues/7273
                auto-optimise-store = false;

                experimental-features = [
                  "nix-command"
                  "flakes"
                ];

                extra-platforms = lib.mkIf (pkgs.system == "aarch64-darwin") [ "aarch64-darwin" "x86_64-darwin" ];

                # Recommended when using `direnv` etc.
                keep-derivations = true;
                keep-outputs = true;
              };
              nix.configureBuildUsers = true;
              services.nix-daemon.enable = true;

              users.users.fundon = {
                home = "/Users/fundon";
              };
              nixpkgs.config = {
                allowUnfree = true;
                allowUnfreePredicate = (_: true);
              };

              programs.gnupg.agent = {
                enable = true;
                enableSSHSupport = true;
              };

              environment.systemPackages = [
                pkgs.fish
              ];

              environment.shellInit = ''
                export NIX_PROFILES=${config.home.profileDirectory};
              '';

              environment.shells = [ pkgs.bashInteractive pkgs.fish pkgs.zsh ];
              environment.loginShell = pkgs.fish;
            })
            home-manager.darwinModules.home-manager
            ({ pkgs, ... }: {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;

              #home-manager.users.fundon = import ./home.nix;
              home-manager.users.fundon = { config, pkgs, ... }: {
                home.packages = [
                  pkgs.xz
                  pkgs.bun
                ];
                home.stateVersion = "23.05";

                programs.zsh.enable = true;
                programs.fish = {
                  enable = true;
                  shellInit = ''
                    set fish_greeting

                    # Nix
                    if test -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish
                      source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish
                    end
                    set -gxa PATH /etc/profiles/per-user/fundon/bin
                    # End Nix
                  '';
                  interactiveShellInit = ''
                    atuin init fish | source
                    zoxide init fish | source
                    starship init fish | source
                  '';
                };

                programs.home-manager.enable = true;
              };

              # https://github.com/nix-community/home-manager/issues/4026
              users.users.fundon = {
                home = "/Users/fundon";
                shell = pkgs.fish;
              };

              #  # Optionally, use home-manager.extraSpecialArgs to pass
              #  # arguments to home.nix
            })
          ];
        };
      };

    };
}

```
### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
fundon in 🌐 c3po in ~/.config/nix took 11m13s
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/Users/fundon/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267188
