From: "SimmyD" <SimmyD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: miniupnp not able to use networkd interface names
Date: Mon, 08 Jan 2024 00:09:10 +0000
Message-ID: <279476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279476
X-GitHub-Login: SimmyD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am unable to start miniupnpd using interface names set via networkd. (could just be me doing something silly)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set Network interfance names via networkd
2. use those interfance names in the miniupnp config
3. error on switch

### Expected behavior
miniupnp to start and listen to the interfances

### Screenshots
```
  systemd.network.links = {
    "10-wan" = {
      enable = true;
      matchConfig.PermanentMACAddress = "00:e0:4c:18:c4:ed";
      linkConfig.Name = "wan";
    };

    "11-lan" = {
      enable = true;
      matchConfig.PermanentMACAddress = "00:e0:4c:18:c4:ea";
      linkConfig.Name = "lan";
    };
  };

  services.miniupnpd = {
    enable = true;
    externalInterface = "wan";
    internalIPs = [
      "lan"
    ];
  };
```
Error:
```
Jan 08 10:46:22 HomeRouter systemd[1]: Starting MiniUPnP daemon...
Jan 08 10:46:22 HomeRouter miniupnpd[48143]: ioctl(s, SIOCGIFADDR, ...): Cannot assign requested address
Jan 08 10:46:22 HomeRouter miniupnpd[48143]: Error parsing address/mask (or interface name) : lan
Jan 08 10:46:22 HomeRouter miniupnpd[48143]: can't parse "lan" as a valid LAN address or interface name
Jan 08 10:46:22 HomeRouter miniupnpd[48143]: Error parsing address/mask (or interface name) : lan
Jan 08 10:46:22 HomeRouter miniupnpd[48143]: can't parse "lan" as a valid LAN address or interface name
Jan 08 10:46:22 HomeRouter systemd[1]: miniupnpd.service: Control process exited, code=exited, status=1/FAILURE
Jan 08 10:46:22 HomeRouter systemd[1]: miniupnpd.service: Failed with result 'exit-code'.
Jan 08 10:46:22 HomeRouter systemd[1]: Failed to start MiniUPnP daemon.
warning: error(s) occurred while switching to the new configuration
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.11 (Tapir), 23.11.2700.207b14c6bd10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(simon): `""`
 - channels(root): `"nixos-23.11-small, sops-nix"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279476
