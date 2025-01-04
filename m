From: "sveith" <sveith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: octoprint NixOS module generates a collision when using package overrides and plugins together
Date: Sat, 04 Jan 2025 19:20:07 +0000
Message-ID: <370946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370946
X-GitHub-Login: sveith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding the `octoprint` package in Nixpkgs does not work when NixOS option `services.octoprint.plugins` is used to enable one or more of OctoPrint's plugins.

Individually, both of the above succeed, but attempting to combine overrides with the use of plugins results in build errors in the NixOS system units due to a collision between two different `bin/octoprint` executables.

## Steps To Reproduce

Minimal NixOS Flake reproducing the issue by overriding `octoprint` sources to a different version:
```nix
{
  inputs = {
    nixpkgs = {
      type = "github";
      owner = "nixos";
      repo = "nixpkgs";
      ref = "nixos-unstable";
      rev = "6df24922a1400241dae323af55f30e4318a6ca65";
    };
    octoprint = {
      type = "github";
      owner = "OctoPrint";
      repo = "OctoPrint";
      ref = "1.10.2";
      rev = "ad9ebcaa0ef91950652fb2561b7c06b79d95a455";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, octoprint }:
    let
      octoprintSourceOverlay = final: prev: {
        octoprint = prev.octoprint.override (prevArgs: {
          packageOverrides = final: prev: {
            octoprint = prev.octoprint.overrideAttrs (finalAttrs: prevAttrs: rec {
              src = octoprint;
              version = "1.10.2";
              name = "Overridden-OctoPrint-${version}";
            });
          };
        });
      };

      baseConfiguration = { config, pkgs, ... }: {
        nixpkgs.hostPlatform = "x86_64-linux";
        nixpkgs.overlays = [ octoprintSourceOverlay ];
        services.octoprint.enable = true;
        system.stateVersion = "25.05";
      };
    in
      {
        nixosConfigurations.test-without-plugins = nixpkgs.lib.nixosSystem {
          modules = [
            baseConfiguration
            ({ config, pkgs, ... }: {
              services.octoprint.plugins = plugins: with plugins; [ ];
            })
          ];
        };
        nixosConfigurations.test-with-plugins = nixpkgs.lib.nixosSystem {
          modules = [
            baseConfiguration
            ({ config, pkgs, ... }: {
              services.octoprint.plugins = plugins: with plugins; [ firmwareupdater ];
            })
          ];
        };
      };
}
```
Steps to reproduce the behavior:

1. `nix build .#nixosConfigurations.test-without-plugins.config.system.build.etc` succeeds
2. `nix build .#nixosConfigurations.test-with-plugins.config.system.build.etc` fails

## Build log

Build Log
```
$ nix build .#nixosConfigurations.test-with-plugins.config.system.build.etc
error: builder for '/nix/store/7sjbm51s4j5p02s76ncrb6arzb5nwph7-python3-3.12.8-env.drv' failed with exit code 255;
       last 1 log lines:
       > error: collision between `/nix/store/rg9mixyc0qpdgn3ynrlwlp2qk9l5gh6a-python3.12-OctoPrint-1.10.3/bin/octoprint' and `/nix/store/ws68951jy8gx7q9n09xgpykkwhia82mb-Overridden-OctoPrint-1.10.2/bin/octoprint'
       For full logs, run 'nix-store -l /nix/store/7sjbm51s4j5p02s76ncrb6arzb5nwph7-python3-3.12.8-env.drv'.
error: 1 dependencies of derivation '/nix/store/sgmn253inypq9hi722a9817w1ji8lkb8-unit-octoprint.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aydjfz8xf8s87hxc60vpnkzbclj5knj5-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/97a3pr2v2b5yjw9g3za5rbc6blb2q808-etc.drv' failed to build
$ nix-store -l /nix/store/7sjbm51s4j5p02s76ncrb6arzb5nwph7-python3-3.12.8-env.drv
error: collision between `/nix/store/rg9mixyc0qpdgn3ynrlwlp2qk9l5gh6a-python3.12-OctoPrint-1.10.3/bin/octoprint' and `/nix/store/ws68951jy8gx7q9n09xgpykkwhia82mb-Overridden-OctoPrint-1.10.2/bin/octoprint'
```
## Additional context

## Metadata
```plain
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.7-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/home/simon/.nix-defexpr/channels/nixpkgs`
```
## Notify maintainers

@abbradar
@gebner
@WhittlesJr
@gador

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370946
