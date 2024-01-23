From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS 23.11] Podman DNS resolution failure
Date: Tue, 23 Jan 2024 06:53:55 +0000
Message-ID: <272480.c1905392829@nixpkgs.nixlore.dev>
In-Reply-To: <272480@nixpkgs.nixlore.dev>
References: <272480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272480#issuecomment-1905392829
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some people use experimental nftables as firewall. 
``` 
networking.firewall.enable = false; # Disable nixpkgs defined firewall
networking.nftables.enable = true;
```
They should add `iifname podman0 udp dport 53 accept` to nftable ruleset
```
 networking.nftables.ruleset = ''
    table inet FIREWALL {
      chain INPUT {
        # Drop all incoming traffic by default
        type filter hook input priority 0; policy drop;

        # Allow loopback traffic
        iifname lo accept

        # Allow ICMP
        ip protocol icmp accept

        # Accept traffic originated from us
        ct state {established, related} accept

        # Only Allow SSH and Traefik
        tcp dport { 22, 80, 443 } accept

        # Podman DNS
        ${lib.optionalString config.virtualisation.podman.enable "iifname podman0 udp dport 53 accept"}
      }
    }
  '';
```
