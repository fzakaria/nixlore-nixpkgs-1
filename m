From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add option neededForBoot
Date: Sun, 01 Dec 2024 11:34:55 +0000
Message-ID: <360092.c2509725592@nixpkgs.nixlore.dev>
In-Reply-To: <360092@nixpkgs.nixlore.dev>
References: <360092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360092#issuecomment-2509725592
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezren39 Try running this
```
$ systemctl list-dependencies network-addresses-<ifname> --type device
```
It should print `sys-subsystem-net-devices-<ifname>.device`. Can you also check with
```
$ systemctl status sys-subsystem-net-devices-<ifname>.device
```
if the device is active `(plugged)`?

I think that with `BindsTo=sys-subsystem-net-devices-<ifname>.device` the `network-addresses-<ifname>` service should be automatically restarted when the device appears, so the udev rules shouldn't be necessary.
