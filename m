From: "gabdst" <gabdst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tailscaled-autoconnect.service fails with two words extraUpFlags
Date: Thu, 17 Apr 2025 20:27:03 +0000
Message-ID: <399572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399572
X-GitHub-Login: gabdst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tailscaled-autoconnect.service` fails with extraUpFlags  `--login-server string`

Tested on  24.11 nixos channel

```
services.tailscale= {
	enable=true;
	openFirewall=true;
	authKeyFile = "/run/secrets/tailscale_key";
	extraUpFlags= ["--login-server https://example.com"];
};
```

`journalctl -xeu tailscaled-autoconnect.service` output:
```
Apr 17 21:52:41 nixos systemd[1]: Starting tailscaled-autoconnect.service...
...
Apr 17 21:52:41 nixos tailscaled-autoconnect-start[2821]: flag provided but not defined: -login-server https://example.com
...
Apr 17 21:52:41 nixos systemd[1]: Failed to start tailscaled-autoconnect.service.
```

`extraUpFlags` are added at https://github.com/NixOS/nixpkgs/blob/3237a7086f26ee5978feae35d06fb1eae25dd19c/nixos/modules/services/networking/tailscale.nix#L197

Same error is expected with other two words flags such as `--hostname string`, `--exit-node string`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399572
