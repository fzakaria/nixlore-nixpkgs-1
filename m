From: "mahlquistj" <mahlquistj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Vesktop
Date: Sun, 03 Mar 2024 20:16:57 +0000
Message-ID: <293083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293083
X-GitHub-Login: mahlquistj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build Vesktop on 23.11 stable

### Build log
```
Error: tsx must be loaded with --import instead of --loader
The --loader flag was deprecated in Node v20.6.0
    at Q (file:///build/source/node_modules/tsx/dist/esm/index.mjs:1:1793)
    at Hooks.addCustomLoader (node:internal/modules/esm/hooks:202:24)
    at Hooks.register (node:internal/modules/esm/hooks:168:16)
    at async initializeHooks (node:internal/modules/esm/utils:167:5)
    at async customizedModuleWorker (node:internal/modules/esm/worker:104:24)

Node.js v18.19.1
 ELIFECYCLE  Command failed with exit code 1.
/nix/store/10i1kjjq5szjn1gp6418x8bc1hswqc90-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/lfm77jsycm42siapivy36sggjp26lh5w-vesktop-0.4.4.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/rvjki9jx0mmi2pm1wvdracldfmxrj7z5-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z64aclkkd2vsnryycjv3vmzk8dgfql7x-nixos-system-nixos-23.11.4976.79baff8812a0.drv' failed to build
```
### Additional context

https://www.reddit.com/r/NixOS/comments/1b5gyja/nixos_stable_package_failing_to_install/

This is also reproducible by others.

### Notify maintainers
@trofi @vgskye

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 23.11 (Tapir), 23.11.20240301.79baff8`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/293083
