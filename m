From: "charlie-collard" <charlie-collard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ncdu on aarch64-darwin on nixos release branch
Date: Wed, 21 Feb 2024 23:56:19 +0000
Message-ID: <290512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290512
X-GitHub-Login: charlie-collard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. On aarch64-darwin: `nix build 'github:NixOS/nixpkgs/526d051b128b82ae045a70e5ff1adf8e6dafa560#ncdu'`

This commit is the latest on the `nixos-23.11` release branch at time of writing

### Build log

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/s7smxibjail9wlambl6ylbi0ifvrpi2h-ncdu-2.3.tar.gz
source root is ncdu-2.3
setting SOURCE_DATE_EPOCH to timestamp 1691157970 of file ncdu-2.3/ncdu.1
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
zig build flags: -Dcpu=baseline -Doptimize=ReleaseSafe -Dpie=true
Semantic Analysis [3922] [25D[0KSemantic Analysis [4279] [25D[0KSemantic Analysis [4567] [25D[0KSemantic Analysis [4749] [25D[0KSemantic Analysis [4835] [25D[0KSemantic Analysis [4970] [25D[0KSemantic Analysis [5063] [25D[0Kcompiler_rt... [15D[0KSemantic Analysis [376] [24D[0KSemantic Analysis [1398] [25D[0KLLVM Emit Object... [20D[0KLLVM Emit Object... [20D[0KLLVM Emit Object... [20D[0KLLVM Emit Object... [20D[0KMachO Flush... [15D[0K[1mzig build-exe ncdu ReleaseSafe native-native: [31merror: [0mwarning: Unrecognized C flag from NIX_CFLAGS_COMPILE: -F/nix/store/vwa5dgabynm829k8zcw6majig9cdkfv9-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
warning: Unrecognized C flag from NIX_LDFLAGS: /nix/store/vwa5dgabynm829k8zcw6majig9cdkfv9-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/CoreFoundation.tbd
error: unable to find Dynamic system library 'ncursesw' using strategy 'paths_first'. searched paths: none

[1mzig build-exe ncdu ReleaseSafe native-native: [31merror: [0mthe following command exited with error code 1:
/nix/store/c7s02c14blw60n9a3k6w7xiv1knzynf2-zig-0.11.0/bin/zig build-exe /private/tmp/nix-build-ncdu-2.3.drv-0/ncdu-2.3/src/main.zig -lncursesw /private/tmp/nix-build-ncdu-2.3.drv-0/ncdu-2.3/src/ncurses_refs.c -lc -OReleaseSafe --cache-dir /private/tmp/nix-build-ncdu-2.3.drv-0/ncdu-2.3/zig-cache --global-cache-dir /private/tmp/nix-build-ncdu-2.3.drv-0/tmp.jr0FM9OVqm --name ncdu -headerpad_max_install_names -target native-native -mcpu generic -fPIE --listen=- 
[36mBuild Summary:[0m 0/3 steps succeeded; 1 failed[2m (disable with --summary none)[0m
install[2m transitive failure
[0m(0mq(B install ncdu[2m transitive failure
[0m   (0mq(B zig build-exe ncdu ReleaseSafe native-native[31m failure
[0merror: the following build command failed with exit code 1:
/private/tmp/nix-build-ncdu-2.3.drv-0/ncdu-2.3/zig-cache/o/2cdaf9ba989cf63f2c94847c39163f3b/build /nix/store/c7s02c14blw60n9a3k6w7xiv1knzynf2-zig-0.11.0/bin/zig /private/tmp/nix-build-ncdu-2.3.drv-0/ncdu-2.3 /private/tmp/nix-build-ncdu-2.3.drv-0/ncdu-2.3/zig-cache /private/tmp/nix-build-ncdu-2.3.drv-0/tmp.jr0FM9OVqm -Dcpu=baseline -Doptimize=ReleaseSafe -Dpie=true
```

### Additional context

There is another issue open here: https://github.com/NixOS/nixpkgs/issues/287861, but the error is different and they were using `x86_64-darwin` so I figured it was better to open another issue.

The build seems to be fixed on the unstable branch so I think something needs to be backported to the release branch:

`nix build 'github:NixOS/nixpkgs/526d051b128b82ae045a70e5ff1adf8e6dafa560#ncdu'`

### Notify maintainers

### Metadata

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixpkgs"`
 - channels(charliecollard): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290512
