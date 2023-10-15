From: "Shiroikage" <Shiroikage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Runtime failure: hyper
Date: Sun, 15 Oct 2023 13:15:19 +0000
Message-ID: <261209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261209
X-GitHub-Login: Shiroikage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build current hyper (version 3.4.1)
2. start hyper

### Build log
```
innerError Error: Cannot find module '../build/Debug/pty.node'
Require stack:
- /nix/store/wjaznsd2vmcyq4lsxq70pm8mr7w50dvy-hyper-3.4.1/opt/Hyper/resources/app.asar/node_modules/node-pty/lib/unixTerminal.js
- /nix/store/wjaznsd2vmcyq4lsxq70pm8mr7w50dvy-hyper-3.4.1/opt/Hyper/resources/app.asar/node_modules/node-pty/lib/index.js
- /nix/store/wjaznsd2vmcyq4lsxq70pm8mr7w50dvy-hyper-3.4.1/opt/Hyper/resources/app.asar/session.js
- /nix/store/wjaznsd2vmcyq4lsxq70pm8mr7w50dvy-hyper-3.4.1/opt/Hyper/resources/app.asar/ui/window.js
- /nix/store/wjaznsd2vmcyq4lsxq70pm8mr7w50dvy-hyper-3.4.1/opt/Hyper/resources/app.asar/index.js
- 
    at Module._resolveFilename (node:internal/modules/cjs/loader:940:15)
    at n._resolveFilename (node:electron/js2c/browser_init:245:1105)
    at Module._load (node:internal/modules/cjs/loader:785:27)
    at c._load (node:electron/js2c/asar_bundle:5:13343)
    at Function._load (/nix/store/wjaznsd2vmcyq4lsxq70pm8mr7w50dvy-hyper-3.4.1/opt/Hyper/resources/app.asar/plugins.js:103:37)
    at Module.require (node:internal/modules/cjs/loader:1012:19)
    at require (node:internal/modules/cjs/helpers:102:18)
    at Object.<anonymous> (/nix/store/wjaznsd2vmcyq4lsxq70pm8mr7w50dvy-hyper-3.4.1/opt/Hyper/resources/app.asar/node_modules/node-pty/lib/unixTerminal.js:30:15)
    at Module._compile (node:internal/modules/cjs/loader:1120:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1175:10) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/wjaznsd2vmcyq4lsxq70pm8mr7w50dvy-hyper-3.4.1/opt/Hyper/resources/app.asar/node_modules/node-pty/lib/unixTerminal.js',
    '/nix/store/wjaznsd2vmcyq4lsxq70pm8mr7w50dvy-hyper-3.4.1/opt/Hyper/resources/app.asar/node_modules/node-pty/lib/index.js',
    '/nix/store/wjaznsd2vmcyq4lsxq70pm8mr7w50dvy-hyper-3.4.1/opt/Hyper/resources/app.asar/session.js',
    '/nix/store/wjaznsd2vmcyq4lsxq70pm8mr7w50dvy-hyper-3.4.1/opt/Hyper/resources/app.asar/ui/window.js',
    '/nix/store/wjaznsd2vmcyq4lsxq70pm8mr7w50dvy-hyper-3.4.1/opt/Hyper/resources/app.asar/index.js',
    undefined
  ]
}
A JavaScript error occurred in the main process
Uncaught Exception:
Error: `node-pty` failed to load. Typically this means that it was built incorrectly. Please check the `readme.md` to more info.
    at createNodePtyError (/nix/store/wjaznsd2vmcyq4lsxq70pm8mr7w50dvy-hyper-3.4.1/opt/Hyper/resources/app.asar/session.js:39:34)
    at Object.<anonymous> (/nix/store/wjaznsd2vmcyq4lsxq70pm8mr7w50dvy-hyper-3.4.1/opt/Hyper/resources/app.asar/session.js:46:11)
    at Module._compile (node:internal/modules/cjs/loader:1120:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1175:10)
    at Module.load (node:internal/modules/cjs/loader:988:32)
    at Module._load (node:internal/modules/cjs/loader:829:12)
    at c._load (node:electron/js2c/asar_bundle:5:13343)
    at Function._load (/nix/store/wjaznsd2vmcyq4lsxq70pm8mr7w50dvy-hyper-3.4.1/opt/Hyper/resources/app.asar/plugins.js:103:37)
    at Module.require (node:internal/modules/cjs/loader:1012:19)
    at require (node:internal/modules/cjs/helpers:102:18)

```
### Additional context

- nothing really to add... put hyper in nixos config and it will error at start.

### Notify maintainers

@puffnfresh (maintainer as of [Nix Package Search](https://search.nixos.org/packages?channel=unstable&show=hyper&from=0&size=50&sort=relevance&type=packages&query=Hyper))
@FabianGD (maintainer as of [Nix Package Search](https://search.nixos.org/packages?channel=unstable&show=hyper&from=0&size=50&sort=relevance&type=packages&query=Hyper))
@r-ryantm or @ryantm ?(last commit in [package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/terminal-emulators/hyper/default.nix))

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.56, NixOS, 23.05 (Stoat), 23.05.4172.bd1cde45c778`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261209
