From: "florian-sanders-cc" <florian-sanders-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clever-tools
Date: Wed, 10 Jul 2024 05:43:24 +0000
Message-ID: <326030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326030
X-GitHub-Login: florian-sanders-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *clever-tools*

### Build log
```
evaling implicit 'postInstall' string hook
node:internal/validators:162
    throw new ERR_INVALID_ARG_TYPE(name, 'string', value);
    ^

TypeError [ERR_INVALID_ARG_TYPE]: The "path" argument must be of type string. Received type boolean (true)
    at new NodeError (node:internal/errors:405:5)
    at validateString (node:internal/validators:162:11)
    at Object.basename (node:path:1308:5)
    at autocompleteScript.bashScript (/nix/store/v9lqgrz4kah4ad0qdz7cibfg8vgvgbpq-clever-tools-3.8.1/lib/node_modules/clever-tools/node_modules/cliparse/src/autocompleteScript.js:8:17)
    at cli.parse (/nix/store/v9lqgrz4kah4ad0qdz7cibfg8vgvgbpq-clever-tools-3.8.1/lib/node_modules/clever-tools/node_modules/cliparse/src/cli.js:164:36)
    at run (/nix/store/v9lqgrz4kah4ad0qdz7cibfg8vgvgbpq-clever-tools-3.8.1/lib/node_modules/clever-tools/bin/clever.js:1185:12)
    at Object.<anonymous> (/nix/store/v9lqgrz4kah4ad0qdz7cibfg8vgvgbpq-clever-tools-3.8.1/lib/node_modules/clever-tools/bin/clever.js:1194:3)
    at Module._compile (node:internal/modules/cjs/loader:1364:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1422:10)
    at Module.load (node:internal/modules/cjs/loader:1203:32)
    at Module._load (node:internal/modules/cjs/loader:1019:12)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:128:12)
    at node:internal/main/run_main_module:28:49 {
  code: 'ERR_INVALID_ARG_TYPE'
}
```
### Additional context

The `postInstall` hook fails because within `installShellCompletion` we don't pass the expected argument to the command we rely on.
I'm not sure why it worked because and it does not anymore. Looking back at the code, it should never have worked in the first place.

Anyway, the fix is fairly simple but I'm creating an issue just in case anyone else has the same issue, I'll create a PR right away.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11.20240707.388815a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/vm2r8jbrk8w0z5sz809qcqd6gd73ksxj-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326030
