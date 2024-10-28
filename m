From: "jayay" <jayay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Linux kernel on riscv64
Date: Mon, 28 Oct 2024 05:16:51 +0000
Message-ID: <351811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351811
X-GitHub-Login: jayay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. Get a StarFive VisionFive 2
2. Install NixOS on an SD-Card
3. Rebuild the whole system using `nixos-rebuild boot`

### Build log
```
...
  AR      built-in.a
  AR      vmlinux.a
  LD      vmlinux.o
/nix/store/nv091px0zlim9iysqrg6hsg06509kg69-binutils-2.43.1/bin/ld: fs/proc/base.o: invalid string offset 139784 >= 139700 for section `.strtab'
/nix/store/nv091px0zlim9iysqrg6hsg06509kg69-binutils-2.43.1/bin/ld: final link failed
make[2]: *** [../scripts/Makefile.vmlinux_o:62: vmlinux.o] Error 1
make[1]: *** [/build/linux-6.11.4/Makefile:1138: vmlinux_o] Error 2
make: *** [../Makefile:224: __sub-make] Error 2
error: builder for '/nix/store/62n7r206nh0a6vfpw76l8b04d5bjnl37-linux-6.11.4.drv' failed with exit code 2
...
```
### Additional context

I did set `boot.kernelPackages = pkgs.linuxPackages_latest;` but it happens as well with the default kernel. I am on NixOS unstable. I am not cross-compiling, but building on the device.

### Notify maintainers

@ericson2314
@K900

### Metadata
```
 - system: `"riscv64-linux"`
 - host os: `Linux 6.11.3, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351811
