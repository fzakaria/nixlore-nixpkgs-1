From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: fix broken search suggestion in default config
Date: Tue, 18 Feb 2025 00:33:51 +0000
Message-ID: <378797.c2664281451@nixpkgs.nixlore.dev>
In-Reply-To: <378797@nixpkgs.nixlore.dev>
References: <378797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378797#issuecomment-2664281451
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Realistically nothing bad should happen due to this change, but on the other hand it should also be quite easy to test.

I assume I should probably run the installer tests using
```
nix-build nixos/tests/installer.nix
```
and maybe even look into one of the freshly installed VMs at the end of one of those test to see if the `configuration.nix` file has the expected change.

My problem is that lots of VM tests fail for me on this PR, its parent commit as well as current master.
The best I got was first time running those tests for this pr, which ended with

> error: build of '/nix/store/g6n66z7sm2hmdil6bv1sgija4wmbm0yr-vm-test-run-installer-switch-from-by-attr-to-flake.drv', '/nix/store/i0p12jqs9h3rzbgls4vzxq2an2s99dmk-vm-test-run-installer-switch-to-flake.drv', '/nix/store/s324v19wiar0440npy56p9gx5bxsgn5x-vm-test-run-installer-switch-to-by-attr.drv', '/nix/store/sy89a75m5dkyf0yyhfzka9gxbc512qgp-vm-test-run-installer-zfs-root.drv' failed

but every test run since then I have been looking at a long list of errors like

> error: build of '/nix/store/128hykyay7j1i04wmggkrmj1rkl232h5-vm-test-run-installer-zfs-root.drv', '/nix/store/2bhvcy9b7rmz9x58fpwk0diksabjcqss-vm-test-run-installer-btrfsSubvols.drv', '/nix/store/39vsqx9vk50xls1xisdqpdvcplb204lc-vm-test-run-installer-clevis-bcachefs-fallback.drv', '/nix/store/54jh416d5wsbj72nphszmkyik8kqwkzv-vm-test-run-installer-switch-to-flake.drv', '/nix/store/5zcsbnvxfn7f4zbsdfc6brfxn8sgcl2g-vm-test-run-installer-switch-to-by-attr.drv', '/nix/store/6kgaashfzxd1p26l389cnw8629x50z2b-vm-test-run-installer-separateBootZfs.drv', '/nix/store/8bcvyplzljqnwjg50s9wn87l60zl8b1p-vm-test-run-installer-simple.drv', '/nix/store/8f2zxa77vy8xg4m8a4c0ki625dwi70wz-vm-test-run-installer-separateBoot.drv', '/nix/store/93b4b862bb6gg49r1zfak8qydbbnksqw-vm-test-run-installer-bcachefs-simple.drv', '/nix/store/bzz3572lckvb6qxh66p5dclfmsl2b1dy-vm-test-run-installer-simpleSpecialised.drv', '/nix/store/c8k43bnrlapcsd224qi80if6z412p42j-vm-test-run-installer-simpleProvided.drv', '/nix/store/cbsdg2r1cdhwr5h0c0xxshq0m8ccpr2w-vm-test-run-installer-simpleUefiSystemdBoot.drv', '/nix/store/dm2kn5ldis7v79kz4lpqfkay9zyng9gm-vm-test-run-installer-clevis-luks.drv', '/nix/store/fgm7jalz6a7gdbm8m9aqsiy7ywnmm321-vm-test-run-installer-simpleLabels.drv', '/nix/store/fr2kd0ag0mfy4zgqnl885xpqaiqzm2p2-vm-test-run-installer-switch-from-by-attr-to-flake.drv', '/nix/store/gsh7hy09h6srl0p36227b2lngm4p05w5-vm-test-run-installer-swraid.drv', '/nix/store/h0mm0jjyjvn3jsc8k5g1kzxcn9f9dldf-vm-test-run-installer-bcachefs-encrypted.drv', '/nix/store/h4c9cpirac5r45z7y19i5y678ji55kn0-vm-test-run-installer-simpleUefiGrub.drv', '/nix/store/hjmyyxxv0fx7961zj8qqy0446wljca02-vm-test-run-installer-fullDiskEncryption.drv', '/nix/store/hv5hvvmss5casibf2dv4hh05xdqd04sj-vm-test-run-installer-clevis-zfs-parent-dataset-fallback.drv', '/nix/store/jq9bbm0sb97ahpsg5qr92bs20aq0vjk3-vm-test-run-installer-clevis-zfs-fallback.drv', '/nix/store/l9wlwnjclhnahdcax5jjdcd11kc48lyq-vm-test-run-installer-bcache.drv', '/nix/store/lzdglhv2az5vs22c4nx0812n10fgcml1-vm-test-run-installer-clevis-luks-fallback.drv', '/nix/store/mbzxdx92sx6iqvn63l731idxac1lf3pa-vm-test-run-installer-btrfsSubvolEscape.drv', '/nix/store/mj2a4paa5fjffw5l9blfimz4n7az4lw7-vm-test-run-installer-luksroot-format1.drv', '/nix/store/mpz2lzjwmi320jjd8p8ahjjpwjnr8zn8-vm-test-run-installer-simpleUefiGrubSpecialisation.drv', '/nix/store/mxx7fc7ny2jfhf1xaqaniwwc2wf63a8d-vm-test-run-installer-luksroot-format2.drv', '/nix/store/mzm4p10nly22s97wixksp2rz6jxjn7fn-vm-test-run-installer-btrfsSimple.drv', '/nix/store/nla80by8kz8b4qcaw0iqxrxgjyl6v141-vm-test-run-installer-clevis-bcachefs.drv', '/nix/store/qws27sy8p4bfn33a1758jkzmka98iwf3-vm-test-run-installer-encryptedFSWithKeyfile.drv', '/nix/store/r3s7w51vijfvhqyxgv0pnrx05m9dka38-vm-test-run-installer-luksroot-format1.drv', '/nix/store/rjs3h32xingiycnp3ya6bi25p1zr9ba4-vm-test-run-installer-clevis-zfs.drv', '/nix/store/vd42k6l656i3akvhlskhcfddmgbsqc52-vm-test-run-installer-lvm.drv', '/nix/store/w1dzq59wjxv207qha600ld4vphq7p09j-vm-test-run-installer-separateBootFat.drv', '/nix/store/wn4q1cywkss147617y2hk5bpm2nk7zm6-vm-test-run-installer-btrfsSubvolDefault.drv', '/nix/store/xakmmigyvqrjlnknd0g6nn0jx06dmddx-vm-test-run-installer-clevis-zfs-parent-dataset.drv', '/nix/store/z840gmqvq94blxgkydj8i1lh6wwd6zr6-vm-test-run-installer-bcachefs-multi.drv' failed

I don't know what's going wrong here, or what the cause might even be.
