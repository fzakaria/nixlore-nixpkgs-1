From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.05] bruno: 2.2.0 -> 2.6.1, fix version in side bar and about page
Date: Thu, 26 Jun 2025 08:52:52 +0000
Message-ID: <420164.c3007717364@nixpkgs.nixlore.dev>
In-Reply-To: <420164@nixpkgs.nixlore.dev>
References: <420164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420164#issuecomment-3007717364
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drafting due to cli being broken, probably happens on unstable, I'll investigate later:
```console
[nix-shell:~/.cache/nixpkgs-review/pr-420164]$ results/bruno-cli-x86_64-linux/bin/bru --version
node:internal/modules/cjs/loader:493
      const err = new Error(
                  ^

Error: Cannot find module '/nix/store/1wbjq9j3cp5q8am869a4jacgq17qrj3v-bruno-cli-2.6.1/lib/node_modules/usebruno/node_modules/@usebruno/converters/dist/cjs/index.js'. Please verify that the package.json has a valid "main" entry
    at tryPackage (node:internal/modules/cjs/loader:493:19)
    at Function._findPath (node:internal/modules/cjs/loader:775:18)
    at Function._resolveFilename (node:internal/modules/cjs/loader:1211:27)
    at Function._load (node:internal/modules/cjs/loader:1055:27)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:220:24)
    at Module.require (node:internal/modules/cjs/loader:1311:12)
    at require (node:internal/modules/helpers:136:16)
    at Object.<anonymous> (/nix/store/1wbjq9j3cp5q8am869a4jacgq17qrj3v-bruno-cli-2.6.1/lib/node_modules/usebruno/src/commands/import.js:6:28)
    at Module._compile (node:internal/modules/cjs/loader:1554:14) {
  code: 'MODULE_NOT_FOUND',
  path: '/nix/store/1wbjq9j3cp5q8am869a4jacgq17qrj3v-bruno-cli-2.6.1/lib/node_modules/usebruno/node_modules/@usebruno/converters/package.json',
  requestPath: '@usebruno/converters'
}

Node.js v22.14.0
```
