From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `systemd-boot` doesn't understand option `reboot-for-bitlocker`.
Date: Sat, 24 Aug 2024 16:08:02 +0000
Message-ID: <337038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337038
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Introduced into master via #253260, and backported to 24.05 via #332702, a new option was added to the `systemd-boot` module.

I have tried to enable this, but `systemd-boot `does not understand the option..

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to NixOS 24.05
2. Enable `rebootForBitlocker` in the relevant module.
3. Run `sudo nixos-rebuld`

### Expected behavior

I expected the option to be accepted.

### Additional context

Logs:
```shell
$ sudo nixos-rebuild boot

building the system configuration... /boot/efi/NIXOS/loader/loader.conf:3: Unknown line 'reboot-for-bitlocker', ignoring.
```
Please ignore `/boot/efi/NIXOS` - it's just the ESP, but mounted in a different place.

### Notify maintainers

cc: @thblt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Could not run, command hanged.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337038
