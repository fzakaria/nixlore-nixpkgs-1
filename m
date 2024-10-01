From: "Vetoes" <Vetoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland from nixpkgs-unstable on 24.05
Date: Tue, 01 Oct 2024 18:08:38 +0000
Message-ID: <344759.c2386653083@nixpkgs.nixlore.dev>
In-Reply-To: <344759@nixpkgs.nixlore.dev>
References: <344759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344759#issuecomment-2386653083
X-GitHub-Login: Vetoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's vague. Do you get the same error, or a different one?

libinput dependency error.. coundnt fix it
my flake

  flake.nix
```
{
  description = "A simple NixOS flake";

  inputs = {
# NixOS official package source, using the nixos-23.11 branch here
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";

    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    aquamarine = {
      type = "git";
      url = "https://github.com/hyprwm/aquamarine";
      ref = "refs/tags/v0.4.1";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    hyprland = {
      type = "git";
      url = "https://github.com/hyprwm/hyprland";
      ref = "refs/tags/v0.43.0";
      submodules = true;
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.aquamarine.follows = "aquamarine";
    };
  };

  outputs = { self, nixpkgs,nixpkgs-unstable,home-manager,stylix,...}@inputs:
   
    overlays = import ./overlays {inherit inputs outputs;};

    nixosConfigurations = {
      scv = nixpkgs.lib.nixosSystem {

      specialArgs={inherit  outputs inputs system ;};
 }
```
overlays
```
# This file defines overlays
{inputs, ...}: let
  addPatches = pkg: patches:
    pkg.overrideAttrs (oldAttrs: {
      patches = (oldAttrs.patches or []) ++ patches;
    });
in {
  # This one brings our custom packages from the 'pkgs' directory
  additions = final: _prev: import ../pkgs {pkgs = final;};

  # This one contains whatever you want to overlay
  # You can change versions, add patches, set compilation flags, anything really.
  # https://nixos.wiki/wiki/Overlays
  modifications = final: prev: {
    hyprland-patched = let
      libinput = prev.libinput.overrideAttrs (self: {
        name = "libinput";
        version = "1.26.0";
        src = final.fetchFromGitLab {
          domain = "gitlab.freedesktop.org";
          owner = "libinput";
          repo = "libinput";
          rev = self.version;
          hash = "sha256-mlxw4OUjaAdgRLFfPKMZDMOWosW9yKAkzDccwuLGCwQ=";
        };
      });
    in
      inputs.hyprland.packages.${prev.system}.hyprland.override {
        libinput = libinput;
        aquamarine = inputs.hyprland.inputs.aquamarine.packages.${prev.system}.aquamarine.override {
          libinput = libinput;
        };
        wayland-scanner = final.unstable.wayland-scanner;
      };
  };

  # When applied, the unstable nixpkgs set (declared in the flake inputs) will
  # be accessible through 'pkgs.unstable'
  unstable-packages = final: _prev: {
    unstable = import inputs.nixpkgs-unstable {
      inherit (final) system;
      config.allowUnfree = true;
    };
  };
}
```
configurations.nix
```
programs = {
	hyprland = {
		enable = true;
      package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
      portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;

		};
}

  nixpkgs = { 

    overlays =  [
      outputs.overlays.additions
      outputs.overlays.modifications
      outputs.overlays.unstable-packages
    ];

  config.allowUnfree = true;
  config.pulseaudio = true;

  };
```
error message
```
┏━ 1 Errors:
┃ error: builder for '/nix/store/xk1mjzkx3d6sqnjp2abpqig3h5rhnyv4-aquamarine-0.4.1+date=2024-09-07_e4a…
┃        last 10 log lines:
┃        >   The following required packages were not found:
┃        >
┃        >    - libinput>=1.26.0
┃        >
┃        > Call Stack (most recent call first):
┃        >   /nix/store/b893ksdqbdpzrdcmms59aq4fgqmh083w-cmake-3.29.2/share/cmake-3.29/Modules/FindPkg…
┃        >   CMakeLists.txt:24 (pkg_check_modules)
┃        >
┃        >
┃        > -- Configuring incomplete, errors occurred!
┃        For full logs, run 'nix log /nix/store/xk1mjzkx3d6sqnjp2abpqig3h5rhnyv4-aquamarine-0.4.1+date…
┣━ Dependency Graph:
┃    ┌─ ⏸ system-shutdown waiting for 1 ⚠ 1 ⏵
```
when i just use nixpkgs-unstable with hyprland

dependency error not occur but other error occur..

i just using v0.41.2 it works fine
