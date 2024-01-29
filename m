From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pythonPackages.spacy
Date: Mon, 29 Jan 2024 03:22:04 +0000
Message-ID: <284667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284667
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build pythonPackages.spacy

### Build log
```
warning: Git tree '/home/dennis/repos/RoutineAI' is dirty
evaluating derivation 'git+file:///home/dennis/repos/RoutineAI#devShells.x86_64-linux.default'direnv: ([direnv export zsh]) is taking a while to execute. Use CTRL-C to give up.
error: builder for '/nix/store/88xg2avwxa9a6nql327jdp6bhzxv49v0-python3.11-spacy-3.7.2.drv' failed with exit code 1;
       last 10 log lines:
       >     exec(code, locals())
       >   File "<string>", line 221, in <module>
       >   File "<string>", line 208, in setup_package
       >   File "/nix/store/swcsynzqd5d82yzmykc94wc1gsz4z6bv-python3.11-cython-0.29.36/lib/python3.11/site-packages/Cython/Build/Dependencies.py", line 1115, in cythonize
       >     cythonize_one(*args)
       >   File "/nix/store/swcsynzqd5d82yzmykc94wc1gsz4z6bv-python3.11-cython-0.29.36/lib/python3.11/site-packages/Cython/Build/Dependencies.py", line 1238, in cythonize_one
       >     raise CompileError(None, pyx_file)
       > Cython.Compiler.Errors.CompileError: spacy/matcher/phrasematcher.pyx
       >
       > ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
       For full logs, run 'nix log /nix/store/88xg2avwxa9a6nql327jdp6bhzxv49v0-python3.11-spacy-3.7.2.drv'.
error: 1 dependencies of derivation '/nix/store/yxj9kcr0zz7cqpqlnwpai94icgvbvky0-python3-3.11.7-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rfhh1a3s94yzq54iqxp8fjqxzlrpz3hp-nix-shell-env.drv' failed to build
```
### Additional context

[the nix log](https://pastebin.com/iM1z3A3t)

also the model en_core_web_trf does not build (not related to this issue tho)

### Notify maintainers

@Stunkymonkey

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.13, NixOS, 24.05 (Uakari), 24.05.20240125.ae5c332`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284667
