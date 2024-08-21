From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 21 Aug 2024 03:40:24 +0000
Message-ID: <324911.c2300604050@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2300604050
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long story is, I have a tiny box with Intel Celeron J1800 processor that was intended to be a client of so-called "cloud desktop", and I repurposed that device as a VPN gateway server running at a different city for the past few years. It was running on top of XCP-ng, so I thought, why not try the new Xen package/module to see if it works. However, that device has an existed but broken UEFI support, so I'm testing with legacy boot.

When encountering the failure, my first instinct goes, the hardware is just too crappy and I should test this on the aforementioned B360M machine to confirm if it's a regression, since I remember the legacy boot is the only option for enabling the Dom0 module before we remove that assertion blocking EFI.

In case no one has noticed the fact that legacy boot is broken, and there might be a regression, I think I'd better bring this up. However I would also agree with @emilazy, since the support for `systemd-boot` is already beautifully implemented and the chance of encountering legacy-only hardware are relatively slim.
