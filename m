From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add option neededForBoot
Date: Wed, 04 Dec 2024 10:59:48 +0000
Message-ID: <360092.c2516981260@nixpkgs.nixlore.dev>
In-Reply-To: <360092@nixpkgs.nixlore.dev>
References: <360092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360092#issuecomment-2516981260
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was indeed wrong: `bindsTo=some.device` stops the service if `some.device` disappears, but won't do anything if it shows up. The solutions are either

1. (your idea) add a udev with something like:
   ```
   ENV{SYSTEMD_WANTS}+=network-addresses-${sys-subsystem-net-devices-${utils.escapeSystemdPath iface}.device}.service
   ```
2. create a drop-in unit for `sys-subsystem-net-devices-<ifname>.device` and add a `Wants=network-addresses-<ifname>.service`.
