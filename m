From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_r8125_9.013.02_=E2=86=92_9.014.01?=
Date: Tue, 03 Dec 2024 05:11:29 +0000
Message-ID: <361324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361324
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Package Information

- Package name: r8125
- Latest released version: 9.014.01
- Current version on the unstable channel: 9.013.02
- Current version on the stable/release channel: 9.013.02

## Checklist

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

## Notify maintainers

@notpeelz

---

Note for maintainers: Please tag this issue in your PR.

Currently the 9.013.02 build fails on 6.12.1:
```
       >   CC [M]  /build/source/src/r8125_n.o
       > /build/source/src/r8125_n.c:7682:20: error: initialization of 'int (*)(struct net_device *, struct ethtool_keee *)' from incompatible pointer type 'int (*)(struct net_device *, struct ethtool_eee *)' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
       >  7682 |         .get_eee = rtl_ethtool_get_eee,
       >       |                    ^~~~~~~~~~~~~~~~~~~
       > /build/source/src/r8125_n.c:7682:20: note: (near initialization for 'rtl8125_ethtool_ops.get_eee')
       > /build/source/src/r8125_n.c:7683:20: error: initialization of 'int (*)(struct net_device *, struct ethtool_keee *)' from incompatible pointer type 'int (*)(struct net_device *, struct ethtool_eee *)' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
       >  7683 |         .set_eee = rtl_ethtool_set_eee,
       >       |                    ^~~~~~~~~~~~~~~~~~~
       > /build/source/src/r8125_n.c:7683:20: note: (near initialization for 'rtl8125_ethtool_ops.set_eee')
```
Also, I wonder if it is possible to ease or update the broken restriction. I'm currently having issues with r8169 driver, and currently the workaround is to ssh from another NIC and `rmmod r8169 && modprobe r8169`. Even this would fail after while when the device locks up some resources that prevents driver from working, and at that point I have to reboot the machine. So if I can use this driver without specifying `nixpkgs.config.allowBroken = true;` that can be very helpful to check this type of issues.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361324
