From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network: Fix cycle dependency causing race of netdev and address configuration
Date: Sun, 01 Dec 2024 11:18:16 +0000
Message-ID: <352523.c2509719548@nixpkgs.nixlore.dev>
In-Reply-To: <352523@nixpkgs.nixlore.dev>
References: <352523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352523#issuecomment-2509719548
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides testing on my router, I've rebased this unto master and run more tests that use bridges and other netdevs:
- [x] nixosTests.networking.networkd
- [x] nixosTests.networking.scripted
- [x] nixosTests.containers-restart_networking -> already broken in master
- [x] nixosTests.containers-bridge
- [x] nixosTests.containers-macvlans
- [x] nixosTests.containers-extra_veth
- [x] nixosTests.containers-hosts
- [x] nixosTests.containers-physical_interfaces
- [x] nixosTests.libreswan
- [x] nixosTests.libreswan-nat
- [x] nixosTests.systemd-initrd-bridge  -> already broken in master
- [x] nixosTests.yggdrasil

So, everything seems ok.

Also, I went looking for the original commit that added these `PartOf=`s and it looks like the problem was already noticed in 2017: https://github.com/NixOS/nixpkgs/pull/18491#issuecomment-291489989. The author mentions replacing the dependecy to `network-setup.services` with `network-setup.target`, but I'm not sure what they meant because that target doesn't exist.
