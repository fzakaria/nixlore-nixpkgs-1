From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs on RISC-V (RV64GC)
Date: Fri, 17 Jan 2025 22:36:19 +0000
Message-ID: <374456.c2599323331@nixpkgs.nixlore.dev>
In-Reply-To: <374456@nixpkgs.nixlore.dev>
References: <374456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374456#issuecomment-2599323331
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This particular build failure is fixed by https://github.com/nodejs/node/pull/52888 which is part of https://github.com/nodejs/node/pull/56329 and https://github.com/NixOS/nixpkgs/pull/371908.

Unfortunately, after cherry-picking https://github.com/NixOS/nixpkgs/pull/371908 on master the checkPhase fails with:

```
"/build/node-v22.13.0/node" ./test/embedding/test-embedding.js
"/build/node-v22.13.0/node" ./test/sqlite/test-sqlite-extensions.mjs
(node:10353) ExperimentalWarning: SQLite is an experimental feature and might change at any time
(Use `node --trace-warnings ...` to show where the warning was created)
node:path:1250
      validateString(arg, 'path');
      ^

TypeError [ERR_INVALID_ARG_TYPE]: The "path" argument must be of type string. Received undefined
    at Object.join (node:path:1250:7)
    at resolveBuiltBinary (file:///build/node-v22.13.0/test/sqlite/test-sqlite-extensions.mjs:13:15)
    at file:///build/node-v22.13.0/test/sqlite/test-sqlite-extensions.mjs:16:16
    at ModuleJob.run (node:internal/modules/esm/module_job:271:25)
    at async onImport.tracePromise.__proto__ (node:internal/modules/esm/loader:547:26)
    at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:116:5) {
  code: 'ERR_INVALID_ARG_TYPE'
}

Node.js v22.13.0
make: *** [Makefile:297: cctest] Error 1
```
