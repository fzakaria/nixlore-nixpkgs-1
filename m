From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking `wakeOnLan` broken networkd DHCP
Date: Mon, 02 Sep 2024 19:03:20 +0000
Message-ID: <339082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339082
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As titled.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `networking.interfaces.eth0.wakeOnLan.enable = true;`
2. Set `networking.useNetworkd` true
3. Set `networking.useDHCP` false
4. Here my networkd [config](https://github.com/oluceps/nixos-config/blob/625544fcdfb281102e8af2e226f71296e530f9d9/hosts/hastur/network.nix#L192)
5. rebuild
6. No IP acquired

---
Comment `wakeOnLan.enable` or set `networking.useDHCP` true normally work.

systemd-networkd will not acquire IP address under this case but works normally while setting `networking.useDHCP` as true, which was not as expected.

### Expected behavior
DHCP should work while setting `useDHCP` false since systemd-networkd handled this.

### Additional context
Detailed config https://github.com/oluceps/nixos-config/blob/625544fcdfb281102e8af2e226f71296e530f9d9/hosts/hastur/network.nix#L41

I noticed that the useDHCP default value is `null`. Is it the right way to let it unchange?
### Notify maintainers

Not found in the module.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.6, NixOS, 24.11 (Vicuna), 24.11.20240829.314ab2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-dev-pre20240830-bb161a9
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/elen/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/elen/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/elen/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/elen/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/elen/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/dg95ajinf8cc3w3yz5k33xyk76jp75ll-lix-2.92.0-dev-pre20240830-bb161a9/share`
 - nixpkgs: `/nix/store/qnj8znd7fynfd6mzziv35x4x9xxxzind-vv7s2v2n39jax5pa2y2p3a4yw2k1rnq8-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339082
