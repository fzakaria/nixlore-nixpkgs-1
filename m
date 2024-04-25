From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: initrd DHCP capability is fragile and won't get an address if the DHCP service is intermittent
Date: Thu, 25 Apr 2024 21:22:48 +0000
Message-ID: <306858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306858
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If boot.initrd.network.enable is true, initrd will start the network and try and acquire DHCP addresses for any network interfaces that are set for DHCP.

This works fine if the DHCP server is up and running, but consider a situation where power has been lost to the entire network. When the power is restored, a system may try and acquire a DHCP address before the DHCP server has started.

initrd only tries once to acquire a DHCP address. If it is not able to get one, then it will be impossible to access the initrd boot environment over the network, for example via ssh to perform pre-boot tasks.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Disable DHCP server (or unplug Ethernet cable)
2. Boot system. The system will try (and fail) to get a DHCP address and then keep going.
3. Restore the DHCP server.
4. System does not try to get a DHCP address any more even though the DHCP server is available.

### Expected behavior
The DHCP client should run in the background so that it can acquire a DHCP address at any time.


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.87, NixOS, 23.11 (Tapir), 23.11.20240424.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(phunt): `"home-manager-22.11.tar.gz, nixos-unstable"`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306858
