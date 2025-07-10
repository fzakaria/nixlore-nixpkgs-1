From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: network.target depends on netdev service directly
Date: Thu, 10 Jul 2025 21:17:26 +0000
Message-ID: <421010.c3059126815@nixpkgs.nixlore.dev>
In-Reply-To: <421010@nixpkgs.nixlore.dev>
References: <421010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421010#issuecomment-3059126815
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As it stands we have no clear maintainers for the scripted networking stack 

I'm the de facto maintainer. Should I put my name somewhere?

> We could flip useNetworkd on by default, but then we are still maintaining two interfaces for the same backend.

I like the `networking` options more. Regarding the scripted backend, there are things that can be done exclusively with it and the fact that the network setup can be easily traced with `set -x` is also an advantage for me.

I'm 100% ok with switching to networkd by default, but as I already said several times here and on the [forum](https://discourse.nixos.org/t/restructuring-nixos-to-work-without-systemd-e-g-with-sysvinit/21298/34?u=rnhmjoj) we should not be removing implementations of the (very few) abstractions we have in NixOS.
