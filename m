From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nftables firewall blocks requests to dnsmasq DHCP
Date: Wed, 25 Oct 2023 15:03:55 +0000
Message-ID: <263359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263359
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `networking.nftables.enable = true;` libvirt and lxd guests fail to run DHCP request with dnsmasq on host.
Work-around is to set `networking.firewall.trustedInterfaces = [ "lxdbr0" "virbr0" ];`
Similar to #10101 but setting `networking.firewall.checkReversePath = false;` doesn't fix the problem.

Setting `trustedInterfaces` isn't ideal, because it removes a layer of separation (the firewall) between the guests and the host.

Is there a better way to fix this?

EDIT:
with `networking.nftables = false;` I run into this issue only with LXD, not libvirt. But with `true` it happens for both.

### Steps To Reproduce
Set `networking.nftables.enable = true;` and `networking.firewall.enable = true;` ,
nixos-rebuild, restart libvirtd.service, and start a guest.

### Expected behavior
guests can send DHCP requests to host dnsmasq via virtual network bridge.

### Notify maintainers
@mkg20001

### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.8, NixOS, 23.11 (Tapir), 23.11.20231023.b3bc9d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263359
