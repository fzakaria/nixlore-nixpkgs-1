From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: update s390x-unknown-linux-gnu bootstrap-files
Date: Tue, 15 Oct 2024 01:03:52 +0000
Message-ID: <334334.c2412612239@nixpkgs.nixlore.dev>
In-Reply-To: <334334@nixpkgs.nixlore.dev>
References: <334334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334334#issuecomment-2412612239
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nice , thanks to everyone who looked at this. Now i managed to build the first ".iso" including the `base.nix` profile. While requiring a bunch of patches to build natively or at least on the buildserver IBM gave me. It should be possible to have further pullrequest ready allowing one to build proper system images//installers from the ground up (using the bootstrap files)

ok, here you go :) ... while it makes use of some nixpkgs overlay i wrote its simple fixes i need to convert from draft to pr this week. Will also finalize the installer after improving the bootloader drvs a little

https://github.com/bolives-hax/nixos-s390x-images/releases/tag/1.0.0
```sh
qemu-system-s390x -enable-kvm -cdrom nixos-installer-s390x-1.0.0.iso -m 3G -nographic
```
should do the job if you just want to test it. Remove `-enabel-kvm` on non s390x/kvm enabled hosts ofc to use slow emulation.

**"I think its fair to say that nixos on s390x is usable now and a lot of dependency rich packages now also work."** <except haskell ... but if you look at the state of things for riscv its sorta obvious why>

Will also write an installation guide as there are some s390x specific things to take into consideration with the dasd/qeth  ccw/ccwgroup confgiuration
