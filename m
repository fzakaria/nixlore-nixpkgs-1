From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: fix cursor issues
Date: Fri, 22 Nov 2024 07:58:03 +0000
Message-ID: <358010.c2493105415@nixpkgs.nixlore.dev>
In-Reply-To: <358010@nixpkgs.nixlore.dev>
References: <358010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358010#issuecomment-2493105415
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are using flakes, another way to test this would be:

============================== flake.nix ===============================
```
{
  ......................................................................
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    heroicfix.url = "github:Steinhagen/nixpkgs/heroic-xorg-mouse-fix";
  ......................................................................
  };
  outputs =
    {
      self,
      nixpkgs,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages."x86_64-linux";
      pkgs-heroicfix = import inputs.heroicfix {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      nixosConfigurations = {
        test-machine = nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit
              system
              inputs
              pkgs-heroicfix
              ;
          ..............................................................
          };
          modules = [
            ./configuration.nix
  ......................................................................
```

=========================== configuration.nix ==========================
```
{
  pkgs,
  pkgs-heroicfix,
  ...
}:
{
  ......................................................................
  users.users = {
    demouser = {
      ..................................................................
      packages =
        (with pkgs; [
          ..............................................................
        ])
        ++ (with pkgs-heroicfix; [
          (heroic.override {
            extraPkgs = pkgs-heroicfix: [
              wineWowPackages.staging
              winetricks
              wineWowPackages.waylandFull
            ];
          })
        ]);
    };
  };
}
```
