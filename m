From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnutls: 3.8.4 -> 3.8.5 causes issues with openconnect vpns
Date: Tue, 21 May 2024 15:10:03 +0000
Message-ID: <313421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313421
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
after upgrade to gnutls from this commit 307ef900a9c93d5df01e90b6105246c761046768, I am not able to connect to my vpn using openconnect with error `the encryption algorithm is not supported`. I dont see any changes in the openconnect packages so this leads me to this as i see recent change to gnutls which openconnect uses after i did ldd on the bin:
```console
ldd /nix/store/gzmhrsa36ksy260nc3vzjr9mi4s2lr2d-openconnect-9.12/bin/openconnect
	linux-vdso.so.1 (0x00007ffdd8e5b000)
	libopenconnect.so.5 => /nix/store/gzmhrsa36ksy260nc3vzjr9mi4s2lr2d-openconnect-9.12/lib/libopenconnect.so.5 (0x000075ab05c16000)
	libz.so.1 => /nix/store/nw1bnjadmzk9hnd4nbvxmqlh074vr16j-zlib-1.3.1/lib/libz.so.1 (0x000075ab05bf8000)
	libp11-kit.so.0 => /nix/store/bvdpi00bwnhsga3jmw7h8gg5awhs5h75-p11-kit-0.25.3/lib/libp11-kit.so.0 (0x000075ab05a6b000)
	libstoken.so.1 => /nix/store/fkrn7b0yl74q07bzrkbglhqwgzp2ad6m-stoken-0.93/lib/libstoken.so.1 (0x000075ab05a59000)
	libm.so.6 => /nix/store/apab5i73dqa09wx0q27b6fbhd1r18ihl-glibc-2.39-31/lib/libm.so.6 (0x000075ab05976000)
	libgnutls.so.30 => /nix/store/pw8asivc7x1fx1hg6xc9456mpxn8pimq-gnutls-3.8.4/lib/libgnutls.so.30 (0x000075ab05600000)
	libhogweed.so.6 => /nix/store/a2vhcn41bwq9fglz2fz9vjl89q5m5q79-nettle-3.9.1/lib/libhogweed.so.6 (0x000075ab0592b000)
	libgmp.so.10 => /nix/store/82rfcrmzk1j9g771b6j686npvy8rfyhp-gmp-with-cxx-6.3.0/lib/libgmp.so.10 (0x000075ab05888000)
	libxml2.so.2 => /nix/store/hzc5ypaxp663vnf0fzn5kg41w1x61485-libxml2-2.12.6/lib/libxml2.so.2 (0x000075ab054a0000)
	libc.so.6 => /nix/store/apab5i73dqa09wx0q27b6fbhd1r18ihl-glibc-2.39-31/lib/libc.so.6 (0x000075ab052b3000)
	libffi.so.8 => /nix/store/ym7yrwqvzcb3i3js4x322nyd4c5k944l-libffi-3.4.6/lib/libffi.so.8 (0x000075ab05875000)
	/nix/store/apab5i73dqa09wx0q27b6fbhd1r18ihl-glibc-2.39-31/lib/ld-linux-x86-64.so.2 => /nix/store/35pq4hr29c3sl79lgfwgsvd9nwzyp4am-glibc-2.39-5/lib64/ld-linux-x86-64.so.2 (0x000075ab05c87000)
	libnettle.so.8 => /nix/store/a2vhcn41bwq9fglz2fz9vjl89q5m5q79-nettle-3.9.1/lib/libnettle.so.8 (0x000075ab05821000)
	libidn2.so.0 => /nix/store/ddfzjdykw67s20c35i7a6624by3iz5jv-libidn2-2.3.7/lib/libidn2.so.0 (0x000075ab05280000)
	libunistring.so.5 => /nix/store/gm61h1y42pqyl6178g90x8zm22n6pyy5-libunistring-1.1/lib/libunistring.so.5 (0x000075ab050cf000)
	libtasn1.so.6 => /nix/store/rhhi7ky5kmabz3gw7gf6lrj4yii4k7c5-libtasn1-4.19.0/lib/libtasn1.so.6 (0x000075ab050ba000)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. sudo openconnect --background '--protocol=gp' --disable-ipv6 gp-sjc05-gw2.vmware.com

### Expected behavior
vpn connects

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@vcunat @trofi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6-zen1, NixOS, 24.05 (Uakari), 24.05.20240428.06eef1a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/jw2049hy243670165pkz4cy3gsdgglgj-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313421
