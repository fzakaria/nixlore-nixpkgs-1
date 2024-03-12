From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nftables firewall blocks requests to dnsmasq DHCP
Date: Tue, 12 Mar 2024 14:14:12 +0000
Message-ID: <263359.c1991751405@nixpkgs.nixlore.dev>
In-Reply-To: <263359@nixpkgs.nixlore.dev>
References: <263359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263359#issuecomment-1991751405
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@folliehiyuki That's slightly better but still requires that every new interface be named `virbr*`. Instead of statically configuring the firewall, `libvirt` should use appropriate hooks to configure the firewall dynamically as new networks are added. https://libvirt.org/hooks.html#etc-libvirt-hooks-network
