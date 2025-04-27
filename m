From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Sun, 27 Apr 2025 16:40:33 +0000
Message-ID: <402079.c2833540811@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2833540811
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, you are seeing a lot more errors than I am, for me it is just this one:
```
not ok 1853 parallel/test-module-loading-error
  ---
  duration_ms: 42.45400
  severity: fail
  exitcode: 1
  stack: |-
    node:assert:491
        throw err;
        ^
    
    AssertionError [ERR_ASSERTION]: The validation function is expected to return "true". Received false
    
    Caught error:
    
    Error: dlopen(/private/tmp/nix-build-nodejs-20.19.0.drv-0/node-v20.19.0/test/fixtures/module-loading-error.node, 0x0001): tried: '/private/tmp/nix-build-nodejs-20.19.0.drv-0/node-v20.19.0/test/fixtures/module-l>
        at Object.<anonymous> (/private/tmp/nix-build-nodejs-20.19.0.drv-0/node-v20.19.0/test/parallel/test-module-loading-error.js:58:8)
        at Module._compile (node:internal/modules/cjs/loader:1529:14)
        at Module._extensions..js (node:internal/modules/cjs/loader:1613:10)
        at Module.load (node:internal/modules/cjs/loader:1275:32)
        at Module._load (node:internal/modules/cjs/loader:1096:12)
        at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:164:12)
        at node:internal/main/run_main_module:28:49 {
      generatedMessage: true,
      code: 'ERR_ASSERTION',
      actual: Error: dlopen(/private/tmp/nix-build-nodejs-20.19.0.drv-0/node-v20.19.0/test/fixtures/module-loading-error.node, 0x0001): tried: '/private/tmp/nix-build-nodejs-20.19.0.drv-0/node-v20.19.0/test/fixture>
          at Module._extensions..node (node:internal/modules/cjs/loader:1651:18)
          at Module.load (node:internal/modules/cjs/loader:1275:32)
          at Module._load (node:internal/modules/cjs/loader:1096:12)
          at Module.require (node:internal/modules/cjs/loader:1298:19)
          at require (node:internal/modules/helpers:182:18)
          at /private/tmp/nix-build-nodejs-20.19.0.drv-0/node-v20.19.0/test/parallel/test-module-loading-error.js:59:11
          at getActual (node:assert:498:5)
          at Function.throws (node:assert:644:24)
          at Object.<anonymous> (/private/tmp/nix-build-nodejs-20.19.0.drv-0/node-v20.19.0/test/parallel/test-module-loading-error.js:58:8)
          at Module._compile (node:internal/modules/cjs/loader:1529:14) {
        code: 'ERR_DLOPEN_FAILED'
      },
      expected: [Function (anonymous)],
      operator: 'throws'
    }
    
    Node.js v20.19.0
```
