From: "xeniarose" <xeniarose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/boot.initrd.systemd: /sysroot/run bind mount destroys systemd credentials
Date: Tue, 01 Jul 2025 05:00:49 +0000
Message-ID: <421388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421388
X-GitHub-Login: xeniarose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When using systemd-based initrd in a configuration where there are credentials available at initrd-time (ie for SMBIOS Type 11 credentials, `dmi_sysfs` is loaded), the credentials get permanently lost after the `switch_root` because `/sysroot/run` does not properly contain the credentials. This is due to the NixOS definition for the `/run` mount being bind mounted non-recursively
https://github.com/NixOS/nixpkgs/blob/b43c397f6c213918d6cfe6e3550abfe79b5d1c51/nixos/modules/system/boot/systemd/initrd.nix#L641-L653

systemd defaults to recursively mounting `/run` in `switch-root.c` (except for when a "soft reboot" is being performed) (see [here](https://github.com/systemd/systemd/blob/821b4531702b28cd1c03616b7b4eadbdb73d2a05/src/shared/switch-root.c#L38-L40) and [here](https://github.com/systemd/systemd/blob/821b4531702b28cd1c03616b7b4eadbdb73d2a05/src/core/main.c#L2035))

### Steps to reproduce

This issue was previously encountered here: https://github.com/systemd/systemd/issues/37391 (check the original edit of the issue)

Relevant NixOS configuration

```
boot.initrd.systemd.enable = true;
boot.initrd.availableKernelModules = ["dmi_sysfs"];
```

- Boot a VM with [credentials passed in via SMBIOS strings](https://systemd.io/CREDENTIALS/#inheritance-from-container-managers-hypervisors-kernel-command-line-or-the-uefi-boot-environment) with kernel command line `rd.rescue SYSTEMD_SULOGIN_FORCE=1` and run `systemd-creds --system` to confirm the credentials are present
- Boot the VM with the same credentials passed into regular userspace. Now `systemd-creds --system` reports no credentials

### Expected behaviour

NixOS should recursively bind /run in the initrd (`Options=rbind`)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'm running a monkeypatch that consists of passing in a drop-in unit for `sysroot-run.mount` as a systemd credential with the contents

```
[Mount]
Options=rbind
```

This appears to completely solve the above problem, but i'm not sure if there are any unexpected side effects to changing the `/run` mount to recursive that are not expected by NixOS. In any case, my opinion is recursive mount should become the default behavior in order to match systemd.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.20250626.a676066`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/b8xml9ndgk99icxamj0nskw5wm9vz9r8-lix-2.92.2/share`
 - nixpkgs: `/nix/store/i56fkj8igf4wdvm6dglcj3lzi2j1r7pq-source`



### Notify maintainers

@r-vdp 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421388
