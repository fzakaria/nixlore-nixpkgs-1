From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add option neededForBoot
Date: Tue, 17 Dec 2024 08:52:03 +0000
Message-ID: <360092.c2547842435@nixpkgs.nixlore.dev>
In-Reply-To: <360092@nixpkgs.nixlore.dev>
References: <360092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360092#issuecomment-2547842435
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was indeed wrong: `bindsTo=some.device` stops the service if `some.device` disappears, but won't do anything if it shows up. The solutions are either
>
>     1. (your idea) add a udev with something like:
>        ```
>        ENV{SYSTEMD_WANTS}+=network-addresses-${sys-subsystem-net-devices-${utils.escapeSystemdPath iface}.device}.service
>        ```
>
>     2. create a drop-in unit for `sys-subsystem-net-devices-<ifname>.device` and add a `Wants=network-addresses-<ifname>.service`.

didn't forget about this, got busy with other things. any preference here on which would be preferable in nixpkgs?
