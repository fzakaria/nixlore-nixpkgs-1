From: "elzorrorebelde" <elzorrorebelde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs-23.5.0
Date: Fri, 17 Jan 2025 18:42:08 +0000
Message-ID: <374608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374608
X-GitHub-Login: elzorrorebelde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

I was updating my environment managed with home-manager, and noticed that the latest version of NodeJS won't build

`nix build github:NixOS/nixpkgs/release-24.11#nodePackages_latest.nodejs`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
➜  home-manager switch --flake .
error: builder for '/nix/store/16lvz1a6a59glimpazrxa79p1rlpxcd0-nodejs-23.5.0.drv' failed with exit code 2;
       last 25 log lines:
       > [----------] 10 tests from InspectorSocketServerTest (95 ms total)
       >
       > [----------] Global test environment tear-down
       > [==========] 154 tests from 24 test suites ran. (3149 ms total)
       > [  PASSED  ] 154 tests.
       > "/build/node-v23.5.0/node" ./test/embedding/test-embedding.js
       > "/build/node-v23.5.0/node" ./test/sqlite/test-sqlite-extensions.mjs
       > (node:10470) ExperimentalWarning: SQLite is an experimental feature and might change at any time
       > (Use `node --trace-warnings ...` to show where the warning was created)
       > node:path:1245
       >       validateString(arg, 'path');
       >       ^
       >
       > TypeError [ERR_INVALID_ARG_TYPE]: The "path" argument must be of type string. Received undefined
       >     at Object.join (node:path:1245:7)
       >     at resolveBuiltBinary (file:///build/node-v23.5.0/test/sqlite/test-sqlite-extensions.mjs:17:15)
       >     at file:///build/node-v23.5.0/test/sqlite/test-sqlite-extensions.mjs:20:16
       >     at ModuleJob.run (node:internal/modules/esm/module_job:272:25)
       >     at async onImport.tracePromise.__proto__ (node:internal/modules/esm/loader:552:26)
       >     at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:98:5) {
       >   code: 'ERR_INVALID_ARG_TYPE'
       > }
       >
       > Node.js v23.5.0
       > make: *** [Makefile:297: cctest] Error 1
       For full logs, run 'nix log /nix/store/16lvz1a6a59glimpazrxa79p1rlpxcd0-nodejs-23.5.0.drv'.
```

### Additional context

I can't find the latest build for nodejs at Hydra.

### System metadata

fetching path input 'path:/nix/store/awsvw44jla0idziiks2zwgzslfd2dczn-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 24.11 (Vicuna), 24.11.20250115.e24b4c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jorge/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jorge/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/jorge/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jorge/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jorge/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/ra1chwq2ipg109gqsh7vgm8wfrmh6v6s-gnome-settings-daemon-47.2/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/10svq03nhia9ag99jqh29qmarmmv33bi-lix-2.91.1/share`
 - nixpkgs: `/nix/store/awsvw44jla0idziiks2zwgzslfd2dczn-source`

### Notify maintainers

@aduh95 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374608
