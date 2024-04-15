From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: already exists nixos-install failed.
Date: Mon, 15 Apr 2024 01:06:35 +0000
Message-ID: <304138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304138
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm getting a failure on nixos-install about files:
```
error: creating file '$TARGET/nix/store/pxh0r5wnyqqzbzs1s0v6n4fn6n7yiwcr-linux-headers-6.7/include/linux/netfilter/xt_connmark.h': File exists
error: creating file '$TARGET/nix/store/7fg8kg0rlyj7f6ljq65nanlj5v73wqwq-linux-headers-static-6.7/include/linux/netfilter/xt_connmark.h': File exists
error: creating file '$TARGET/nix/store/vkl98r84frldi4316628f6k1p01igxzd-linux-pam-1.6.0-man/share/man/man8/pam.8.gz': File exists
error: creating file '$TARGET/nix/store/jpzciis86nx7r68pa91d4mrldijpx97p-systemd-255.4-man/share/man/man3/sd_bus_error_map.3.gz': File exists
error: creating symlink from '$TARGET/nix/store/s7jj9xhqrzgsjwi9y5dxivgrlj6xgjwy-ncurses-6.4/share/terminfo/2/2621a' to '../h/hp2621': File exists
error: creating file '$TARGET/nix/store/h603hnhpxm0z1gc2rgwp72bd8z3im8sh-iptables-1.8.10/lib/xtables/libip6t_hl.so': File exists
error: creating file '$TARGET/nix/store/sy2icpryvv170lq9mid9h7c37lb0kx92-linux-firmware-20240312-xz/lib/firmware/radeon/bonaire_ce.bin.xz': File exists
error: creating file '$TARGET/nix/store/gc7z78lr72dsry1wbnw3fc6wvrvw7inz-linux-6.9-rc2/lib/modules/6.9.0-rc2/kernel/net/netfilter/xt_dscp.ko.xz': File exists
error: creating directory '$TARGET/nix/store/wfqz6vq7lwimqxy6v5sp21vglfyr3jyf-perl-5.38.2/lib/perl5/5.38.2/pod': File exists
```
which causes the final build failed.
```bash
[nix-shell:/]# nixos-install --system /nix/store/0c6ghy1l5zq5srfprlisrkha6imkpm85-nixos-system-box-24-24.05 --root /etc/nixos/tmp
these 785 paths will be fetched (0.00 MiB download, 3872.49 MiB unpacked):
 ...
  /nix/store/mxvqrp4jj6zklxc1i32ra8iapnzynyzc-zstd-1.5.5
  /nix/store/xj091kd22h3zg5dbpfnafnkj8j2skgjh-zstd-1.5.5-bin
  /nix/store/ciy2mj6zzs3si3309rdqsmb3awqs6nnk-zxing-cpp-2.2.1
....
error: creating file '/etc/nixos/tmp/nix/store/vkl98r84frldi4316628f6k1p01igxzd-linux-pam-1.6.0-man/share/man/man8/pam.8.gz': File exists
copying path '/nix/store/gc7z78lr72dsry1wbnw3fc6wvrvw7inz-linux-6.9-rc2' to 'local'...
copying path '/nix/store/sy2icpryvv170lq9mid9h7c37lb0kx92-linux-firmware-20240312-xz' to 'local'...
copying path '/nix/store/vkl98r84frldi4316628f6k1p01igxzd-linux-pam-1.6.0-man' to 'local'...
copying path '/nix/store/jpzciis86nx7r68pa91d4mrldijpx97p-systemd-255.4-man' to 'local'...
...
error: creating file '/etc/nixos/tmp/nix/store/jpzciis86nx7r68pa91d4mrldijpx97p-systemd-255.4-man/share/man/man3/sd_bus_error_map.3.gz': File exists
copying path '/nix/store/n77ysc0vzx107g8kgr382l5zx3n8y4m8-gnutar-1.35' to 'local'...
...
copying path '/nix/store/vkl98r84frldi4316628f6k1p01igxzd-linux-pam-1.6.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/4rdpzzfssknp4k4cn59wc7xcdiyv9j53-linux-pam-1.6.0' to 'local'...
...
error: build of '/nix/store/0c6ghy1l5zq5srfprlisrkha6imkpm85-nixos-system-box-24-24.05' failed
```
### Steps To Reproduce
I'm running a very standard off the shelf flake that builds a `lib.nixosSystem` and I'm getting the `config.system.build.toplevel` of that system.
Steps to reproduce the behavior:
1. run: [nix-shell:/]# nixos-install --system << SYSTEM >> --root <<SOME_FOLDER>>
2. expect to succeed,
3. get failed because of duplicate files

