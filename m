From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runtime failure: hyper
Date: Fri, 03 Nov 2023 21:34:35 +0000
Message-ID: <261209.c1793131045@nixpkgs.nixlore.dev>
In-Reply-To: <261209@nixpkgs.nixlore.dev>
References: <261209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261209#issuecomment-1793131045
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce on latest master

`
nix run github:nixos/nixpkgs/a3b35afc2df6bd7a94187f9a3215d8e6477c6979#hyper
`
```
innerError Error: Cannot find module '../build/Debug/pty.node'
Require stack:
- /nix/store/dw6jmnag62al9vjhhvvllq3bccjcfh97-hyper-3.4.1/opt/Hyper/resources/app.asar/node_modules/node-pty/lib/unixTerminal.js
- /nix/store/dw6jmnag62al9vjhhvvllq3bccjcfh97-hyper-3.4.1/opt/Hyper/resources/app.asar/node_modules/node-pty/lib/index.js
- /nix/store/dw6jmnag62al9vjhhvvllq3bccjcfh97-hyper-3.4.1/opt/Hyper/resources/app.asar/session.js
- /nix/store/dw6jmnag62al9vjhhvvllq3bccjcfh97-hyper-3.4.1/opt/Hyper/resources/app.asar/ui/window.js
- /nix/store/dw6jmnag62al9vjhhvvllq3bccjcfh97-hyper-3.4.1/opt/Hyper/resources/app.asar/index.js
- 
    at Module._resolveFilename (node:internal/modules/cjs/loader:940:15)
    at n._resolveFilename (node:electron/js2c/browser_init:245:1105)
    at Module._load (node:internal/modules/cjs/loader:785:27)
    at c._load (node:electron/js2c/asar_bundle:5:13343)
    at Function._load (/nix/store/dw6jmnag62al9vjhhvvllq3bccjcfh97-hyper-3.4.1/opt/Hyper/resources/app.asar/plugins.js:103:37)
    at Module.require (node:internal/modules/cjs/loader:1012:19)
    at require (node:internal/modules/cjs/helpers:102:18)
    at Object.<anonymous> (/nix/store/dw6jmnag62al9vjhhvvllq3bccjcfh97-hyper-3.4.1/opt/Hyper/resources/app.asar/node_modules/node-pty/lib/unixTerminal.js:30:15)
    at Module._compile (node:internal/modules/cjs/loader:1120:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1175:10) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/dw6jmnag62al9vjhhvvllq3bccjcfh97-hyper-3.4.1/opt/Hyper/resources/app.asar/node_modules/node-pty/lib/unixTerminal.js',
    '/nix/store/dw6jmnag62al9vjhhvvllq3bccjcfh97-hyper-3.4.1/opt/Hyper/resources/app.asar/node_modules/node-pty/lib/index.js',
    '/nix/store/dw6jmnag62al9vjhhvvllq3bccjcfh97-hyper-3.4.1/opt/Hyper/resources/app.asar/session.js',
    '/nix/store/dw6jmnag62al9vjhhvvllq3bccjcfh97-hyper-3.4.1/opt/Hyper/resources/app.asar/ui/window.js',
    '/nix/store/dw6jmnag62al9vjhhvvllq3bccjcfh97-hyper-3.4.1/opt/Hyper/resources/app.asar/index.js',
    undefined
  ]
}
A JavaScript error occurred in the main process
Uncaught Exception:
Error: `node-pty` failed to load. Typically this means that it was built incorrectly. Please check the `readme.md` to more info.
    at createNodePtyError (/nix/store/dw6jmnag62al9vjhhvvllq3bccjcfh97-hyper-3.4.1/opt/Hyper/resources/app.asar/session.js:39:34)
    at Object.<anonymous> (/nix/store/dw6jmnag62al9vjhhvvllq3bccjcfh97-hyper-3.4.1/opt/Hyper/resources/app.asar/session.js:46:11)
    at Module._compile (node:internal/modules/cjs/loader:1120:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1175:10)
    at Module.load (node:internal/modules/cjs/loader:988:32)
    at Module._load (node:internal/modules/cjs/loader:829:12)
    at c._load (node:electron/js2c/asar_bundle:5:13343)
    at Function._load (/nix/store/dw6jmnag62al9vjhhvvllq3bccjcfh97-hyper-3.4.1/opt/Hyper/resources/app.asar/plugins.js:103:37)
    at Module.require (node:internal/modules/cjs/loader:1012:19)
    at require (node:internal/modules/cjs/helpers:102:18)

```
