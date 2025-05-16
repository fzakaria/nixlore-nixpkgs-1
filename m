From: "jelemux" <jelemux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd.network.netdevs.<name>.wireguardPeers: `PublicKeyFile` not working
Date: Fri, 16 May 2025 21:54:13 +0000
Message-ID: <407735.c2887739461@nixpkgs.nixlore.dev>
In-Reply-To: <407735@nixpkgs.nixlore.dev>
References: <407735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407735#issuecomment-2887739461
X-GitHub-Login: jelemux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

24.11
systemd 256 (256.10)

```
  networking.useNetworkd = true;
  systemd.network = {
    enable = true;
    networks.${wireguardDevice} = {
      matchConfig.Name = wireguardDevice;
      networkConfig.IPMasquerade = "ipv4";
      networkConfig.IPv4Forwarding = true;
      address = ["10.0.0.1/24"];
    };
    netdevs."50-${wireguardDevice}" = {
      netdevConfig = {
        Kind = "wireguard";
        Name = wireguardDevice;
        MTUBytes = "1420";
      };
      wireguardConfig.PrivateKeyFile = config.sops.secrets."palstix/wireguard.sk".path;
      wireguardConfig.ListenPort = wireguardPort;
      wireguardPeers = [
        {
          # blade
          AllowedIPs = ["10.0.0.2"];
          PublicKeyFile = config.sops.secrets."blade/wireguard.pk".path;
        }
      ];
    };
  };
```
