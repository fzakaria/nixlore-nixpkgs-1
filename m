From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel panic when boot.initrd.compressorArgs = [ "-9" ]; for "lz4" compressor
Date: Tue, 24 Oct 2023 19:49:27 +0000
Message-ID: <263215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263215
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When setting `boot.initrd.compressorArgs = [ "-9" ];` and running `nixos-rebuild ...`, the next boot kernel panics with "invalid magic at start of compressed". This only happens when setting a compressorArgs, removing/commenting the line, and rebuilding boots fine.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add following to `configuration.nix`:
```nix
boot.initrd.compressor = "lz4";
boot.initrd.compressorArgs = [ "-9" ];
```
2. Run `nixos-rebuild switch`
3. Reboot system -> kernel panic

### Expected behavior
Expected kernel to decompress image and run fine.

### Screenshots
```
[    0.323514] Initramfs unpacking failed: invalid magic at start of compressed
archive
[    0.336174] Kernel panic - not syncing: VFS: Unable to mount root fs on unknown-block(0,0)
[    0.336188] CPU: 3 PID: 1 Comm: swapper/0 Not tainted 6.1.58 #1-NixOS
[    0.336199] Hardware name: Dell Inc. Inspiron 14 5410 2-in-1/0TPG56, BIOS 2.21.0 08/11/2023
[    0.336209] Call Trace:
[    0.336216]  <TASK>
[    0.336223]  dump_stack_lvl+0x44/0x5c
[    0.336233]  panic+0x118/0x2de
[    0.336243]  mount_block_root+0x1d3/0x1e6
[    0.336253]  prepare_namespace+0x136/0x165
[    0.336261]  kernel_init_freeable+0x21d/0x228
[    0.336269]  ? rest_init+0xd0/0xd0
[    0.336277]  kernel_init+0x16/0x130
[    0.336284]  ret_from_fork+0x1f/0x30
[    0.336294]  </TASK>
[    0.336304] Kernel Offset: 0x30a00000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
[    0.336318] ---[end Kernel panic - not syncing: VFS: Unable to mount root fs on unknown-block(0,0) ]---
```
### Notify maintainers
@Artturin

### Metadata
Obviously can't run from a kernel-panicked system, so here's metadata from the previous working generation (only difference is commenting out compressorArgs)
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.58, NixOS, 23.11 (Tapir), 23.11pre537656.7c9cc5a6e5d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263215
