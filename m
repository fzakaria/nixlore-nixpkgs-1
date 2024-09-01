From: "carlosneves0" <carlosneves0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: static IP configuration with iwd enabled doesn't work smoothly
Date: Sun, 01 Sep 2024 03:06:25 +0000
Message-ID: <338731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338731
X-GitHub-Login: carlosneves0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Platform**: NixOS on Raspberry Pi 4B
**`uname -a`**: `Linux hostname 6.1.21 #1-NixOS SMP Tue Jan  1 00:00:00 UTC 1980 aarch64 GNU/Linux`
**`cat /etc/os-release`**:
```
BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
BUILD_ID="24.05pre561409.54aac082a4d9"
DOCUMENTATION_URL="https://nixos.org/learn.html"
HOME_URL="https://nixos.org/"
ID=nixos
LOGO="nix-snowflake"
NAME=NixOS
PRETTY_NAME="NixOS 24.05 (Uakari)"
SUPPORT_URL="https://nixos.org/community.html"
VERSION="24.05 (Uakari)"
VERSION_CODENAME=uakari
VERSION_ID="24.05"
```

General problem: static IP configuration with `iwd` enabled doesn't work smoothly

Observed problems when trying to use NixOS' static IP configuration via `networking.interfaces.wlan0.ipv4.addresses` and `networking.defaultGateway`:

- `sudo ip route add default via 10.0.0.1 dev wlan0` is required on every boot for network to work
  - I tried setting `networking.interfaces.wlan0.ipv4.routes` without success
- I could perhaps collect some data to back this up, but `iwd` just takes much longer to connect after booting
  - Even if  `networking.wireless.iwd.settings.General.EnableNetworkConfiguration = false` and `networking.wireless.iwd.settings.General.UseDefaultInterface = true`.

Current solution: let `iwd` handle the static IP configuration. With this solution:
  - WiFi connects promptly after boot.
  - There's no need to run `sudo ip route add default ...`

Feature request:

```nix
networking.wireless = {
	interfaces = ["wlan0"];
	iwd = {
		enable = true;
		settings = {
			General = {
				EnableNetworkConfiguration = true;
				UseDefaultInterface = false;
			};
			Settings = {
				AutoConnect = true;
			};
		};
		networks.my-wifi-ssid.settings = {
			IPv4 = {
				Address = "10.0.0.254";
				Gateway = "10.0.0.1";
				Netmask = "255.255.255.0";
			};
		};
	};
};
```

The new part being:

```nix
networking.wireless.iwd.networks.my-wifi-ssid.settings = {
	IPv4 = {
		Address = "10.0.0.254";
		Gateway = "10.0.0.1";
		Netmask = "255.255.255.0";
	};
};
```

This configuration should make sure the INI file located at `/var/lib/iwd/my-wifi-ssid.psk` properly contains the section `[IPv4]`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338731
