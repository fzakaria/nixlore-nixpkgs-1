From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/avahi-daemon: make mdns optional and off by default in nssDatabases.hosts to avoid slow dns resolution
Date: Tue, 27 Feb 2024 12:40:28 +0000
Message-ID: <291108.c1966458850@nixpkgs.nixlore.dev>
In-Reply-To: <291108@nixpkgs.nixlore.dev>
References: <291108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291108#issuecomment-1966458850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dns entry is coming from https://github.com/NixOS/nixpkgs/blob/953cb16a5e703be81cf2ce4fee32465c83c80b11/nixos/modules/config/nsswitch.nix#L131

> Example in [Arch](https://wiki.archlinux.org/title/Avahi#Hostname_resolution) and [Debian](https://wiki.debian.org/Avahi) doesn't include the full mdns entry, but [Gentoo](https://wiki.gentoo.org/wiki/Avahi#Client_Files) did.

I quickly skimmed over the packages and they all do not contain explanations about why this should or should not be added or what are their thoughts on ``UNAVAIL=return``.

nss-mdns does not recommend this in their example https://github.com/avahi/nss-mdns#activation

In systemd resolved there are more hints to *not* enable this https://github.com/systemd/systemd/issues/21123#issuecomment-1862931953

I've opened #291821 to remove this behaviour

We also set this currently for resolved https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/resolved.nix#L144

I suspect something else is wrong with your DNS/NSS setup. Is the nameserver entry in ``/etc/resolv.conf`` working? I suspect that with this change the retry logic from nss switch gets disabled and the DNS resolution gets moved off your machine to the possibly the fallback server.

PS: It would be nice, if you would use coreutils time with less confusing formatting. The different units in time didn't help me better to easier understand the problem at hand.
