From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DHCP on network bridges
Date: Tue, 12 Nov 2024 14:53:22 +0000
Message-ID: <355450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355450
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Configuring a network bridge (`virbr0` ) using the primary interface (`enp45s0`) and dhcp enabled does not use dhcp.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add following config:
```nix
{
  config = {
    networking.interfaces = {
      enp45s0.useDHCP = false;
      virbr0.useDHCP = true;
    };

    networking.bridges = {
      "virbr0" = {
        interfaces = ["enp45s0"];
      };
    };
    networking.firewall.enable = false;
  }
}
```
2. Enable config for testing: `sudo nixos-rebuild test`
3. Check interface configuration

### Expected behavior
In a dhcp enabled network the bridge interface should issue a dhcp request.

### Actual behaviour
The bridge interface and the physical interface show assigned ipv6 addresses. No ipv4 configuration.

(Note: A running guest on that bridge was seen requesting and getting a proper dhcp config.)

### Additional context
I need to run virtual machines bridged to my local network. The host (a workstation) needs to stay online as well.
The host needs to be able to talk to its guests.
Disabling dhcp is no option.

### Notify maintainers
(unsure, too many)

### Metadata
```text
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241102.7ffd9ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/zq2axpgzd5kykk1v446rkffj3bxa2m2h-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355450
