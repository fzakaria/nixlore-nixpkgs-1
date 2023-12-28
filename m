From: "joshspicer" <joshspicer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add devcontainer CLI
Date: Thu, 28 Dec 2023 15:26:47 +0000
Message-ID: <276208.c1871274005@nixpkgs.nixlore.dev>
In-Reply-To: <276208@nixpkgs.nixlore.dev>
References: <276208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276208#issuecomment-1871274005
X-GitHub-Login: joshspicer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @WolfangAukang, thanks for taking a look!  I like your approach of cloning directly.  Unfortunately i'm running into missing `node-pty` errors:

Here's how to repro:
```
@joshspicer ➜ /nix/store $ cd /nix/store/1psi4mp48ldkzrlkbniyxwmmzd8vislc-devcontainers-cli-0.55.0/

@joshspicer ➜ /nix/store/1psi4mp48ldkzrlkbniyxwmmzd8vislc-devcontainers-cli-0.55.0 $ ls
bin  libexec  tarballs

@joshspicer ➜ /nix/store/1psi4mp48ldkzrlkbniyxwmmzd8vislc-devcontainers-cli-0.55.0 $ cat /workspaces/example/.devcontainer.json 
{
    "image": "mcr.microsoft.com/devcontainers/base"
}

@joshspicer ➜ /nix/store/1psi4mp48ldkzrlkbniyxwmmzd8vislc-devcontainers-cli-0.55.0 $ 
bin/devcontainer up --workspace-folder /workspaces/example/
innerError Error: Cannot find module '../build/Debug/pty.node'
Require stack:
- /nix/store/1psi4mp48ldkzrlkbniyxwmmzd8vislc-devcontainers-cli-0.55.0/libexec/@devcontainers/cli/node_modules/node-pty/lib/unixTerminal.js
- /nix/store/1psi4mp48ldkzrlkbniyxwmmzd8vislc-devcontainers-cli-0.55.0/libexec/@devcontainers/cli/node_modules/node-pty/lib/index.js
- /nix/store/1psi4mp48ldkzrlkbniyxwmmzd8vislc-devcontainers-cli-0.55.0/libexec/@devcontainers/cli/deps/@devcontainers/cli/dist/spec-node/devContainersSpecCLI.js
- /nix/store/1psi4mp48ldkzrlkbniyxwmmzd8vislc-devcontainers-cli-0.55.0/libexec/@devcontainers/cli/deps/@devcontainers/cli/devcontainer.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1144:15)
    at Module._load (node:internal/modules/cjs/loader:985:27)
    at Module.require (node:internal/modules/cjs/loader:1235:19)
    at require (node:internal/modules/helpers:176:18)
    at Object.<anonymous> (/nix/store/1psi4mp48ldkzrlkbniyxwmmzd8vislc-devcontainers-cli-0.55.0/libexec/@devcontainers/cli/node_modules/node-pty/lib/unixTerminal.js:34:15)
    at Module._compile (node:internal/modules/cjs/loader:1376:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1435:10)
    at Module.load (node:internal/modules/cjs/loader:1207:32)
    at Module._load (node:internal/modules/cjs/loader:1023:12)
    at Module.require (node:internal/modules/cjs/loader:1235:19) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/1psi4mp48ldkzrlkbniyxwmmzd8vislc-devcontainers-cli-0.55.0/libexec/@devcontainers/cli/node_modules/node-pty/lib/unixTerminal.js',
    '/nix/store/1psi4mp48ldkzrlkbniyxwmmzd8vislc-devcontainers-cli-0.55.0/libexec/@devcontainers/cli/node_modules/node-pty/lib/index.js',
    '/nix/store/1psi4mp48ldkzrlkbniyxwmmzd8vislc-devcontainers-cli-0.55.0/libexec/@devcontainers/cli/deps/@devcontainers/cli/dist/spec-node/devContainersSpecCLI.js',
    '/nix/store/1psi4mp48ldkzrlkbniyxwmmzd8vislc-devcontainers-cli-0.55.0/libexec/@devcontainers/cli/deps/@devcontainers/cli/devcontainer.js'
  ]
}
```I spent a bit of time trying to follow some of the docs in [packaging with `node-gyp`](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#javascript-packages-inside-nixpkgs-javascript-packages-nixpkgs), effectively adding `nativeBuildInputs = [ nodejs.pkgs.node-pre-gyp nodejs.pkgs.node-gyp-build ];`, but I haven't been able to pinpoint it yet.  Seems fixable though - any ideas?

Full source to get that repro above: https://github.com/NixOS/nixpkgs/commit/98f5161b57366055b162674bfa4898189ce1bcc1
