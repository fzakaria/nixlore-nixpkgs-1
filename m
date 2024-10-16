From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Wed, 16 Oct 2024 01:25:29 +0000
Message-ID: <336988.c2415534870@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2415534870
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using dhcpcd with dnsmasq and getting:

```
dhcpcd[2881]: /nix/store/waiskclr9v15ws56hb33n82wyixgp6pz-openresolv-3.13.2/sbin/.resolvconf-wrapped: line 945: /run/resolvconf/metrics/0001002 enp4s0.dhcp : Permission denied
dhcpcd[2916]: /nix/store/waiskclr9v15ws56hb33n82wyixgp6pz-openresolv-3.13.2/libexec/resolvconf/dnsmasq: line 166: /etc/dnsmasq-conf.conf: Read-only file system
dhcpcd[2916]: /nix/store/waiskclr9v15ws56hb33n82wyixgp6pz-openresolv-3.13.2/libexec/resolvconf/dnsmasq: line 174: /etc/dnsmasq-resolv.conf: Read-only file system
```

This one is actually breaking because it can't write the dnsmasq config.

I'll try to get it working by porting what it does for resolv.conf to these files.
