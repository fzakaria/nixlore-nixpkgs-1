From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git: segfault at the end of pulling nixpkgs
Date: Mon, 14 Apr 2025 19:37:44 +0000
Message-ID: <398652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398652
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update/tl;dr: the index is corrupt (described below), so I'm not sure this is relevant for nixpkgs any more.

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I just noticed in `journalctl` that Git segfaults every time I pull from nixpkgs (my own fork, upstream, or both). It seems to happen at the very end of the command, because everything looks fine, and the command even has an exit code of 0, but the journal reports as seen below.

### Steps to reproduce

I can reproduce every time with a simple `git pull`, but I was not able to reproduce by cloning, nor by adding my fork as a remote. So I assume something about this specific copy of the repository must be corrupted.

Other things I've tried which segfault:

- `git fetch origin`
- `git fetch upstream`
- `git gc`

Things I've tried to fix it, without success (that is, `git fetch` still segfaults):

- `git clean -fdx`

### Expected behaviour

Git should not segfault.

### Screenshots

_No response_

### Relevant log output
```console
❯ git remote -v
origin	git@github.com:l0b0/nixpkgs.git (fetch)
origin	git@github.com:l0b0/nixpkgs.git (push)
upstream	git@github.com:NixOS/nixpkgs.git (fetch)
upstream	git@github.com:NixOS/nixpkgs.git (push)
```
```
❯ git gc
error: pack-objects died of signal 11
fatal: failed to run repack
```
`journalctl` output when `git fetch` finishes:
```console
Apr 14 21:22:27 sus kernel: git[370610]: segfault at 7ff9a3200040 ip 00000000006065c9 sp 00007fff1939e150 error 4 in git[2065c9,405000+2d9000] likely on CPU 1 (core 8, socket 0)
Apr 14 21:22:27 sus kernel: Code: 44 24 10 64 4c 8b 34 25 28 00 00 00 4c 89 74 24 28 49 c7 c6 d0 8c 7c 00 49 8b 06 48 8b 80 90 01 00 00 8b 40 10 48 8d 5c 02 28 <0f> b7 03 66 c1 c0 08 89 c2 48 89 c5 66 81 e2 ff 0f 81 e5 ff 0f 00
Apr 14 21:22:27 sus systemd-coredump[370611]: Process 370610 (git) of user 1000 terminated abnormally with signal 11/SEGV, processing...
Apr 14 21:22:27 sus systemd[1]: Started Process Core Dump (PID 370611/UID 0).
Apr 14 21:22:27 sus systemd-timesyncd[849]: Contacted time server 195.186.4.100:123 (2.nixos.pool.ntp.org).
Apr 14 21:22:27 sus systemd-coredump[370612]: [🡕] Process 370610 (git) of user 1000 dumped core.
                                              
                                              Module libgcc_s.so.1 without build-id.
                                              Module libz.so.1 without build-id.
                                              Module libpcre2-8.so.0 without build-id.
                                              Stack trace of thread 370610:
                                              #0  0x00000000006065c9 create_from_disk (/nix/store/brkcs5ymzk3mv94zxl1wl1v3apf8r0jz-git-2.48.1/libexec/git-core/git + 0x2065c9)
                                              #1  0x0000000000609698 do_read_index (/nix/store/brkcs5ymzk3mv94zxl1wl1v3apf8r0jz-git-2.48.1/libexec/git-core/git + 0x209698)
                                              #2  0x000000000060b025 read_index_from (/nix/store/brkcs5ymzk3mv94zxl1wl1v3apf8r0jz-git-2.48.1/libexec/git-core/git + 0x20b025)
                                              #3  0x0000000000642834 add_index_objects_to_pending (/nix/store/brkcs5ymzk3mv94zxl1wl1v3apf8r0jz-git-2.48.1/libexec/git-core/git + 0x242834)
                                              #4  0x0000000000643045 handle_revision_pseudo_opt (/nix/store/brkcs5ymzk3mv94zxl1wl1v3apf8r0jz-git-2.48.1/libexec/git-core/git + 0x243045)
                                              #5  0x0000000000643d48 setup_revisions (/nix/store/brkcs5ymzk3mv94zxl1wl1v3apf8r0jz-git-2.48.1/libexec/git-core/git + 0x243d48)
                                              #6  0x000000000049912e cmd_pack_objects (/nix/store/brkcs5ymzk3mv94zxl1wl1v3apf8r0jz-git-2.48.1/libexec/git-core/git + 0x9912e)
                                              #7  0x000000000040652c handle_builtin (/nix/store/brkcs5ymzk3mv94zxl1wl1v3apf8r0jz-git-2.48.1/libexec/git-core/git + 0x652c)
                                              #8  0x0000000000407689 run_argv (/nix/store/brkcs5ymzk3mv94zxl1wl1v3apf8r0jz-git-2.48.1/libexec/git-core/git + 0x7689)
                                              #9  0x00000000004080ec cmd_main (/nix/store/brkcs5ymzk3mv94zxl1wl1v3apf8r0jz-git-2.48.1/libexec/git-core/git + 0x80ec)
                                              #10 0x0000000000406208 main (/nix/store/brkcs5ymzk3mv94zxl1wl1v3apf8r0jz-git-2.48.1/libexec/git-core/git + 0x6208)
                                              #11 0x00007ffbcb82a1fe __libc_start_call_main (libc.so.6 + 0x2a1fe)
                                              #12 0x00007ffbcb82a2b9 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a2b9)
                                              #13 0x0000000000406265 _start (/nix/store/brkcs5ymzk3mv94zxl1wl1v3apf8r0jz-git-2.48.1/libexec/git-core/git + 0x6265)
                                              ELF object binary architecture: AMD x86-64
Apr 14 21:22:27 sus systemd[1]: systemd-coredump@18-370611-0.service: Deactivated successfully.
Apr 14 21:22:27 sus systemd[1]: systemd-coredump@18-370611-0.service: Consumed 205ms CPU time, 78.6M memory peak, 8K read from disk, 11.8M written to disk.
```
OK, now we're getting somewhere:
```console
❯ git fsck
Checking object directories: 100% (256/256), done.
Checking objects: 100% (8555117/8555117), done.
error: bad index file sha1 signature
fatal: index file corrupt
```
Tried to fix using [these instructions](https://stackoverflow.com/a/1115956/96588), but no go:
```console
❯ rm .git/index 
❯ git reset
❯ git fetch # segfaults
```
Also tried [these instructions](https://stackoverflow.com/a/77391994/96588), also no go:
```console
❯ rm -f .git/index
❯ git read-tree HEAD
❯ git fetch
```
### Additional context

Running git version 2.48.1.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.22, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`

### Notify maintainers

@primeos @wmertens @globin @kashw2

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398652
