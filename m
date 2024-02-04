From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosConfigurations with `environment.noXlibs` can't be built with `nixos-rebuild build-vm`
Date: Sun, 04 Feb 2024 18:28:27 +0000
Message-ID: <265675.c1925873921@nixpkgs.nixlore.dev>
In-Reply-To: <265675@nixpkgs.nixlore.dev>
References: <265675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265675#issuecomment-1925873921
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to do the same like this:
```nix
{ config, lib, pkgs, modulesPath, ... }:

with lib;

{
  imports = [
    (modulesPath + "/profiles/headless.nix")
    (modulesPath + "/profiles/minimal.nix")
  ];

  boot.enableContainers = true;

  networking.nat = {
    enable = true;
    internalInterfaces = ["ve-+"];
    externalInterface = "ens3";
    # Lazy IPv6 connectivity for the container
    enableIPv6 = true;
  };

  containers.teamspeak = {
    autoStart = true;
    privateNetwork = true;
    hostAddress = "192.168.100.10";
    localAddress = "192.168.100.11";
    hostAddress6 = "fc00::1";
    localAddress6 = "fc00::2";
    config = { config, pkgs, ... }: {

      nixpkgs.config.allowUnfree = true;

      services.teamspeak3 = {
        enable = true;
        openFirewall = true;
      };

      system.stateVersion = "24.05";

      networking = {
        firewall = {
          enable = true;
          allowedTCPPorts = [ 10011 10022 10080 30033 ];
          allowedUDPPortRanges = [
            {
              from = 9987;
              to = 10087;
            }
          ];
        };
        # Use systemd-resolved inside the container
        # Workaround for bug https://github.com/NixOS/nixpkgs/issues/162686
        useHostResolvConf = mkForce false;
      };
      
      services.resolved.enable = true;

    };
  };

  system.stateVersion = "24.05";

  users.users.admin = {
      isSystemUser = true;
      group = "admins";
      extraGroups = [];
    };
  users.groups.admins = {};
}
```

and it fails like this:
```cmd
error: builder for '/nix/store/qa5w6ijvgcnjdc2vs6316g8rsrdgisff-wayland-1.22.0.drv' failed with exit code 1;
       last 10 log lines:
       > [8/107] Generating src/wayland.dtd.h with a custom command (wrapped by meson to capture output)
       > [9/107] Compiling C object tests/array-test.p/array-test.c.o
       > [10/107] Compiling C object src/libwayland-private.a.p/wayland-os.c.o
       > [11/107] Compiling C object tests/map-test.p/map-test.c.o
       > [12/107] Compiling C object tests/fixed-test.p/fixed-test.c.o
       > [13/107] Compiling C object tests/list-test.p/list-test.c.o
       > [14/107] Compiling C object src/libwayland-util.a.p/wayland-util.c.o
       > [15/107] Compiling C object tests/os-wrappers-test.p/os-wrappers-test.c.o
       > [16/107] Compiling C object src/libwayland-private.a.p/connection.c.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/qa5w6ijvgcnjdc2vs6316g8rsrdgisff-wayland-1.22.0.drv'.
error: 1 dependencies of derivation '/nix/store/h28i5gsdmzmknk93l2mnyzs51ba8kn9j-vulkan-loader-1.3.275.0.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-modemmanager-1.22.0.drv-2/source/build/src': Directory not empty
error: 1 dependencies of derivation '/nix/store/z0li881sg2arxp5k0bg9ppajl5v3hivn-pipewire-1.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qr2dgwmhamj6qjr7rvxw7chlms2wbcbk-qemu-host-cpu-only-8.2.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/77zq36zzmim0zniwarrgjw0rslpffx6b-vm-run.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-qemu-utils-8.2.1.drv-10/qemu-8.2.1/roms/edk2/CryptoPkg/Library/OpensslLib/openssl/crypto/aes/asm': Directory not empty
error: 1 dependencies of derivation '/nix/store/77cw778mlamnzfba3fj3xry7rlgaivga-nixos-disk-image.drv' failed to build
```

Since the packages in the actual image don't depend on pipewire I kept searching how its getting mixed in there.
One can see that nixos-disk-image correctly uses qemu-utils, a build of qemu that doesn't have all the frills, which uses a script called `vm-run`. This script is actually produced by `pkgs.vmTools.runInLinuxVM` which is defined in [pkgs/build-support/vm/default.nix](https://github.com/NixOS/nixpkgs/blob/d64bb036d15191817ded10e78f43cd4ba658e93e/pkgs/build-support/vm/default.nix#L309) and there you can see that it actually uses `qemu-kvm` (essentially the `qemu-host-cpu-only` package with lots of dependencies).

Thinking about what the script actually does, it's not clear to me why it uses `kvm-qemu` instead of `qemu-utils` and changing it would solve the issue.
I will notify people who could be the maintainers of that file to share their opinion.
@sikmir 
@superherointj
@Stunkymonkey 

edit:

- I used nixos-generators to create the images
- If I use nixos 23.11 I get the same error as the origenal author of this issue.
