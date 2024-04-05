From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sof-firmware-2024.03
Date: Fri, 05 Apr 2024 04:33:58 +0000
Message-ID: <301722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301722
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

I have this issue with current nixpkgs/master

### Build log

```
error: builder for '/nix/store/3jn4f2nq1m7cxf6ihbd6d7qmw4b0rbq4-sof-firmware-2024.03-xz.drv' failed with exit code 1;
       last 10 log lines:
       > '/nix/store/0mn93c59k1n77yymgss103jv6w169kv1-sof-firmware-2024.03-xz/lib/firmware/intel/sof-ipc4/tgl/sof-tgl.ri.xz' -> 'intel-signed/sof-tgl.ri.xz'
       > '/nix/store/0mn93c59k1n77yymgss103jv6w169kv1-sof-firmware-2024.03-xz/lib/firmware/intel/sof-ipc4/adl/community/sof-adl.ri.xz' -> '../../tgl/community/sof-tgl.ri.xz'
       > '/nix/store/0mn93c59k1n77yymgss103jv6w169kv1-sof-firmware-2024.03-xz/lib/firmware/intel/sof-ipc4/adl/sof-adl.ri.xz' -> 'intel-signed/sof-adl.ri.xz'
       > '/nix/store/0mn93c59k1n77yymgss103jv6w169kv1-sof-firmware-2024.03-xz/lib/firmware/intel/sof-ipc4/adl-n/community/sof-adl-n.ri.xz' -> '../../tgl/community/sof-tgl.ri.xz'
       > '/nix/store/0mn93c59k1n77yymgss103jv6w169kv1-sof-firmware-2024.03-xz/lib/firmware/intel/sof-ipc4/adl-n/sof-adl-n.ri.xz' -> 'intel-signed/sof-adl-n.ri.xz'
       > '/nix/store/0mn93c59k1n77yymgss103jv6w169kv1-sof-firmware-2024.03-xz/lib/firmware/intel/sof-ipc4/adl-s/community/sof-adl-s.ri.xz' -> '../../tgl-h/community/sof-tgl-h.ri.xz'
       > '/nix/store/0mn93c59k1n77yymgss103jv6w169kv1-sof-firmware-2024.03-xz/lib/firmware/intel/sof-ipc4/adl-s/sof-adl-s.ri.xz' -> 'intel-signed/sof-adl-s.ri.xz'
       > '/nix/store/0mn93c59k1n77yymgss103jv6w169kv1-sof-firmware-2024.03-xz/lib/firmware/intel/sof-ipc4/mtl/sof-mtl.ri.xz' -> 'intel-signed/sof-mtl.ri.xz'
       > Checking for broken symlinks:
       > /nix/store/0mn93c59k1n77yymgss103jv6w169kv1-sof-firmware-2024.03-xz/lib/firmware/intel/sof-ace-tplg
       For full logs, run 'nix log /nix/store/3jn4f2nq1m7cxf6ihbd6d7qmw4b0rbq4-sof-firmware-2024.03-xz.drv'.
error: 1 dependencies of derivation '/nix/store/9ml4iavmsgwn39w1ncz7yhrimr3pgq0g-firmware.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1dr4fi3cq4g5lsh3czrkqn3q9qpvcjcq-etc-modprobe.d-firmware.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wm0gb2mqwqxkq3jpkk8z16mrrckfs5s6-linux-6.8.4-modules-shrunk.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bkhmg8b3q6nia2wk690bl460v7ajvhb6-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/245vdqk47916nrc2qy2lsfccn5i06vvs-initrd-linux-6.8.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vypwxn1khmy0jm3jd0vzs9vg4zzg7sr6-boot.json.drv' failed to build
error: 4 dependencies of derivation '/nix/store/hcc2y1l267wrpmkh2f805m1828d2hjq5-nixos-system-nixos-24.05.20240405.f01fc7f.drv' failed to build

```

```console
spiage@nixos:~$ nix log /nix/store/3jn4f2nq1m7cxf6ihbd6d7qmw4b0rbq4-sof-firmware-2024.03-xz.drv | grep sof-ace-tplg -B 1
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/3jn4f2nq1m7cxf6ihbd6d7qmw4b0rbq4-sof-firmware-2024.03-xz.drv^*'
'/nix/store/0mn93c59k1n77yymgss103jv6w169kv1-sof-firmware-2024.03-xz/lib/firmware/intel/sof/sof-adl.ldc.xz' -> 'sof-tgl.ldc.xz'
'/nix/store/0mn93c59k1n77yymgss103jv6w169kv1-sof-firmware-2024.03-xz/lib/firmware/intel/sof-ace-tplg' -> 'sof-ipc4-tplg'
--
Checking for broken symlinks:
/nix/store/0mn93c59k1n77yymgss103jv6w169kv1-sof-firmware-2024.03-xz/lib/firmware/intel/sof-ace-tplg

```

### Notify maintainers

@lblasc @evenbrenden @hmenke

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
spiage@nixos:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.3, NixOS, 24.05 (Uakari), 24.05.20240405.12d313a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/r147yz9wpn7ir6w8wck3c1fcsn5pgir3-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301722
