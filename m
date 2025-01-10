From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Need help resolving node-gyp issue for new package (scrypted)
Date: Fri, 10 Jan 2025 09:25:29 +0000
Message-ID: <372605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372605
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am in the process of creating a package for [Scrypted](https://github.com/koush/scrypted) which would also fulfill #220494.

Scrypted uses a Node/npm environment, and I have managed to configure most of it. You can view the progress of the package derivation at my [current testing branch not based on nixpkgs](https://github.com/omares/nix-homelab/compare/main...add-scrypted#diff-6ee6d12e032851804e8098621f9c304f03419ccca11dff3f8292b46b5658ec5e).

Scrypted depends on `@scrypted/node-pty`, which uses `node-gyp`. When building my derivation, I encounter the following error related to node-gyp:

```
...
scrypted> npm error code 1
scrypted> npm error path /build/source/server/node_modules/@scrypted/node-pty
scrypted> npm error command failed
scrypted> npm error command sh -c prebuild-install || node-gyp rebuild
scrypted> npm error prebuild-install warn install getaddrinfo EAI_AGAIN github.com
scrypted> npm error gyp info it worked if it ends with ok
scrypted> npm error gyp info using node-gyp@10.1.0
scrypted> npm error gyp info using node@20.18.1 | linux | x64
scrypted> npm error gyp info find Python using Python version 3.12.8 found at "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python3"
scrypted> npm error gyp WARN read config.gypi ENOENT: no such file or directory, open '/nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/include/node/config.gypi'
scrypted> npm error gyp info spawn /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python3
scrypted> npm error gyp info spawn args [
scrypted> npm error gyp info spawn args '/nix/store/j7dx1n6m5axf9r2bvly580x2ixx546wq-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
scrypted> npm error gyp info spawn args 'binding.gyp',
scrypted> npm error gyp info spawn args '-f',
scrypted> npm error gyp info spawn args 'make',
scrypted> npm error gyp info spawn args '-I',
scrypted> npm error gyp info spawn args '/build/source/server/node_modules/@scrypted/node-pty/build/config.gypi',
scrypted> npm error gyp info spawn args '-I',
scrypted> npm error gyp info spawn args '/nix/store/j7dx1n6m5axf9r2bvly580x2ixx546wq-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
scrypted> npm error gyp info spawn args '-I',
scrypted> npm error gyp info spawn args '/nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/common.gypi',
scrypted> npm error gyp info spawn args '-Dlibrary=shared_library',
scrypted> npm error gyp info spawn args '-Dvisibility=default',
scrypted> npm error gyp info spawn args '-Dnode_root_dir=/nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source',
scrypted> npm error gyp info spawn args '-Dnode_gyp_dir=/nix/store/j7dx1n6m5axf9r2bvly580x2ixx546wq-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp',
scrypted> npm error gyp info spawn args '-Dnode_lib_file=/nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/$(Configuration)/node.lib',
scrypted> npm error gyp info spawn args '-Dmodule_root_dir=/build/source/server/node_modules/@scrypted/node-pty',
scrypted> npm error gyp info spawn args '-Dnode_engine=v8',
scrypted> npm error gyp info spawn args '--depth=.',
scrypted> npm error gyp info spawn args '--no-parallel',
scrypted> npm error gyp info spawn args '--generator-output',
scrypted> npm error gyp info spawn args 'build',
scrypted> npm error gyp info spawn args '-Goutput_dir=.'
scrypted> npm error gyp info spawn args ]
...
```

The full log output can be found in this gist: https://gist.github.com/omares/3ccb8ff65dc455849dabd11849f51d6a.

Based on my research, I theorize that the `node-gyp` dependency of `@scrypted/node-pty` attempts to download header files, which fails due to the enabled sandboxing mode. I tried applying various "patches" I found during my research to resolve the issue, but without success. As information is scarce, and I am still learning, I hope to receive support through this issue request.

Thank you!

### Steps to reproduce

1. Checkout https://github.com/omares/nix-homelab/tree/add-scrypted
2. Run `nix build .#scrypted --system x86_64-linux -L --show-trace` 


## Technical details

My host machine is a `aarch64-darwin` system, although my package is built on a `x86_64-linux` remote builder.

Attached the nix-info output of said builder

```
root@build-01:~/ > nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372605
