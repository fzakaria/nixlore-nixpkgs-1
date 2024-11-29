From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add option neededForBoot
Date: Fri, 29 Nov 2024 10:43:52 +0000
Message-ID: <360092.c2507547289@nixpkgs.nixlore.dev>
In-Reply-To: <360092@nixpkgs.nixlore.dev>
References: <360092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360092#issuecomment-2507547289
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the only test to perform here would be: what happens when an interface not-needed-for-boot eventually appears? The goal is to have `network-address-<ifname>` start automatically. If the interface is not virtual (bridge, bond, tun, tap, etc.) `network-address-<ifname>` should depend on `sys-subsystem-net-devices-<ifname>.device`, which will be triggered by udev, so theoretically it should work. Otherwise, I'm not sure...

before this pr, when i would wait 90s during each boot if not plugged in, my network adapters only worked if they were already plugged-in at-boot or after a `nixos-rebuild switch` or if i manually executed `sudo systemctl start network-address-<ifname>`.

my solution to this was:
```nix
services.udev.extraRules = lib.concatMapStrings (interface: ''
  SUBSYSTEM=="net", ACTION=="add|move", NAME=="${interface}", TAG+="systemd", ENV{SYSTEMD_WANTS}="network-addresses-${interface}.service"
'') internalInterfaces;
```
(
- `internalInterfaces` is a list of interface names within my dnsmasq module;
- also i have `networking.usePredictableInterfaceNames = true;` in my config.

)
this has been working well for me since then.

i believe if i remove my `udev.extraRules`, then i wouldn't get a successful connection, but also, at least for me and my usb adapters from amazon, this was already the case before this pr.

i'd be interested in alternatives to test or implement.
