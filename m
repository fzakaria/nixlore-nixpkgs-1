From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: composefs 1.0.5
Date: Mon, 26 Aug 2024 17:57:05 +0000
Message-ID: <337517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337517
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *X*

### Build log
```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/n3wnvdnnqmgq3skfzghz74m7z6srbp8v-composefs-1.0.5.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/m46j43w0xmh3cnkknp94acdnwqvn1gcx-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/3pl3219q2rjhw1yyn5gnvgpbbzdi39mx-composefs-1.0.5 --libdir=>
The Meson build system
Version: 1.5.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: composefs
Project version: 1.0.5
C compiler for the host machine: gcc (gcc 13.3.0 "gcc (GCC) 13.3.0")
C linker for the host machine: gcc ld.bfd 2.42
Host machine cpu family: x86_64
Host machine cpu: x86_64
Compiler for C supports arguments -Werror=shadow: YES 
Compiler for C supports arguments -Werror=empty-body: YES 
Compiler for C supports arguments -Werror=strict-prototypes: YES 
Compiler for C supports arguments -Werror=missing-prototypes: YES 
Compiler for C supports arguments -Werror=implicit-function-declaration: YES 
Compiler for C supports arguments -Werror=format=2 -Werror=format-security -Werror=format-nonliteral: NO 
...skipping...
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_TEST_ITERATION>
 ✀  
stdout:
Test options: can_whiteout=y has_fuse=n has_fsck=y has_fsverity=y
Test test_inline: OK
Test test_objects: OK
stderr:
-rw-r--r-- 1 nixbld nixbld 129 Aug 26 17:49 /build/lcfs-test.FJooF6/test_mount_digest.OiYMIU/stderr
# mount.composefs: Failed to mount composefs /build/lcfs-test.FJooF6/test_mount_digest.OiYMIU/test.cfs: N>
# 
File '/build/lcfs-test.FJooF6/test_mount_digest.OiYMIU/stderr' doesn't match regexp 'Permission denied'


[2-3/3] 🌒 check-random-fuse                  0/300s^M[2-3/3] 🌓 check-checksums                    0/ 30>
[3/3] 🌘 check-random-fuse                    5/300s^M[3/3] 🌑 check-random-fuse                    5/300>

Summary of Failures:

1/3 check-units       FAIL             0.08s   exit status 1

Ok:                 2   
Expected Fail:      0   
Fail:               1   
Unexpected Pass:    0   
Skipped:            0   
Timeout:            0   
```
### Additional context

Add any other context about the problem here.

### Notify maintainers
@Kiskae

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nixos unstable small
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337517
