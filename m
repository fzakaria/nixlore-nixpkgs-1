From: "Danacus" <Danacus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: keycloak
Date: Wed, 05 Jun 2024 11:01:31 +0000
Message-ID: <317418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317418
X-GitHub-Login: Danacus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build keycloak 24.0.4

### Build log

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/nfnd31qz0qcmkzd5vfrhkkprwj19r8hc-source
source root is source
unpackPhase completed in 1 minutes 36 seconds
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/zl685r71wzm7l0apbdbnk03y92zj5qwh-config_vars.patch
patching file bin/kc.sh
Hunk #1 succeeded at 34 with fuzz 2 (offset 2 lines).
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
patching script interpreter paths in bin/kc.sh
bin/kc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/sh"
Updating the configuration and installing your custom providers, if any. Please wait.
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007fffdc30a583 (sent by kill), pid=48, tid=121
#
# JRE version: OpenJDK Runtime Environment (21.0+35) (build 21+35-nixos)
# Java VM: OpenJDK 64-Bit Server VM (21+35-nixos, mixed mode, sharing, tiered, compressed oops, compressed class ptrs, parallel gc, linux-amd64)
# Problematic frame:
# J 765 c2 java.util.HashMap.resize()[Ljava/util/HashMap$Node; java.base@21 (356 bytes) @ 0x00007fffdc30a583 [0x00007fffdc30a360+0x0000000000000223]
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/ky1hi6jw9nx3a7d7s1842dv5662w1lp3-systemd/lib/systemd/systemd-coredump %P %u %g %s %t %c %h" (or dumping to /build/source/core.48)
#
# An error report file with more information is saved as:
# /build/source/hs_err_pid48.log
[57.475s][warning][os] Loading hsdis library failed
#
# If you would like to submit a bug report, please visit:
#   https://bugreport.java.com/bugreport/crash.jsp
#
/nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux/setup: line 1594:    48 Aborted                 (core dumped) bin/kc.sh build
```

### Additional context

System is currently running NixOS 23.11. The issue occurs when trying to upgrade to NixOS 24.05.

### Notify maintainers

@ngerstle @talyz @nickcao

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.20240509.9a9960b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/tmp/nixPath`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317418
