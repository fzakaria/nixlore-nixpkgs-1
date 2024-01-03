From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: drbd kernel driver build: Skipping BTF generation due to unavailability of vmlinux
Date: Wed, 03 Jan 2024 12:01:30 +0000
Message-ID: <278471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278471
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

During the build of drbd `9.2.7` out-of-tree kernel module these [BTF](https://www.kernel.org/doc/html/latest/bpf/btf.html) messages are reported. Is this a problem and if so how can vmlinux made available for the build?

```shell=bash
  BTF [M] /build/drbd-9.2.7/drbd/drbd-kernel-compat/handshake/handshake.ko
Skipping BTF generation for /build/drbd-9.2.7/drbd/drbd-kernel-compat/handshake/handshake.ko due to unavailability of vmlinux
  LD [M]  /build/drbd-9.2.7/drbd/drbd_transport_rdma.ko
  BTF [M] /build/drbd-9.2.7/drbd/drbd_transport_lb-tcp.ko
Skipping BTF generation for /build/drbd-9.2.7/drbd/drbd_transport_lb-tcp.ko due to unavailability of vmlinux
  BTF [M] /build/drbd-9.2.7/drbd/drbd.ko
Skipping BTF generation for /build/drbd-9.2.7/drbd/drbd.ko due to unavailability of vmlinux
  BTF [M] /build/drbd-9.2.7/drbd/drbd_transport_rdma.ko
Skipping BTF generation for /build/drbd-9.2.7/drbd/drbd_transport_rdma.ko due to unavailability of vmlinux
  LD [M]  /build/drbd-9.2.7/drbd/drbd_transport_tcp.ko
  BTF [M] /build/drbd-9.2.7/drbd/drbd_transport_tcp.ko
Skipping BTF generation for /build/drbd-9.2.7/drbd/drbd_transport_tcp.ko due to unavailability of vmlinux
```

### Steps to reproduce

1. clone and checkout https://github.com/birkb/nixpkgs/tree/drbd-kernel-module
2. `export NIXPKGS=/home/user/nixpkgs`
3. `nixos-rebuild -I nixpkgs=$NIXPKGS build`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.05 (Uakari), 24.05.git.fb297bf6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278471
