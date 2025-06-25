From: "xeniarose" <xeniarose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-networkd: Suppress restarting the whole daemon on wireguard peer reconfiguration
Date: Wed, 25 Jun 2025 07:15:59 +0000
Message-ID: <419807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419807
X-GitHub-Login: xeniarose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the module for `systemd-networkd` only reloads (rather than restarting) the unit when only `.network` files have changed. Any change to `.netdev` files causes a restart. See: https://github.com/NixOS/nixpkgs/blob/c7ab75210cb8cb16ddd8f290755d9558edde7ee1/nixos/modules/system/boot/networkd.nix#L3358

This seems to be for a good reason, systemd-networkd cannot change every setting for netdevs reliably

Per https://www.freedesktop.org/software/systemd/man/latest/systemd.netdev.html

>If a netdev with the specified name already exists, systemd-networkd will try to update the config if the kind of the existing netdev is equivalent to the requested one, otherwise (e.g. when bridge device foo exists but bonding device with the same name is configured in a .netdev file) use the existing netdev as-is rather than replacing with the requested netdev. Note, several settings (e.g. vlan ID) cannot be changed after the netdev is created. To change such settings, it is necessary to first remove the existing netdev, and then run networkctl reload command or restart systemd-networkd.

Unfortunately, this means a **mandatory disruption to networking triggered by nixos-rebuild** even in obtuse situations where there is no need to reload the whole networking stack, for example adding or removing wireguard peers from a wireguard interface (with everything else unchanged). Since systemd v257 [it looks like reload does handle a change in wireguard peers correctly](https://github.com/systemd/systemd/issues/25547), so for that particular case there is definitely no need to restart the whole systemd-networkd service.

I see a few possible ways to address this problem (from least complicated to most general)

- Special case wireguard netdevs and move them from X-Restart-Triggers to X-Reload-Triggers
- Add a non-default setting to completely suppress systemd-networkd restarts, it's up to the user in this case to ensure that any changed settings get applied
- Replace the X-Reload-Triggers/X-Restart-Triggers logic with more fine-grained special handing which detects the changed netdevs and manually triggers a reconfiguration of just those devices

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419807
