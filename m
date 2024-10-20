From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: new xen option fails to work
Date: Sun, 20 Oct 2024 16:37:44 +0000
Message-ID: <350051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350051
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`virtualisation.xen.enable = true` does not enable xen. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `virtualisation.xen.enable = true;` to the config
2. reboot


### Expected behavior

`xl list` or `xl info` (or any other `xl` command) should work, no errors should show in the boot log

### Screenshots

### Additional context

`xl info` returns
```
xencall: error: Could not obtain handle on privileged command interface: No such file or directory
libxl: error: libxl.c:102:libxl_ctx_alloc: cannot open libxc handle: No such file or directory
cannot init xl context
```

Boot log shows:
```
systemd-modules-load[128]: Failed to insert module 'xenfs': No such device
[..]
xen-qemu-dom0-disk-backend.service: Service has more than one ExecStart= setting, which is only allowed for Type=oneshot services. Refusing.
[..]
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to insert module 'xen_gntdev': No such device
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to insert module 'xen_gntalloc': No such device
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to insert module 'xen_blkback': No such device
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to insert module 'xen_netback': No such device
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to insert module 'xen_pciback': No such device
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to find module 'evtchn'
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to find module 'gntdev'
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to find module 'netbk'
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to find module 'blkbk'
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to find module 'xen-scsibk'
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to find module 'usbbk'
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to find module 'pciback'
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to insert module 'xen_acpi_processor': No such device
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to find module 'blktap2'
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to insert module 'xen_wdt': No such device
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to insert module 'xen_acpi_processor': No such device
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to insert module 'xen_privcmd': No such device
Okt 20 17:38:54 framework kernel: Rounding down aligned max_sectors from 4294967295 to 4294967288
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to insert module 'xen_scsiback': No such device
Okt 20 17:38:54 framework systemd-modules-load[1273]: Failed to insert module 'xenfs': No such device
```
My config includes `lanzaboote`, `zfs` and `impermanence`configs. My kernel is the `pkgs.linuxPackages` one. My `kernelParams` are ` [ "boot.shell_on_fail" "mem_sleep_default=deep" "nvme.noacpi=1" ];`

`/proc/xen` does not exist.

Should I have done something different? Is there a specific kernel I should have used?

### Notify maintainers

@NixOS/xen-project 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.11 (Vicuna), 24.11.20241020.c351235`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(wogan): `""`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/b1r7mk0hgd88fdspwwj97rsa8ppqj7ci-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350051
