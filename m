From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: drop scripted initrd networking
Date: Thu, 08 Feb 2024 16:11:18 +0000
Message-ID: <287043.c1934458354@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043#issuecomment-1934458354
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @polygon `boot.initrd.systemd.enable = true;` will enable the systemd-based initrd, which _does_ work with the `boot.initrd.network` options; in fact, initrd networking with systemd initrd has seemed significantly more reliable.
> > 
> > 
> > No, I need to use scripted networking because that machine needs to be in a specific VLAN which seems impossible without `postCommands`. But now that we seem to get a proper deprecation period, all is well that ends well and there is sufficient time to migrate this to `networkd`.
> 
> Have you tried what we suggested? Tagged VLAN support is built-in... Even VXLAN is possible with that.

What exactly am I supposed to try? Just enabling `systemd` apparently is not going to work, since the `postCommands` option that contains both, the network config and the ZFS unlocking, is going away.

Creating a whole new systemd-networkd config for initrd? No, I need to make time for that where I won't be annoyed when I have to take the server from the closet because I missed a parameter somewhere and now I cannot unlock it remotely, anymore.

If there is anything simple and obvious I am missing, please point it out. Apparently I am too dumb to see it.
