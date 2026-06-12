From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus broker errors "ignoring duplicate name"
Date: Fri, 12 Jun 2026 16:03:54 +0000
Message-ID: <303078.c4692942735@nixpkgs.nixlore.dev>
In-Reply-To: <303078@nixpkgs.nixlore.dev>
References: <303078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-4692942735
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Just for summary

The messages `dbus-broker-launch: Ignoring duplicate name` are caused by duplicate D-Bus activation service files, not by failing services.

Root cause:

- The evaluated NixOS `services.dbus.packages` contains both `system-path` and the individual packages inside it, for example `networkmanager`, `iwd`, `bluez`, `upower`, `udisks`, `polkit`, `xdg-desktop-portal`, `thunar`, `gvfs`, etc.
- `/etc/dbus-1/system.conf` and `/etc/dbus-1/session.conf` therefore expose the same `.service` files through two paths:
  - merged profile path such as `/nix/store/...-system-path/share/dbus-1/...`
  - original package path such as `/nix/store/...-networkmanager-.../share/dbus-1/...`
- `dbus-broker-launch` sees the same `Name=` twice and logs `Ignoring duplicate name ...` for the later copy.

So these are mostly noise from Nix/NixOS profile composition. `dbus-broker` keeps one activation entry and ignores the duplicate.

## Quick filter — doesn't work, see https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-4698342707

```nix
{
  systemd.services.dbus-broker.serviceConfig.LogFilterPatterns = [
    "~Ignoring duplicate name '.*' in service file '.*'"
  ];

  systemd.user.services.dbus-broker.serviceConfig.LogFilterPatterns = [
    "~Ignoring duplicate name '.*' in service file '.*'"
  ];
}
```
