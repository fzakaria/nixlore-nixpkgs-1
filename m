From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP on network bridges
Date: Wed, 29 Oct 2025 01:05:42 +0000
Message-ID: <355450.c3459229792@nixpkgs.nixlore.dev>
In-Reply-To: <355450@nixpkgs.nixlore.dev>
References: <355450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355450#issuecomment-3459229792
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my knowledge the classic script-based network config in nixos is deprecated and to be replaced by systemd-networkd, it's just that nobody dares to flip the switch.

You might want to adapt from my config:

```nix
    networking.useNetworkd = true;
    systemd.network = {
      enable = true;
      netdevs = {
        "30-br0" = {
          netdevConfig = {
            Kind = "bridge";
            Name = "br0";
            MACAddress = "none";
          };
        };
      };
      networks = {
        "30-enp45s0" = {
          name = "enp45s0";
          bridge = ["br0"];
        };
        "30-br0" = {
          name = "br0";
          DHCP = "yes";
          dhcpV4Config = {
            UseDomains = true;
          };
          ipv6AcceptRAConfig = {
            UseDNS = false;
          };
          dhcpV6Config = {
            UseDNS = false;
          };
        };
      };
      links = {
        "30-br0" = {
          matchConfig = {
            OriginalName = "br0";
          };
          linkConfig = {
            MACAddressPolicy = "none";
          };
        };
      };
    };
```
