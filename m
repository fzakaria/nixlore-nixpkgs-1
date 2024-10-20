From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 20 Oct 2024 20:14:48 +0000
Message-ID: <348193.rc1807934917@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1807021012@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1807021012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1807934917
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,90 @@
> [...]
> +    };
> +
> +    # Recommended by upstream
> +    # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
> +    portalPackage = lib.mkPackageOption pkgs "xdg-desktop-portal-gnome" {
> +      # https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798515394
> +      extraDescription = "Note: `xdg-desktop-portal-gnome` is required for screencast support";
> +    };

> I don't think that should be the only option, for the same reasoning we have `programs.niri.package`

yeah, but given that the GNOME module has no equivalent option, it is basically required to use an overlay anyway if you want to swap out `xdp-gnome` and you also have GNOME installed, and i'd imagine if you're testing some custom version of `xdp-gnome`, it is probably common to want to test it with not just niri but also GNOME.

in particular, enabling niri from this PR and changing the `xdp-gnome` version using this option alongside enabling GNOME causes the following build failure:
```
error: builder for '/nix/store/<hash>-user-units.drv' failed with exit code 1;
       last 1 log lines:
       > ln: failed to create symbolic link '/nix/store/<hash>-user-units/xdg-desktop-portal-gnome.service': File exists
       For full logs, run 'nix log /nix/store/<hash>-user-units.drv'.
error: 1 dependencies of derivation '/nix/store/<hash>-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/<hash>-nixos-system-nixos-24.11.20241020.484658a.drv' failed to build
```
here's the full repl snippet to cause that build failure
```nix
:lf github:getchoo-contrib/nixpkgs/nixos/niri/init

:b (lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
        ({pkgs,...}: {
            system.stateVersion = "23.11";
            fileSystems."/" = {
                fsType = "ext4";
                device = "/dev/sda1";
            };
            boot.loader.systemd-boot.enable = true;
            
            services.xserver.desktopManager.gnome.enable = true;
            programs.niri.enable = true;
            programs.niri.portalPackage = pkgs.xdg-desktop-portal-gnome.overrideAttrs ({
                # simplest way to make it a different derivation
                # would've used `version` to illustrate more clearly,
                # but their download is directly dependent on version
                name = "awawawa";
            });
        })
    ];
}).config.system.build.toplevel
```
as such, i struggle to see this option ever being useful for anyone? the ability to swap it out for a different portal implementation is *bad* because that's not the correct way to change individual portal impls preference, it's rather just kinda confusing and makes it trivial to outright lose capabilities (currently basically just screencast; but in general niri isn't limiting `xdp-gnome` use to *just* screencast). and the ability to swap it out for a different `xdp-gnome` version is nice in theory, but in practice that is going to conflict with the GNOME module and cause your system build to fail. so the only time i see this option making sense if if you're working on `xdp-gnome` or trying out someone else's work, but for some reason have no intention to test it on GNOME and in fact don't even have GNOME enabled. in any other case, it never makes sense to set it to a value different than `pkgs.xdg-desktop-portal-gnome`, no matter if that package actually comes from nixpkgs or some overlay on top, but it must match the GNOME module for the system to ever build