### Expected behavior
Should succeed installing

### Additional context
```bash
nix-store --query --referrers-closure /nix/store/vkl98r84frldi4316628f6k1p01igxzd-linux-pam-1.6.0-man
/nix/store/vkl98r84frldi4316628f6k1p01igxzd-linux-pam-1.6.0-man
/nix/store/5j5mg6s6n08zc0cqhkskzg29cwc6n56y-system-path
/nix/store/nf9n93k0qwp3hc0s7aqb6h0kya6f7anm-dbus-1
/nix/store/gwzvxsm597fivmk1rcv4zaq7l9mic7hv-X-Restart-Triggers-polkit
/nix/store/b3g1855xkd426ijwmv8qlvqdiv22g093-unit-polkit.service
/nix/store/m9r1h55fnvbq2vvp9cxw1qc39q7hb2wq-X-Restart-Triggers-dbus
/nix/store/sq4w42j247ll9q7jcgya7d6d6yn2g8cf-unit-dbus.service
/nix/store/sniryca75i523ngxfxsl93sgg9isyv0y-system-units
/nix/store/6mqfysm9yys11d60zi82ah62829mvy01-unit-dbus.service
/nix/store/ylgw9brc9ngwljwcnh2bikxg92cq4skq-user-units
/nix/store/xrmyqxwykxb9w9q873j4njjmcy1bkyp5-etc
/nix/store/0c6ghy1l5zq5srfprlisrkha6imkpm85-nixos-system-box-24-24.05


nix why-depends --all .#packages.box /nix/store/jpzciis86nx7r68pa91d4mrldijpx97p-systemd-255.4-man

/nix/store/2q55vqan5p5j6zs8wxyabcf2wzqlq4s9-nixos-system-box-24-24.05
├───/nix/store/5j5mg6s6n08zc0cqhkskzg29cwc6n56y-system-path 
│   └───/nix/store/jpzciis86nx7r68pa91d4mrldijpx97p-systemd-255.4-man 
└───/nix/store/rqyd1x6rxvl0fgmpcazjzpymcyh5wy6a-etc 
     ├───/nix/store/5j5mg6s6n08zc0cqhkskzg29cwc6n56y-system-path 
    ├───/nix/store/nf9n93k0qwp3hc0s7aqb6h0kya6f7anm-dbus-1 
    │    └───/nix/store/5j5mg6s6n08zc0cqhkskzg29cwc6n56y-system-path 
    ├───/nix/store/sniryca75i523ngxfxsl93sgg9isyv0y-system-units 
    │   ├───/nix/store/b3g1855xkd426ijwmv8qlvqdiv22g093-unit-polkit.service 
    │   │   └───/nix/store/gwzvxsm597fivmk1rcv4zaq7l9mic7hv-X-Restart-Triggers-polkit 
    │   │        └───/nix/store/5j5mg6s6n08zc0cqhkskzg29cwc6n56y-system-path 
    │   └───/nix/store/sq4w42j247ll9q7jcgya7d6d6yn2g8cf-unit-dbus.service 
    │       └───/nix/store/m9r1h55fnvbq2vvp9cxw1qc39q7hb2wq-X-Restart-Triggers-dbus 
    │            └───/nix/store/nf9n93k0qwp3hc0s7aqb6h0kya6f7anm-dbus-1 
    └───/nix/store/ylgw9brc9ngwljwcnh2bikxg92cq4skq-user-units 
        └───/nix/store/6mqfysm9yys11d60zi82ah62829mvy01-unit-dbus.service 
             └───/nix/store/m9r1h55fnvbq2vvp9cxw1qc39q7hb2wq-X-Restart-Triggers-dbus 

```
Ideally I would set a config to not build man pages honestly because I don't have time to read them anyways. But there isn't an option to not build man pages across all derivations. (yet ™)
### Metadata
```console
[nix-shell:/etc/nixos]# nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/42y5mir9p3qvqrl29n6z3669fflcd8hh-nix-info
copying path '/nix/store/42y5mir9p3qvqrl29n6z3669fflcd8hh-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.22-linuxkit`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.20.4`
 - channels(root): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
## Issue fix
seems that if I copy the result with `nix copy` to a different machine, this goes away.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304138
