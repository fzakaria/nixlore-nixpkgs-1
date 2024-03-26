From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: passExtensions.pass-audit
Date: Tue, 26 Mar 2024 10:03:17 +0000
Message-ID: <299140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299140
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *X*

### Build log
```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/1sydxc00rpcw3wm3bpfd7141wkajqp2s-pass-audit-1.2.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/ycfz05qr4nw2rapz694ljzyxpnn10qif-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/wvh9l9f85nq06br1gjn0rq7xn9pf8w4s-0001-Set-base-to-an-empty-va>
patching file setup.py
applying patch /nix/store/xn6iadx452dr401kvqqhvp3q623ynjvw-0002-Fix-audit.bash-setup.pa>
patching file audit.bash
substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}>
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: SHELL=/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash
running build
running build_py
creating build
creating build/lib
lines 1-23...skipping...
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/ycfz05qr4nw2rapz694ljzyxpnn10qif-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/wvh9l9f85nq06br1gjn0rq7xn9pf8w4s-0001-Set-base-to-an-empty-value.patch
patching file setup.py
applying patch /nix/store/xn6iadx452dr401kvqqhvp3q623ynjvw-0002-Fix-audit.bash-setup.patch
patching file audit.bash
substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'audit.bash')
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: SHELL=/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash
running build
running build_py
creating build
creating build/lib
creating build/lib/pass_audit
copying pass_audit/__init__.py -> build/lib/pass_audit
copying pass_audit/__main__.py -> build/lib/pass_audit
copying pass_audit/audit.py -> build/lib/pass_audit
copying pass_audit/msg.py -> build/lib/pass_audit
copying pass_audit/passwordstore.py -> build/lib/pass_audit
pass-audit was built successfully. You can now install it wit "make install"
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: checkPhase
usage: setup.py [global_opts] cmd1 [cmd1_opts] [cmd2 [cmd2_opts] ...]
   or: setup.py --help [cmd1 cmd2 ...]
   or: setup.py --help-commands
   or: setup.py cmd --help

error: invalid command 'green'
```
### Notify maintainers

@ma27

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240317.34ad8c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.0`
 - nixpkgs: `/nix/store/077ml1dr29rgcgn97vi0z1fq7rm8a4zk-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299140
