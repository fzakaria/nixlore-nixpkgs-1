From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add option neededForBoot
Date: Fri, 29 Nov 2024 10:33:06 +0000
Message-ID: <360092.c2507529287@nixpkgs.nixlore.dev>
In-Reply-To: <360092@nixpkgs.nixlore.dev>
References: <360092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360092#issuecomment-2507529287
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the only test to perform here would be: what happens when an interface not-needed-for-boot eventually appears?
The goal is to have `network-address-<ifname>` start automatically.
If the interface is not virtual (bridge, bond, tun, tap, etc.) `network-address-<ifname>` should depend on `sys-subsystem-net-devices-<ifname>.device`, which will be triggered by udev, so theoretically it should work. Otherwise, I'm not sure...
