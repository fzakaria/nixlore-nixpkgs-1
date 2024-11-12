From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP on network bridges
Date: Tue, 12 Nov 2024 15:36:07 +0000
Message-ID: <355450.c2470860172@nixpkgs.nixlore.dev>
In-Reply-To: <355450@nixpkgs.nixlore.dev>
References: <355450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355450#issuecomment-2470860172
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction: Since `virbr0` is denied in dhcpcd.conf, I renamed it to `foo0`. No difference though.

Edit: I switched to systemd-networkd. If you don't see the need to fix the script-based implementation, feel free to close this issue.

If someone needs it: 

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
