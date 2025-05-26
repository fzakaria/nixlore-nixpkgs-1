From: "SoftEng-Islam" <SoftEng-Islam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_zen.rtl8188eus-aircrack
Date: Mon, 26 May 2025 05:14:07 +0000
Message-ID: <411013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411013
X-GitHub-Login: SoftEng-Islam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

# Build failure with Linux kernel 6.14.5 (Zen) — "-Wno-sometimes-uninitialized" unrecognized

### Environment
- OS: NixOS 25.05 (Warbler)
- Kernel: Linux 6.14.5-zen1
- Architecture: x86-64
- Driver version: aircrack-ng/rtl8188eus@6146193
- Nix flake with Nixpkgs integration    

### What Happened
Trying to build `rtl8188eus-aircrack` using `linuxPackages_zen` in NixOS, I hit the following error:

```bash
cc1: note: unrecognized command-line option '-Wno-sometimes-uninitialized'
make: *** [Makefile:2065: modules] Error 2
```

### Suggestion
Looks like the driver Makefile uses `-Wno-sometimes-uninitialized`, which newer GCC versions no longer recognize. This causes the build to fail.

Can the Makefile be updated to drop or conditionally disable this flag?

### gcc version 
```bash
gcc --version
gcc (GCC) 14.2.1 20250322
Copyright (C) 2024 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
```

## RTL8188EUS.nix
```nix
{ config, pkgs, ... }:

{
  # Blacklist conflicting drivers
  boot.blacklistedKernelModules = [ "rtl8xxxu" "r8188eu" ];

  # Install the patched rtl8188eus driver (supports monitor mode)
  boot.extraModulePackages = with config.boot.kernelPackages;
    [ rtl8188eus-aircrack ];

  boot.kernelModules = [ "8188eu" ];

  # Optional: Disable power saving for better WiFi stability
  boot.kernelParams = [ "rtl8188eus.ips_mode=0" ];

  # Optional: Enable Aircrack-NG tools
  environment.systemPackages = with pkgs;
    [ linuxKernel.packages.linux_zen.rtl8188eus-aircrack ];

}

```


### Relevant log output

```console
$ sudo nixos-rebuild switch --flake .#nixos
building the system configuration...
...
error: builder for '/nix/store/5hl0h92jmlspsyli71d2libgh6disz5s-rtl8188eus-aircrack-6.14.5-unstable-2024-09-18.drv' failed with exit code 2;
       last 25 log lines:
       > os_dep/linux/rtw_proc.c:2665:5: warning: no previous prototype for 'proc_get_mac_addr' []
       >  2665 | int proc_get_mac_addr(struct seq_file *m, void *v)
       >       |     ^~~~~~~~~~~~~~~~~
       > os_dep/linux/rtw_proc.c:3044:9: warning: no previous prototype for 'proc_set_dynamic_agg_enable' []
       >  3044 | ssize_t proc_set_dynamic_agg_enable(struct file *file, const char __user *buffer, size_t count, loff_t *pos, void *data)
       >       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~
       > os_dep/linux/rtw_proc.c:3801:5: warning: no previous prototype for 'proc_get_phydm_cmd' []
       >  3801 | int proc_get_phydm_cmd(struct seq_file *m, void *v)
       >       |     ^~~~~~~~~~~~~~~~~~
       > os_dep/linux/rtw_proc.c:3828:9: warning: no previous prototype for 'proc_set_phydm_cmd' []
       >  3828 | ssize_t proc_set_phydm_cmd(struct file *file, const char __user *buffer, size_t count, loff_t *pos, void *data)
       >       |         ^~~~~~~~~~~~~~~~~~
       > os_dep/linux/rtw_proc.c:3950:24: warning: no previous prototype for 'rtw_odm_proc_init' []
       >  3950 | struct proc_dir_entry *rtw_odm_proc_init(struct net_device *dev)
       >       |                        ^~~~~~~~~~~~~~~~~
       > os_dep/linux/rtw_proc.c:3993:6: warning: no previous prototype for 'rtw_odm_proc_deinit' []
       >  3993 | void rtw_odm_proc_deinit(_adapter       *adapter)
       >       |      ^~~~~~~~~~~~~~~~~~~
       > cc1: note: unrecognized command-line option '-Wno-sometimes-uninitialized' may have been intended to silence earlier diagnostics
       > make[3]: *** [/nix/store/8hlz12dpqlcjxlvhmwc76msy7gfc7cvh-linux-zen-6.14.5-dev/lib/modules/6.14.5-zen1/source/Makefile:1995: .] Error 2
       > make[2]: *** [/nix/store/8hlz12dpqlcjxlvhmwc76msy7gfc7cvh-linux-zen-6.14.5-dev/lib/modules/6.14.5-zen1/source/Makefile:251: __sub-make] Error 2
       > make[2]: Leaving directory '/build/source'
       > make[1]: *** [/nix/store/8hlz12dpqlcjxlvhmwc76msy7gfc7cvh-linux-zen-6.14.5-dev/lib/modules/6.14.5-zen1/source/Makefile:251: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/8hlz12dpqlcjxlvhmwc76msy7gfc7cvh-linux-zen-6.14.5-dev/lib/modules/6.14.5-zen1/build'
       > make: *** [Makefile:2065: modules] Error 2
       For full logs, run:
         nix log /nix/store/5hl0h92jmlspsyli71d2libgh6disz5s-rtl8188eus-aircrack-6.14.5-unstable-2024-09-18.drv
error: 1 dependencies of derivation '/nix/store/5wphphfrvsamma2r0wsihbmzxd435hqi-system-path.drv' failed to build
error (ignored): error: cannot unlink "/tmp/nix-build-linux-zen-6.14.5.drv-0/build": Directory not empty
error: 1 dependencies of derivation '/nix/store/4q6i1znxhkmmi7n035r69h11mx0s11r2-nixos-system-nixos-25.05.20250505.3730d8a.drv' failed to build
```

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5-zen1, NixOS, 25.05 (Warbler), 25.05.20250505.3730d8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/9rc9abg9f664bjfhzfp4cb8mrwh7b5y4-source`

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411013
