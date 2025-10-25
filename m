From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_22 on darwin
Date: Sat, 25 Oct 2025 02:43:03 +0000
Message-ID: <350410.c3445522939@nixpkgs.nixlore.dev>
In-Reply-To: <350410@nixpkgs.nixlore.dev>
References: <350410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350410#issuecomment-3445522939
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this on my ARM MacOS machine now. Reopening.

```
not ok 4060 parallel/test-inspector-ip-detection
  ---
  duration_ms: 75484.82700
  severity: fail
  exitcode: 1
  stack: |-
    [test] Testing /json/list
    [err] Debugger listening on ws://0.0.0.0:57826/567e795e-1faa-43da-b268-0c38df297010
    [err] For help, see: https://nodejs.org/en/docs/inspector
    [err] 
    Error: connect ETIMEDOUT 192.168.90.90:57826
        at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1637:16) {
      errno: -60,
      code: 'ETIMEDOUT',
      syscall: 'connect',
      address: '192.168.90.90',
      port: 57826
    }
    1
  ...
[...]
Failed tests:
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-22.19.0.drv-0/node-v22.19.0/test/parallel/test-inspector-ip-detection.js
make: *** [Makefile:589: test-ci-js] Error 1
```
