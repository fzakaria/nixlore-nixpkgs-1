From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.kexec on aarch64-linux
Date: Wed, 09 Jul 2025 22:33:21 +0000
Message-ID: <423907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423907
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

25.05 and master

### Steps to reproduce

nix build -L .#legacyPackages.aarch64-linux.nixosTests.kexec

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
vm-test-run-kexec> node1: (finished: waiting for unit multi-user.target, in 195.67 seconds)
vm-test-run-kexec> node1: must succeed: kexec --load /run/current-system/kernel --initrd /run/current-system/initrd --command-line "$(</proc/cmdline)"
vm-test-run-kexec> node1 # [  193.840885] dhcpcd[791]: eth0: adding address fec0::5054:ff:fe12:3456/64
vm-test-run-kexec> node1 # [  193.922509] dhcpcd[791]: eth0: adding route to fec0::/64
vm-test-run-kexec> node1 # [  193.941236] dhcpcd[791]: eth0: adding default route via fe80::2
vm-test-run-kexec> node1 # [  194.645114] dhcpcd[791]: eth0: rebinding lease of 10.0.2.15
vm-test-run-kexec> node1 # [  194.773195] dhcpcd[791]: eth0: leased 10.0.2.15 for 86400 seconds
vm-test-run-kexec> node1 # [  197.427977] systemd-logind[678]: Watching system buttons on /dev/input/event2 (gpio-keys)
vm-test-run-kexec> node1 # [  205.222960] mousedev: PS/2 mouse device common for all mice
vm-test-run-kexec> node1 # [  207.151133] systemd-logind[678]: Watching system buttons on /dev/input/event0 (QEMU QEMU USB Keyboard)
vm-test-run-kexec> node1 # [  221.930629] Unable to handle kernel paging request at virtual address ffffffffc0000000
vm-test-run-kexec> node1 # [  221.931868] Mem abort info:
vm-test-run-kexec> node1 # [  221.932315]   ESR = 0x0000000096000006
vm-test-run-kexec> node1 # [  221.932863]   EC = 0x25: DABT (current EL), IL = 32 bits
vm-test-run-kexec> node1 # [  221.933500]   SET = 0, FnV = 0
vm-test-run-kexec> node1 # [  221.933947]   EA = 0, S1PTW = 0
vm-test-run-kexec> node1 # [  221.934743]   FSC = 0x06: level 2 translation fault
vm-test-run-kexec> node1 # [  221.935390] Data abort info:
vm-test-run-kexec> node1 # [  221.935817]   ISV = 0, ISS = 0x00000006, ISS2 = 0x00000000
vm-test-run-kexec> node1 # [  221.936494]   CM = 0, WnR = 0, TnD = 0, TagAccess = 0
vm-test-run-kexec> node1 # [  221.937089]   GCS = 0, Overlay = 0, DirtyBit = 0, Xs = 0
vm-test-run-kexec> node1 # [  221.937819] swapper pgtable: 4k pages, 52-bit VAs, pgdp=00000000433b6000
vm-test-run-kexec> node1 # [  221.938790] [ffffffffc0000000] pgd=1000000043f98003, p4d=0000000043e94003, pud=0000000043e95003, pmd=0000000000000000
vm-test-run-kexec> node1 # [  221.941278] Internal error: Oops: 0000000096000006 [#1] SMP
vm-test-run-kexec> node1 # [  221.942121] Modules linked in: joydev mousedev cfg80211 rfkill 8021q garp mrp uio_pdrv_genirq uio xt_conntrack nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 ip6t_rpfilter ipt_rpfilter xt_pkttype xt_LOG nf_log_syslog xt_tcpudp nft_compat nf_tables libcrc32c sch_fq_codel fuse tap macvlan bridge stp llc nfnetlink qemu_fw_cfg ip_tables x_tables overlay virtio_gpu virtio_dma_buf dm_mod dax
vm-test-run-kexec> node1 # [  221.947709] CPU: 0 UID: 0 PID: 884 Comm: kexec Not tainted 6.12.36 #1-NixOS
vm-test-run-kexec> node1 # [  221.948670] Hardware name: linux,dummy-virt (DT)
vm-test-run-kexec> node1 # [  221.949546] pstate: 81402005 (Nzcv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
vm-test-run-kexec> node1 # [  221.950338] pc : trans_pgd_create_copy+0x1e8/0x7a0
vm-test-run-kexec> node1 # [  221.951719] lr : trans_pgd_create_copy+0x34/0x7a0
vm-test-run-kexec> node1 # [  221.952331] sp : ffff800080dabc60
vm-test-run-kexec> node1 # [  221.952804] x29: ffff800080dabc60 x28: fff00000de5f8000 x27: fff00000ffdff000
vm-test-run-kexec> node1 # [  221.953825] x26: fff0008000000000 x25: ffff9de6c3bb6000 x24: ffff9de6c3bb6000
vm-test-run-kexec> node1 # [  221.954729] x23: 0040000000000001 x22: ffffffffc0000000 x21: fff00000de5f8000
vm-test-run-kexec> node1 # [  221.955658] x20: fff1000000000000 x19: fff0000000000000 x18: 0000000000000000
vm-test-run-kexec> node1 # [  221.956568] x17: 0000000000000000 x16: 0000000000000000 x15: 726174732d647274
vm-test-run-kexec> node1 # [  221.957467] x14: 696e692c78756e69 x13: 00636578656b2d6d x12: 0000000000000000
vm-test-run-kexec> node1 # [  221.958369] x11: 0000000000000000 x10: 0000000000000000 x9 : ffff800000000000
vm-test-run-kexec> node1 # [  221.959336] x8 : fff00000de5f9000 x7 : 0040000000000041 x6 : 000000000000003f
vm-test-run-kexec> node1 # [  221.960247] x5 : 0000000000000040 x4 : fff0008000000000 x3 : 000000013fdff000
vm-test-run-kexec> node1 # [  221.961152] x2 : ffff7fffffffffff x1 : fff0ffffffffffff x0 : 180000013fdfe003
vm-test-run-kexec> node1 # [  221.962200] Call trace:
vm-test-run-kexec> node1 # [  221.962597]  trans_pgd_create_copy+0x1e8/0x7a0
vm-test-run-kexec> node1 # [  221.963235]  machine_kexec_post_load+0x94/0x348
vm-test-run-kexec> node1 # [  221.963808]  __arm64_sys_kexec_file_load+0x40c/0x530
vm-test-run-kexec> node1 # [  221.964417]  invoke_syscall+0x50/0x160
vm-test-run-kexec> node1 # [  221.964933]  el0_svc_common.constprop.0+0x48/0x130
vm-test-run-kexec> node1 # [  221.965531]  do_el0_svc+0x24/0x50
vm-test-run-kexec> node1 # [  221.966011]  el0_svc+0x110/0x178
vm-test-run-kexec> node1 # [  221.966504]  el0t_64_sync_handler+0x140/0x150
vm-test-run-kexec> node1 # [  221.967075]  el0t_64_sync+0x190/0x198
vm-test-run-kexec> node1 # [  221.973293] Code: b24c2c00 8b160c16 17ffffb9 b40007e0 (f94002c0)
vm-test-run-kexec> node1 # [  221.978757] ---[ end trace 0000000000000000 ]---
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.88, NixOS, 24.11 (Vicuna), 24.11.20250427.26245db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.9`
 - nixpkgs: `/nix/store/acmpqcz4y7dzn34qnn4h097zm97q7sm8-source`

### Notify maintainers

@flokli @Lassulus

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423907
