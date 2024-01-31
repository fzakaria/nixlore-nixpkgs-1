From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: initrd-network: $ifaces array not populated when shortform ip=dhcp used
Date: Wed, 31 Jan 2024 04:55:50 +0000
Message-ID: <285190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285190
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The [shell code](https://github.com/NixOS/nixpkgs/blob/c002c6aa977ad22c60398daaa9be52f2203d0006/nixos/modules/system/boot/initrd-network.nix#L123) used to populate the  `$ifaces` array relies on the interface name being present in the `ip=` param, it is common for this param to be given as `ip=dhcp` as a shorthand. As a result the list is empty and options that operate on it, e.g. `flushBeforeStage2` will fail silently.

If the long form is specified it works correctly, `ip=:::::eth0:dhcp`.
```shell
ifaces=""
for o in $(cat /proc/cmdline); do
  case $o in
    ip=*)
      ipconfig $o && ifaces="$ifaces $(echo $o | cut -d: -f6)"
      ;;
  esac
```
Perhaps there is a better way to get the interface names?

### Notify maintainers

@fpletz @rgrunbla

### Metadata
```
nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.1, NixOS, 24.05 (Uakari), 24.05.20240121.612f972`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285190
