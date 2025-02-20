From: "TheMikeyRoss" <TheMikeyRoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bun: upgrade to 1.2
Date: Thu, 20 Feb 2025 14:49:06 +0000
Message-ID: <383668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383668
X-GitHub-Login: TheMikeyRoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I'm getting the error `ReferenceError: Can't find variable: TextEncoderStream` which is preventing me from building my next.js app

Upon some research, bun 1.2 seems to have solved this issue here https://bun.sh/blog/bun-v1.2#textdecoderstream

### Steps to reproduce

1. create a next.js app
2. Use nixpacks 
```
[phases.setup]
nixPkgs = ['bun']
aptPkgs = ['build-essential']

[phases.install]
cmds = ['bun install']

[phases.build]
cmds = ['bun run build']

[start]
cmd = 'bun run start'
```

3. see the error `ReferenceError: Can't find variable: TextEncoderStream` 

### Expected behaviour

There should be no issue while building a next.js app with bun

### Screenshots

_No response_

### Relevant log output

```console

2025-Feb-20 14:34:33.426429
#14 [ 9/11] RUN  bun run build
2025-Feb-20 14:34:33.426429
#14 0.184 $ next build
2025-Feb-20 14:34:33.426429
#14 0.772 unhandledRejection 18586 | function load(scopedContext = {}) {
2025-Feb-20 14:34:33.426429
#14 0.772 18587 |   const context = {};
2025-Feb-20 14:34:33.426429
#14 0.772 18588 |   Object.assign(context, {
2025-Feb-20 14:34:33.426429
#14 0.772 18589 |     TextDecoder,
2025-Feb-20 14:34:33.426429
#14 0.772 18590 |     TextEncoder,
2025-Feb-20 14:34:33.426429
#14 0.772 18591 |     TextEncoderStream,
2025-Feb-20 14:34:33.426429
#14 0.772             ^
2025-Feb-20 14:34:33.426429
#14 0.772 ReferenceError: Can't find variable: TextEncoderStream
2025-Feb-20 14:34:33.426429
#14 0.772       at load (/app/node_modules/next/dist/compiled/@edge-runtime/primitives/load.js:18591:5)
2025-Feb-20 14:34:33.426429
#14 0.772       at /app/node_modules/next/dist/compiled/@edge-runtime/primitives/index.js:5:34
2025-Feb-20 14:34:33.426429
#14 0.772       at /app/node_modules/next/dist/server/require-hook.js:65:28
2025-Feb-20 14:34:33.426429
#14 0.772       at /app/node_modules/next/dist/compiled/@edge-runtime/ponyfill/index.js:2:42
2025-Feb-20 14:34:33.426429
#14 0.772       at /app/node_modules/next/dist/server/require-hook.js:65:28
2025-Feb-20 14:34:33.426429
#14 0.772       at /app/node_modules/next/dist/telemetry/storage.js:20:7
2025-Feb-20 14:34:33.426429
#14 0.772       at /app/node_modules/next/dist/server/require-hook.js:65:28
2025-Feb-20 14:34:33.426429
#14 0.772
2025-Feb-20 14:34:33.426429
#14 0.780 error: script "build" exited with code 1
2025-Feb-20 14:34:33.426429
#14 ERROR: process "/bin/bash -ol pipefail -c bun run build" did not complete successfully: exit code: 1
2025-Feb-20 14:34:33.426429
------
2025-Feb-20 14:34:33.426429
> [ 9/11] RUN  bun run build:
2025-Feb-20 14:34:33.426429
0.772 ReferenceError: Can't find variable: TextEncoderStream
2025-Feb-20 14:34:33.426429
0.772       at load (/app/node_modules/next/dist/compiled/@edge-runtime/primitives/load.js:18591:5)
2025-Feb-20 14:34:33.426429
0.772       at /app/node_modules/next/dist/compiled/@edge-runtime/primitives/index.js:5:34
2025-Feb-20 14:34:33.426429
0.772       at /app/node_modules/next/dist/server/require-hook.js:65:28
2025-Feb-20 14:34:33.426429
0.772       at /app/node_modules/next/dist/compiled/@edge-runtime/ponyfill/index.js:2:42
2025-Feb-20 14:34:33.426429
0.772       at /app/node_modules/next/dist/server/require-hook.js:65:28
2025-Feb-20 14:34:33.426429
0.772       at /app/node_modules/next/dist/telemetry/storage.js:20:7
2025-Feb-20 14:34:33.426429
0.772       at /app/node_modules/next/dist/server/require-hook.js:65:28
2025-Feb-20 14:34:33.426429
0.772
2025-Feb-20 14:34:33.426429
0.780 error: script "build" exited with code 1
2025-Feb-20 14:34:33.426429
------
```

### Additional context

_No response_

### System metadata

I'm using nixpacks

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383668
