From: "syhe" <syhe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_22 on darwin
Date: Tue, 30 Jun 2026 10:06:05 +0000
Message-ID: <350410.c4842192787@nixpkgs.nixlore.dev>
In-Reply-To: <350410@nixpkgs.nixlore.dev>
References: <350410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350410#issuecomment-4842192787
X-GitHub-Login: syhe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this on `aarch64-darwin`  in `nixpkgs-unstable` (https://github.com/NixOS/nixpkgs/commit/7a1a64774a5fd0b0cd39ac95d0e170ace8b266a0) for `nodejs-slim` `26.4.0`.

```
$ system_profiler -detailLevel mini SPSoftwareDataType | grep -v "Time since boot"
Software:

    System Software Overview:

      System Version: macOS 26.5.1 (25F80)
      Kernel Version: Darwin 25.5.0
```

```
Failed tests:
out/Release/node /nix/var/nix/b/6mx0khg8g5ydx1zlv2mf78acdq/node-v26.4.0/test/parallel/test-inspector-ip-detection.js
out/Release/node /nix/var/nix/b/6mx0khg8g5ydx1zlv2mf78acdq/node-v26.4.0/test/parallel/test-dgram-udp6-link-local-address.js
make: *** [Makefile:629: test-ci-js] Error 1
```

```
not ok 5366 parallel/test-dgram-udp6-link-local-address
  ---
  duration_ms: 715073.11100
  severity: fail
  exitcode: -15
  stack: |-
    timeout
  ...
```

```
not ok 2096 parallel/test-inspector-ip-detection
  ---
  duration_ms: 130.76800
  severity: fail
  exitcode: 1
  stack: |-
    [test] Testing /json/list
    [err] Debugger listening on ws://0.0.0.0:65262/3533eaac-4399-434c-a388-061fdda4f8cb
    [err] For help, see: https://nodejs.org/learn/getting-started/debugging
    [err]
    Error: socket hang up
        at Socket.socketOnEnd (node:_http_client:631:25)
        at Socket.emit (node:events:521:24)
        at endReadableNT (node:internal/streams/readable:1746:12)
        at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
      code: 'ECONNRESET'
    }
    1
  ...
```

---

[log.txt](https://github.com/user-attachments/files/29501070/log.txt)
