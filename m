From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to load config file /etc/lvm/lvm.conf
Date: Mon, 03 Jun 2024 20:36:15 +0000
Message-ID: <317018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317018
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`thin-provisioning-tools` no longer has required symlinks after this commit https://github.com/NixOS/nixpkgs/commit/acca103f2b91222824eb94c245c34264034578f4 provisioning-tools-0.9.0/bin/ and my system fails to boot with ```Failed to load config file /etc/lvm/lvm.conf ```. After rebooting into previous generation here is what I see
```console
> cat   /nix/var/nix/profiles/system-715-link/etc/lvm/lvm.conf

global/thin_check_executable = /nix/store/2mxdvadbc6w1523y1w77ya9mbkrfksdq-thin-provisioning-tools-1.0.12/bin/thin_check
global/thin_dump_executable = /nix/store/2mxdvadbc6w1523y1w77ya9mbkrfksdq-thin-provisioning-tools-1.0.12/bin/thin_dump
global/thin_repair_executable = /nix/store/2mxdvadbc6w1523y1w77ya9mbkrfksdq-thin-provisioning-tools-1.0.12/bin/thin_repair
global/cache_check_executable = /nix/store/2mxdvadbc6w1523y1w77ya9mbkrfksdq-thin-provisioning-tools-1.0.12/bin/cache_check
global/cache_dump_executable = /nix/store/2mxdvadbc6w1523y1w77ya9mbkrfksdq-thin-provisioning-tools-1.0.12/bin/cache_dump
global/cache_repair_executable = /nix/store/2mxdvadbc6w1523y1w77ya9mbkrfksdq-thin-provisioning-tools-1.0.12/bin/cache_repair
config {}%

> cat       /nix/var/nix/profiles/system-714-link/etc/lvm/lvm.conf

global/thin_check_executable = /nix/store/2j6pdigmp4rw3mkvflkjcshnx2lsjc9h-thin-provisioning-tools-0.9.0/bin/thin_check
global/thin_dump_executable = /nix/store/2j6pdigmp4rw3mkvflkjcshnx2lsjc9h-thin-provisioning-tools-0.9.0/bin/thin_dump
global/thin_repair_executable = /nix/store/2j6pdigmp4rw3mkvflkjcshnx2lsjc9h-thin-provisioning-tools-0.9.0/bin/thin_repair
global/cache_check_executable = /nix/store/2j6pdigmp4rw3mkvflkjcshnx2lsjc9h-thin-provisioning-tools-0.9.0/bin/cache_check
global/cache_dump_executable = /nix/store/2j6pdigmp4rw3mkvflkjcshnx2lsjc9h-thin-provisioning-tools-0.9.0/bin/cache_dump
global/cache_repair_executable = /nix/store/2j6pdigmp4rw3mkvflkjcshnx2lsjc9h-thin-provisioning-tools-0.9.0/bin/cache_repair
config {}%                        

> ls /nix/store/2mxdvadbc6w1523y1w77ya9mbkrfksdq-thin-provisioning-tools-1.0.12/bin/thin_check
ls: cannot access '/nix/store/2mxdvadbc6w1523y1w77ya9mbkrfksdq-thin-provisioning-tools-1.0.12/bin/thin_check': No such file or directory

> ls -al /nix/store/2mxdvadbc6w1523y1w77ya9mbkrfksdq-thin-provisioning-tools-1.0.12/bin
total 3704
dr-xr-xr-x 2 root root    4096 Jan  1  1970 .
dr-xr-xr-x 3 root root    4096 Jan  1  1970 ..
-r-xr-xr-x 2 root root 3782288 Jan  1  1970 pdata_tools

> ls -al /nix/store/2j6pdigmp4rw3mkvflkjcshnx2lsjc9h-thin-provisioning-tools-0.9.0/bin/
total 1572
dr-xr-xr-x   2 root root    4096 Jan  1  1970 .
dr-xr-xr-x   4 root root    4096 Jan  1  1970 ..
lrwxrwxrwx 248 root root      11 Jan  1  1970 cache_check -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 cache_dump -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 cache_metadata_size -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 cache_repair -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 cache_restore -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 cache_writeback -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 era_check -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 era_dump -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 era_invalidate -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 era_restore -> pdata_tools
-r-xr-xr-x   2 root root 1598304 Jan  1  1970 pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 thin_check -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 thin_delta -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 thin_dump -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 thin_ls -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 thin_metadata_size -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 thin_repair -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 thin_restore -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 thin_rmap -> pdata_tools
lrwxrwxrwx 248 root root      11 Jan  1  1970 thin_trim -> pdata_tools
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a system with lvm and thin provisioning tools 
2. Update to current `nixos-unstable` branch
3. Reboot
4. Observe ```Failed to load config file /etc/lvm/lvm.conf ```


### Expected behavior
Machine boots up

### Screenshots
 ![msg1429364-445009](https://github.com/NixOS/nixpkgs/assets/6060545/afc15b56-145a-4572-a0d6-d2094ad9d193)

### Notify maintainers
There are no maintainers listed, so I'll ping last 4 committers
@ajs124 @baloo @Profpatsch @SuperSandro2000 
 
### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 24.11 (Vicuña), 24.11.20240525.539e326`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(a): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/a/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317018
