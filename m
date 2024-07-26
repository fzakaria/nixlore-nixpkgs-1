From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Fri, 26 Jul 2024 07:56:46 +0000
Message-ID: <327653.c2252183605@nixpkgs.nixlore.dev>
In-Reply-To: <327653@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#issuecomment-2252183605
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@agj, thanks! Do you have `sandbox = true` in you `nix.conf`? Just asking so that I can reproduce the failure.
```
not ok 928 parallel/test-fs-readv
  ---
  duration_ms: 249.27500
  severity: fail
  exitcode: 1
  stack: |-
    node:assert:126
      throw new AssertionError(obj);
      ^
    
    AssertionError [ERR_ASSERTION]: Expected values to be strictly deep-equal:
    
    54 !== 109
    
        at /private/tmp/nix-build-nodejs-20.15.1.drv-0/node-v20.15.1/test/parallel/test-fs-readv.js:29:12
        at /private/tmp/nix-build-nodejs-20.15.1.drv-0/node-v20.15.1/test/common/index.js:430:17
        at /private/tmp/nix-build-nodejs-20.15.1.drv-0/node-v20.15.1/test/common/index.js:465:15
        at FSReqCallback.wrapper [as oncomplete] (node:fs:768:5) {
      generatedMessage: true,
      code: 'ERR_ASSERTION',
      actual: 54,
      expected: 109,
      operator: 'deepStrictEqual'
    }
    
    Node.js v20.15.1
  ...
ok 929 parallel/test-fs-readv-promises
  ---
  duration_ms: 266.46800
  ...
not ok 930 parallel/test-fs-readv-sync
  ---
  duration_ms: 189.69900
  severity: fail
  exitcode: 1
  stack: |-
    node:assert:126
      throw new AssertionError(obj);
      ^
    
    AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:
    
    54 !== 109
    
        at Object.<anonymous> (/private/tmp/nix-build-nodejs-20.15.1.drv-0/node-v20.15.1/test/parallel/test-fs-readv-sync.js:37:10)
        at Module._compile (node:internal/modules/cjs/loader:1358:14)
        at Module._extensions..js (node:internal/modules/cjs/loader:1416:10)
        at Module.load (node:internal/modules/cjs/loader:1208:32)
        at Module._load (node:internal/modules/cjs/loader:1024:12)
        at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:174:12)
        at node:internal/main/run_main_module:28:49 {
      generatedMessage: true,
      code: 'ERR_ASSERTION',
      actual: 54,
      expected: 109,
      operator: 'strictEqual'
    }
    
    Node.js v20.15.1
  ...
```
