From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Tue, 06 May 2025 05:53:59 +0000
Message-ID: <361571.c2853358325@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2853358325
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@purepani I've reinstalled using the following flake:
```
{
  inputs = {
    # nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs.url = "github:williamvds/nixpkgs/add_pihole";
    nixos-hardware.url = "github:NixOS/nixos-hardware";

    nixos-logwatch = {
      url = "github:SFrijters/nixos-logwatch";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, nixos-hardware, nixos-logwatch, ... }:
    let system = "x86_64-linux"; in {
      formatter.x86_64-linux =
        nixpkgs.legacyPackages.x86_64-linux.nixfmt-rfc-style;

      nixosConfigurations.vulcan = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          nixos-logwatch.nixosModules.logwatch
          ./configuration.nix
          nixos-hardware.nixosModules.apple-t2
        ];
      };
    };
}
```
However, although the service declarations worked out and I could see pihole building, none of the core services are present in systemd:
```
[root@vulcan:/etc/nixos]# systemctl list-units | grep -i hole
  podman-pihole.service                                                                                                                                     loaded active running   podman-pihole.service
  pihole-ftl-log-deleter.timer                                                                                                                              loaded active waiting   Pi-hole FTL DNS query log deleter
```
The podman-pihole is something else that I've been using, waiting for this PR.

Have I configured it incorrectly? Here is my excerpt from `configuration.nix`:
```
  services = rec {
    hardware.bolt.enable = true;

    # cockpit.enable = true;

    pihole-web = {
      enable = true;
      ports = [
        "9997r"
      ];
    };

    pihole-ftl = {
      enable = true;
      openFirewallDHCP = true;
      queryLogDeleter.enable = true;
      lists = [
        {
          url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
          description = "Steven Black's unified adlist";
        }
      ];
      settings = {
        dns = {
          domainNeeded = true;
          expandHosts = true;
          interface = "enp4s0";
          listeningMode = "BIND";
          upstreams = [ "192.168.50.1#53" ];
        };
        dhcp = {
          active = false;
          # active = true;
          router = "192.168.50.1";
          start = "192.168.50.2";
          end = "192.168.50.255";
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
  };
```
