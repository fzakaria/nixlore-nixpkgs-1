From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK32: fix console crash
Date: Sat, 25 Nov 2023 08:12:48 +0000
Message-ID: <269587.c1826250759@nixpkgs.nixlore.dev>
In-Reply-To: <269587@nixpkgs.nixlore.dev>
References: <269587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269587#issuecomment-1826250759
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also no issue on `master` with either version of veracrypt in a `nix-shell --pure`
>
> EDIT: or with master reverted to wxWidgets 3.2.3

I have veracrypt fail with ` --pure`.
I just ran a VM with gnome: Same error with veracrypt on current master.
I tried running sway on wayland in a VM, but no luck until now.

Can you try running a VM with other DMs than `wayland`? It seems there are numerous options for GTK interoperability with sway and wayland (e.g. `programs.sway.wrapperFeatures.gtk`) and no easy config (see https://nixos.wiki/wiki/Sway), and I'm not sure whether they could play a role here

EDIT:
For reference, this is my "go-to" VM config:
config
```
{
  description = "Example";

  # inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-22.11";
  inputs.nixpkgs.url = "/home/gador/software/git/nixpkgs";

  outputs = inputs@{ self, nixpkgs }:

    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {

      nixosConfigurations = {

        my-machine = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [{
            services.qemuGuest.enable = true;
            documentation.nixos.enable = false;
            services.xserver = {
              enable = true;
              layout = "de";
              xkbOptions = "eurosign:e,caps:swapescape";
            };

            services.xserver.displayManager.gdm.enable = true;
            services.xserver.desktopManager.gnome.enable = true;

            i18n.defaultLocale = "de_DE.UTF-8";
            time.timeZone = "Europe/Berlin";
            console = {
              font = "Lat2-Terminus16";
              useXkbConfig = true;
            };
            nix = {
              settings.auto-optimise-store = true;
              extraOptions = ''
                experimental-features = nix-command flakes ca-derivations
              '';
              settings = {
                keep-derivations = true;
                builders-use-substitutes = true;
                connect-timeout = 5;
                log-lines = 25;
                fallback = true;
                trusted-users = [ "test" ];
              };
            };

            system.stateVersion = "23.11";

            # due to https://github.com/NixOS/nixpkgs/issues/196755
            virtualisation.vmVariant = {
              #virtualisation.resolution = { x = 1280; y = 1024; };
              virtualisation = {
                memorySize = 4096;
                cores = 4; # Simulate 4 cores.
                diskSize = 4096;
              };
            };

            users.users."test".password = "test";
            users.users."test".isNormalUser = true;
            users.users.root.password = "test";
            users.mutableUsers = false;
            security.sudo.execWheelOnly = true;
            users.users."test".extraGroups = [ "wheel" ];


            # stuff to test
            # use nixos-rebuild build-vm --flake .#my-machine

            # VERACRYPT
            environment.systemPackages = with pkgs; [ veracrypt ];
          }];
        };
      };

      my-machine =
        self.nixosConfigurations.my-machine.config.system.build.toplevel;
    };
}
```
