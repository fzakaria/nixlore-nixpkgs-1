From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `boot.initrd.systemd.enable` seems to apply kernel variables before `/etc` is set up
Date: Thu, 22 Feb 2024 05:02:27 +0000
Message-ID: <290569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290569
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`boot.initrd.systemd.enable` seems to apply kernel variables (by starting `systemd-sysctl.service`) before `initrd-nixos-activation-start` has run. This likely means that no kernel variables get changed, leaving them at their default values. For example, `net.ipv4.ping_group_range` still has its default value of `1 0` that way and `kernel.core_pattern` its default of `|/bin/false`.

### Steps To Reproduce
I have yet to test these steps with a NixOS VM as I haven't been able to get one running with microvm+qemu (due to a qemu bug) and microvm+kvmtool (due to it getting stuck at root switching with systemd initrd). I'll keep trying to test them in a clean, minimal VM soon though.

Steps to reproduce the behavior:
1. Set `boot.initrd.systemd.enable = true`
2. Reboot
3. Observe ...
  3.1 ... kernel variable values normally set by systemd upstream config files linked into `/etc/sysctl.d` still having their default values (e.g. `net.ipv4.ping_group_range` being `1 0`)
  3.2 ... `journalctl --this-boot` shows `Apply Kernel Variables...` happening in stage 1? before `/etc` or even sysroot are set up. `seting up /etc...` of `initrd-nixos-activation-start` comes much later.

### Expected behavior
Enabling systemd initrd causes the kernel variables to be set correctly, according to the config files in `/etc/sysctl.d`.
This likely involves either starting `systemd-sysctl.service` twice, once in stage 1 and once in stage 2 after `/etc` has been set up, or bundling the relevant files from `/etc/sysctl.d` into the initramfs.

### Additional context
This causes issues with `ping` not working for normal users due to lacking permissions. It also causes no coredumps to be captured by `coredumpctl`. This is how I recently stumbled upon this issue.

I tried to have a look at what files my initrd depends on and also tried to extract the initrd, but that kinda got me nowhere. `nix-tree` with no args shows dependencies of the current system, but for the initrd, these seem to be incomplete (e.g. systemd units and conf files are missing). After a `nix-collect-garbage -d` run, only an `initrd-bin-env` that an older? version of my system config/a system profile depends on remains (and that also has some more stuff show up in `nix-tree`). I think `nix-tree` is just missing some stuff that `nix derivation show` shows, but manually crawling through `nix derivation show` is a bit painful.
Etc. etc. I could write more, but I'm just kinda confused about how to debug or inspect the initrd at all. I'd appreciate some guidance there (and maybe some more docs; I'll probably open an issues/a discourse thread for that later).

### Notify maintainers

@NixOS/systemd

not sure if/how the systemd group? tag works, so here some more tags based on the git blame:
@ElvishJerricco  @flokli @dasJ @lilyinstarlight

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.5, NixOS, 24.05 (Uakari), 24.05.20240218.b98a4e1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290569
