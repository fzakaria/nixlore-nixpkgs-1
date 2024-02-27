From: "networkhermit" <networkhermit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/avahi-daemon: make mdns optional and off by default in nssDatabases.hosts to avoid slow dns resolution
Date: Tue, 27 Feb 2024 10:45:13 +0000
Message-ID: <291108.c1966272308@nixpkgs.nixlore.dev>
In-Reply-To: <291108@nixpkgs.nixlore.dev>
References: <291108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291108#issuecomment-1966272308
X-GitHub-Login: networkhermit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only function of this option is to add that entry.

Actually option `nssmdns` adds two nss host entries: mdns[4,6]_minimal and mdns[4,6]. [The mdns_minimal module handles queries for the .local TLD only, and the full mdns module supports other TLDs.](https://wiki.archlinux.org/title/Avahi#Configuring_mDNS_for_custom_TLD)

I understand breaking changes won't get backported. But since there are ongoing breaking changes for this module, I think it's good time to add a new option for users to choose mdns[4,6]_minimal with or without the full mdns[4,6].

The following snippet is from nixos-unstable:

https://github.com/NixOS/nixpkgs/blob/548a86b335d7ecd8b57ec617781f5e652ab0c38e/nixos/modules/services/networking/avahi-daemon.nix#L275-L287

P.S.:

Example in [Arch](https://wiki.archlinux.org/title/Avahi#Hostname_resolution) and [Debian](https://wiki.debian.org/Avahi) doesn't include the full mdns entry, but [Gentoo](https://wiki.gentoo.org/wiki/Avahi#Client_Files) did.
