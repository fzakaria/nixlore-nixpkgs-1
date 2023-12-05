From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 23.11: Remote nixos-rebuild switch broken, with systemd-boot when remote is aarch64-linux and the caller is x86_64-linux
Date: Tue, 05 Dec 2023 23:00:51 +0000
Message-ID: <272372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272372
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Remote nixos-rebuild switch broken, with systemd-boot when remote is aarch64-linux and the caller is x86_64-linux.

This problem appeared on NixOS 23.11 and is not present on 23.05. I bisected and the commit which caused the issue is this: https://github.com/NixOS/nixpkgs/commit/ecd89093e178e50ead57e3338f25e637dd29310b

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have x86_64-linux machine, with flake that has configuration for aarch64-linux and systemd-boot is enabled.
2. Issue `nixos-rebuild --flake .#aarch64-configuration --target-host root@ARM64MACHINE --fast boot`
3. Get following kind of log, notice that various utilities cannot be found from PATH
```
copying 0 paths...
/nix/store/577h7x2kcb8szhzi23yvnf3nc3psq45l-install-systemd-boot.sh: line 4: cat: command not found
/nix/store/577h7x2kcb8szhzi23yvnf3nc3psq45l-install-systemd-boot.sh: line 4: grep: command not found
/nix/store/577h7x2kcb8szhzi23yvnf3nc3psq45l-install-systemd-boot.sh: line 4: awk: command not found
/nix/store/577h7x2kcb8szhzi23yvnf3nc3psq45l-install-systemd-boot.sh: line 5: sha256sum: command not found
/nix/store/577h7x2kcb8szhzi23yvnf3nc3psq45l-install-systemd-boot.sh: line 5: cut: command not found
/nix/store/577h7x2kcb8szhzi23yvnf3nc3psq45l-install-systemd-boot.sh: line 7: cp: command not found
/nix/store/577h7x2kcb8szhzi23yvnf3nc3psq45l-install-systemd-boot.sh: line 8: /boot/loader/entries/: Is a directory
warning: error(s) occurred while switching to the new configuration
```

### Expected behavior
install-systemd-boot.sh would run correctly and no errors would be shown. nixos-rebuild boot would switch to new configuration on next boot without any errors.


### Additional context
When doing simiilar kind of remote rebuild to x86_64-linux machine from x86_64-linux machine, I didn't notice similar behaviour. I haven't tested, does this affect other bootloaders as well.

### Notify maintainers

@Profpatsch @thiagokokada 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.3, NixOS, 23.11 (Tapir), 23.11.1209.933d7dc15509`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272372
