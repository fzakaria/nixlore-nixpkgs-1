From: "frandmb" <frandmb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: no internet on `networking.nftables.enable`
Date: Tue, 12 Aug 2025 16:08:05 +0000
Message-ID: <416031.c3180061844@nixpkgs.nixlore.dev>
In-Reply-To: <416031@nixpkgs.nixlore.dev>
References: <416031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416031#issuecomment-3180061844
X-GitHub-Login: frandmb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Check the firewall rules on the hypervisor (`nft list ruleset`). If libvirt is adding its own table and rules, then the module is likely working as intended.
> 
> Assuming you're using a very stock standard NAT networking setup, make sure you also have a firewall rule on the hypervisor to accept traffic from virbr0 (e.g., `networking.firewall.trustedInterfaces = "virbr0";`, although you can also likely get away with just allowing DHCP/DNS). That's a bit of a known snagging point for folks switching from iptables.

I was also experiencing this issue and setting `networking.firewall.trustedInterfaces = ["virbr0"];` fixed it, thanks!
