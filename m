From: "lVentus" <lVentus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: attribute 'inputs' missing.
Date: Tue, 07 May 2024 13:48:00 +0000
Message-ID: <312026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312026
X-GitHub-Login: lVentus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Platform

surface pro 8
- [x] Linux:

## Additional information
I try to install hyprland plugins in HM, the instruction is:

wayland.windowManager.hyprland.plugins = [
  inputs.hyprland-plugins.packages.${pkgs.system}.hyprbars
];
I get the
 error : attribute 'inputs' missing.

But I have passed the inputs to HM:

modules = [
          ./hosts/surface

          nixos-hardware.nixosModules.microsoft-surface-pro-intel

          home-manager.nixosModules.home-manager {

            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = inputs;

            home-manager.users.ventus = import ./home;
          }
        ];

it doesn't work.
and then I tried to add these inputs manualy:

{pkgs, inputs, lib, hyprland-plugins, hyprgrass, ...}:

then it is the new error:

## Output

Output
```log


-- Setting precompiled headers
-- Setting link libraries
Could not open input file: No such file or directory
Could not open input file: No such file or directory
Could not open input file: No such file or directory
Could not open input file: No such file or directory
Couldn't load proto
-- Checking for module 'tomlplusplus'
--   Found tomlplusplus, version 3.4.0
-- Configuring incomplete, errors occurred!
```
## Priorities

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312026
