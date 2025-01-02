From: "cor" <cor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: vscode-solidity-server
Date: Thu, 02 Jan 2025 20:46:12 +0000
Message-ID: <370370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370370
X-GitHub-Login: cor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

Language server for the solidity smart contract language.

## Metadata

* homepage URL: https://www.npmjs.com/package/vscode-solidity-server
* source URL:https://github.com/juanfranblanco/vscode-solidity#readme
* license: mit
* platforms: unix, linux, darwin

## Note for packager

I tried packaging this myself, but ran into the following `node-gyp` errors:

```
vscode-solidity-server> node_modules/package-json/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/z2lznj5fq0wagkhj7nkgmb5yr4gyv0ws-nodejs-22.11.0/bin/node"
vscode-solidity-server> node_modules/prettier-plugin-solidity/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/z2lznj5fq0wagkhj7nkgmb5yr4gyv0ws-nodejs-22.11.0/bin/node"
vscode-solidity-server> node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/z2lznj5fq0wagkhj7nkgmb5yr4gyv0ws-nodejs-22.11.0/bin/node"
vscode-solidity-server> npm error code 1
vscode-solidity-server> npm error path /build/package/node_modules/keytar
vscode-solidity-server> npm error command failed
vscode-solidity-server> npm error command sh -c prebuild-install || npm run build
vscode-solidity-server> npm error > keytar@7.9.0 build
vscode-solidity-server> npm error > node-gyp rebuild
vscode-solidity-server> npm error prebuild-install warn install EACCES: permission denied, access '/nix/store/dk4k2zig13izw25lh4drachhhkhznd43-vscode-solidity-server-0.0.179-npm-deps'
vscode-solidity-server> npm error gyp info it worked if it ends with ok
vscode-solidity-server> npm error gyp info using node-gyp@10.2.0
vscode-solidity-server> npm error gyp info using node@22.11.0 | linux | arm64
vscode-solidity-server> npm error gyp info find Python using Python version 3.12.8 found at "/nix/store/66pn6ysmvx675061xaq2vz93s9vdc5p4-python3-3.12.8/bin/python3"
vscode-solidity-server> npm error gyp WARN read config.gypi ENOENT: no such file or directory, open '/nix/store/mqx5dbhs77ivgw54f28afid9yqlhv2fw-nodejs-22.11.0-source/include/node/config.gypi'
vscode-solidity-server> npm error gyp info spawn /nix/store/66pn6ysmvx675061xaq2vz93s9vdc5p4-python3-3.12.8/bin/python3
vscode-solidity-server> npm error gyp info spawn args [
vscode-solidity-server> npm error gyp info spawn args '/nix/store/z2lznj5fq0wagkhj7nkgmb5yr4gyv0ws-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
vscode-solidity-server> npm error gyp info spawn args 'binding.gyp',
vscode-solidity-server> npm error gyp info spawn args '-f',
vscode-solidity-server> npm error gyp info spawn args 'make',
vscode-solidity-server> npm error gyp info spawn args '-I',
vscode-solidity-server> npm error gyp info spawn args '/build/package/node_modules/keytar/build/config.gypi',
vscode-solidity-server> npm error gyp info spawn args '-I',
vscode-solidity-server> npm error gyp info spawn args '/nix/store/z2lznj5fq0wagkhj7nkgmb5yr4gyv0ws-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
vscode-solidity-server> npm error gyp info spawn args '-I',
vscode-solidity-server> npm error gyp info spawn args '/nix/store/mqx5dbhs77ivgw54f28afid9yqlhv2fw-nodejs-22.11.0-source/common.gypi',
vscode-solidity-server> npm error gyp info spawn args '-Dlibrary=shared_library',
vscode-solidity-server> npm error gyp info spawn args '-Dvisibility=default',
vscode-solidity-server> npm error gyp info spawn args '-Dnode_root_dir=/nix/store/mqx5dbhs77ivgw54f28afid9yqlhv2fw-nodejs-22.11.0-source',
vscode-solidity-server> npm error gyp info spawn args '-Dnode_gyp_dir=/nix/store/z2lznj5fq0wagkhj7nkgmb5yr4gyv0ws-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp',
vscode-solidity-server> npm error gyp info spawn args '-Dnode_lib_file=/nix/store/mqx5dbhs77ivgw54f28afid9yqlhv2fw-nodejs-22.11.0-source/$(Configuration)/node.lib',
vscode-solidity-server> npm error gyp info spawn args '-Dmodule_root_dir=/build/package/node_modules/keytar',
vscode-solidity-server> npm error gyp info spawn args '-Dnode_engine=v8',
vscode-solidity-server> npm error gyp info spawn args '--depth=.',
vscode-solidity-server> npm error gyp info spawn args '--no-parallel',
vscode-solidity-server> npm error gyp info spawn args '--generator-output',
vscode-solidity-server> npm error gyp info spawn args 'build',
vscode-solidity-server> npm error gyp info spawn args '-Goutput_dir=.'
vscode-solidity-server> npm error gyp info spawn args ]
vscode-solidity-server> npm error /nix/store/rm5cm7wk2a6y17gz52ymh39d5fzai2lv-bash-5.2p37/bin/sh: line 1: pkg-config: command not found
vscode-solidity-server> npm error gyp: Call to 'pkg-config --cflags libsecret-1' returned exit status 127 while in binding.gyp. while trying to load binding.gyp
```

Unsure how to proceed from here, as  `buildInputs = [ python3 pkg-config ];`, so it should already have pkg-config. 

Here are the `package.nix` and `package-lock.json` of my attempt:
[package-lock.json](https://github.com/user-attachments/files/18294308/package-lock.json)
[package.nix.txt](https://github.com/user-attachments/files/18294316/package.nix.txt)



---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370370
