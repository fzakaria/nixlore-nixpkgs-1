From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ycmd on darwin
Date: Wed, 27 Mar 2024 21:43:34 +0000
Message-ID: <299594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299594
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build .#ycmd || nix log /nix/store/l4q2b2l69yia9cx3b7syinv9bklkwmqg-ycmd-unstable-2023-11-06.drv`

### Build log

```
9bklkwmqg-ycmd-unstable-2023-11-06.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/r2iy2dwq47d7xx4x3qxdl0wjabklbglx-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Generating ycmd build configuration...OK
Compiling ycmd target: ycm_core...OK
WARNING: setuptools unavailable. Watchdog will fall back to the slower kqueue filesystem event API.
To use the faster fsevents, install setuptools and rerun this script.
buildPhase completed in 31 seconds
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Running phase: fixupPhase
/nix/store/yzgachc5mqmaz9x0b3bgward9di2q665-ycmd-unstable-2023-11-06/lib/ycmd/third_party/jedi_deps/jedi/test/examples/init_extension_module/__init__.cpython-38-x86_64-linux-gnu.so: fixing dylib
/nix/store/6wyqxzibwhvspi9spyyagb1g1q6llpfk-fix-darwin-dylib-names-hook/nix-support/setup-hook: line 83: pop_var_context: head of shell_variables not a function context
/nix/store/gamm276nsv0l0qm71qhywpz833niaxkx-stdenv-darwin/setup: line 1448: pop_var_context: head of shell_variables not a function context
/nix/store/gamm276nsv0l0qm71qhywpz833niaxkx-stdenv-darwin/setup: line 1587: pop_var_context: head of shell_variables not a function context
```

### Additional context

Running `fixupPhase` in a development shell yields a better error message:

```
/Users/feuh/repos/nixpkgs/outputs/out/lib/ycmd/third_party/jedi_deps/jedi/test/examples/init_extension_module/__init__.cpython-38-x86_64-linux-gnu.so: fixing dylib
error: /nix/store/5rwj9a10f01jhfb8hbzizzhnmr55976p-cctools-binutils-darwin-16.0.6-973.0.1/bin/install_name_tool: input file: /Users/feuh/repos/nixpkgs/outputs/out/lib/ycmd/third_party/jedi_deps/jedi/test/examples/init_extension_module/__init__.cpython-38-x86_64-linux-gnu.so is not a Mach-O file
```

I will submit a PR to fix this myself. 

### Notify maintainers

Will do on the PR.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.0pre20240320_7d2ead5`
 - channels(root): `"nixpkgs"`
 - channels(feuh): `"stable-22.11-darwin, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299594
