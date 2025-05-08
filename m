From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 08 May 2025 22:28:10 +0000
Message-ID: <361571.c2864570803@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2864570803
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the gravity DB creation on the first run with a `kill -SIGRTMIN`.

Here's a VM NixOS config I've used for testing. Used with the following `nixosSystem` definition.
```nix
  vm =
    let
      system = "x86_64-linux";
      base = inputs.nixpkgs-unstable;
      patched = ((import base { inherit system; }).applyPatches {
        name = "nixpkgs-patched";
        src = base;
        patches = [
          ../nixpkgs-pihole.patch
        ];
      });
    in
    base.lib.nixosSystem {
      inherit system;
      specialArgs = inputs // { nixpkgs-patched = patched; };
      pkgs = import patched { inherit system; };
      baseModules = import "${patched}/nixos/modules/module-list.nix";
      modulesLocation = "${patched}/nixos/modules/";
      modules = [
        ./vm.nix
      ];
    };
```
vm.nix
```nix
{
  config,
  lib,
  nixpkgs-patched,
  ...
}:

with lib;

{
  imports = [
    "${nixpkgs-patched}/nixos/modules/profiles/minimal.nix"
    "${nixpkgs-patched}/nixos/modules/profiles/qemu-guest.nix"
    "${nixpkgs-patched}/nixos/modules/virtualisation/qemu-vm.nix"
  ];

  fileSystems."/" = {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
    autoResize = true;
  };

  boot = {
    growPartition = true;
    kernelParams = [ "console=ttyS0" ];
    loader.grub.device = "/dev/vda";
    loader.timeout = 0;
  };

  virtualisation = {
    cores = 4;
    graphics = false;
    qemu.options = [ "-serial mon:stdio" ];
    forwardPorts = [
      {
        from = "host";
        host.port = 5757;
        guest.port = 57;
      }
      {
        from = "host";
        host.port = 8080;
        guest.port = 80;
      }
    ];
  };

  networking.hostName = "vm";
  users.extraUsers.root.password = "";
  services.getty.autologinUser = "root";

  services.openssh.settings.PermitRootLogin = mkForce "yes";

  services.pihole-ftl = {
    enable = true;
    openFirewallDHCP = true;
    openFirewallWebserver = true;
    queryLogDeleter.enable = true;
    lists = [
      {
        url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
        # Alternatively, use the file from nixpkgs. Note its contents won't be
        # automatically updated by Pi-hole, as it would with an online URL.
        # url = "file://${pkgs.stevenblack-blocklist}/hosts";
        description = "Steven Black's unified adlist";
      }
    ];
    settings = {
      dns = {
        domainNeeded = true;
        expandHosts = true;
        interface = "eth0";
        listeningMode = "BIND";
        upstreams = [ "1.1.1.1" "1.0.0.1" ];
      };
      dhcp = {
        active = true;
        router = "192.168.10.1";
        start = "192.168.10.2";
        end = "192.168.10.254";
        leastTime = "1d";
        ipv6 = true;
        multiDNS = true;
        hosts = [
          # Static address for the current host
          "aa:bb:cc:dd:ee:ff,192.168.10.1,${config.networking.hostName},infinite"
        ];
        rapidCommit = true;
      };
      misc.dnsmasq_lines = [
        # This DHCP server is the only one on the network
        "dhcp-authoritative"
        # Source: https://data.iana.org/root-anchors/root-anchors.xml
        "trust-anchor=.,38696,8,2,683D2D0ACB8C9B712A1948B27F741219298D0A450D612C483AF444A4C0FB2B16"
      ];
    };
  };

  services.pihole-web = {
    enable = true;
    ports = [ 80 ];
  };
}
```
```
$ nix build .#nixosConfigurations.vm.config.system.build.vm && ./result/bin/run-vm-vm
```
