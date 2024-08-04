From: "jeslinmx" <jeslinmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Configure Zerotier devicemap
Date: Sun, 04 Aug 2024 05:35:49 +0000
Message-ID: <332165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332165
X-GitHub-Login: jeslinmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Zerotier networks can be joined declaratively, but the name of the interfaces created seem to be non-deducible from the network ID (and maybe non-deterministic?). This makes it challenging to address the Zerotier interface in other parts of config, such as `networking.firewall.interfaces.<name>.allowedTCPPortRanges`.

[There exists a mechanism](https://github.com/zerotier/ZeroTierOne/issues/1182) to provide a key=value mapping of network IDs to interface names at `/var/lib/zerotier-one/devicemap`, although I can't seem to find any official documentation on this, only forum, GH, and SE posts referencing this functionality.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Join networks using `services.zerotierone.joinNetworks`.
2. Try to reference the created interface in `networking.firewall.interfaces.<name>`.
3. Be sad that there isn't a declarative way to obtain the interface name.

### Expected behavior
Perhaps there should be either a `services.zerotierone.devicemap` attrset option, or more intuitively the `joinNetworks` option could be extended to allow `<network-id>=<interface-name>` entries which behave as a `<network-id>` entry currently does, while also adding `<network-id>=<interface-name>` to `/var/lib/zerotier-one/devicemap`.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@sjmackenzie @zimbatm @ehmry @obadz @danielfullmer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.40, NixOS, 24.05 (Uakari), 24.05.20240716.2af21f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/fannjg1hnhs76s8sin8dnddiqnwv6dky-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332165
