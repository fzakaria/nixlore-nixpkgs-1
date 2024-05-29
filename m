From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration-ng fail to reload encrypted swap unit
Date: Wed, 29 May 2024 12:09:13 +0000
Message-ID: <315602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315602
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
<snip>
Installing Lanzaboote to "/efi"...
Collecting garbage...
Successfully installed Lanzaboote.
Error: Failed to load unit file /etc/systemd/system/mkswap-dev-disk-byx2dpartlabel-diskx2dnvmex2dencryptedSwap.service

Caused by:
    3:28 unknown character in \xHH form
warning: error(s) occurred while switching to the new configuration
```
```
> cat /etc/systemd/system/mkswap-dev-disk-byx2dpartlabel-diskx2dnvmex2dencryptedSwap.service
[Unit]
After=systemd-modules-load.service
Before=dev-mapper-dev\x2ddisk\x2dbyx2dpartlabel\x2ddiskx2dnvmex2dencryptedSwap.swap shutdown.target
Conflicts=shutdown.target
DefaultDependencies=false
Description=Initialisation of swap device /dev/disk/by-partlabel/disk-nvme-encryptedSwap
RequiresMountsFor=/dev/disk/by-partlabel

[Service]
Environment="DEVICE=/dev/disk/by-partlabel/disk-nvme-encryptedSwap"
Environment="LOCALE_ARCHIVE=/nix/store/fq9vg6rrcrmz07yh5p9ppla83msb9swc-glibc-locales-2.39-52/lib/locale/locale-archive"
Environment="PATH=/nix/store/96n916fc8kvkrj48dsmmqmdwk9c9r0lq-util-linux-2.40.1-bin/bin:/nix/store/fskqxhk5kx3wliw4lm2cp2ccbcx448z6-e2fsprogs-1.47.0-bin/bin:/nix/store/a58v2h6gccdf2f0mk84wq9qvv7hr6q4a-cryptsetup-2.7.1-bin/bin:/nix/store/php4qidg2bxzmm79vpri025bqi0fa889-coreutils-9.5/bin:/nix/store/jjcsr5gs4qanf7ln5c6wgcq4sn75a978-findutils-4.9.0/bin:/nix/store/28gpmx3z6ss3znd7fhmrzmvk3x5lnfbk-gnugrep-3.11/bin:/nix/store/5zjms21vpxlkbc0qyl5pmj2sidfmzmd7-gnused-4.9/bin:/nix/store/xjiifrz7ha6s29gp0p0j3w0155phxmia-systemd-255.6/bin:/nix/store/96n916fc8kvkrj48dsmmqmdwk9c9r0lq-util-linux-2.40.1-bin/sbin:/nix/store/fskqxhk5kx3wliw4lm2cp2ccbcx448z6-e2fsprogs-1.47.0-bin/sbin:/nix/store/a58v2h6gccdf2f0mk84wq9qvv7hr6q4a-cryptsetup-2.7.1-bin/sbin:/nix/store/php4qidg2bxzmm79vpri025bqi0fa889-coreutils-9.5/sbin:/nix/store/jjcsr5gs4qanf7ln5c6wgcq4sn75a978-findutils-4.9.0/sbin:/nix/store/28gpmx3z6ss3znd7fhmrzmvk3x5lnfbk-gnugrep-3.11/sbin:/nix/store/5zjms21vpxlkbc0qyl5pmj2sidfmzmd7-gnused-4.9/sbin:/nix/store/xjiifrz7ha6s29gp0p0j3w0155phxmia-systemd-255.6/sbin"
Environment="TZDIR=/nix/store/y6hmqbmbwq0rmx1fzix5c5jszla2pzmp-tzdata-2024a/share/zoneinfo"
X-RestartIfChanged=false
ExecStart=/nix/store/r0drgpi83cwma92bw1233xi2kg3f6qgy-unit-script-mkswap-dev-disk-byx2dpartlabel-diskx2dnvmex2dencryptedSwap-start/bin/mkswap-dev-disk-byx2dpartlabel-diskx2dnvmex2dencryptedSwap-start 
ExecStop=/nix/store/a58v2h6gccdf2f0mk84wq9qvv7hr6q4a-cryptsetup-2.7.1-bin/bin/cryptsetup luksClose dev-disk-byx2dpartlabel-diskx2dnvmex2dencryptedSwap
RemainAfterExit=true
Type=oneshot

[Install]
WantedBy=dev-mapper-dev\x2ddisk\x2dbyx2dpartlabel\x2ddiskx2dnvmex2dencryptedSwap.swap
```
```
> cat /nix/store/r0drgpi83cwma92bw1233xi2kg3f6qgy-unit-script-mkswap-dev-disk-byx2dpartlabel-diskx2dnvmex2
dencryptedSwap-start/bin/mkswap-dev-disk-byx2dpartlabel-diskx2dnvmex2dencryptedSwap-start
#!/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/bash
set -e

cryptsetup plainOpen -c aes-xts-plain64 -d /dev/urandom \
 /dev/disk/by-partlabel/disk-nvme-encryptedSwap dev-disk-byx2dpartlabel-diskx2dnvmex2dencryptedSwap
mkswap /dev/mapper/dev-disk-byx2dpartlabel-diskx2dnvmex2dencryptedSwap
```
### Steps To Reproduce
Steps to reproduce the behavior:
```
  system.switch.enableNg = true;
  system.switch.enable = lib.mkForce false;
```
```
doas nixos-rebuild switch --flake .#kaambl
```
### Expected behavior
Rebuild success

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@jmbaur

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 24.11 (Vicuña), 24.11.20240524.bfb7a88`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/y9ci3n3czm23yw0xdf4h9bbjdshb2ws6-z71lmgd0ydfnax1b13zbrls5idf1y7ak-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315602
