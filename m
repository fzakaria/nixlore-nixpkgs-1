From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.05] nodejs_22: re-add patch to fix sandboxed builds using gyp on Darwin
Date: Tue, 17 Jun 2025 08:59:45 +0000
Message-ID: <417453.c2979531600@nixpkgs.nixlore.dev>
In-Reply-To: <417453@nixpkgs.nixlore.dev>
References: <417453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417453#issuecomment-2979531600
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got some test failures on aarch64-darwin.

```
not ok 3239 parallel/test-watch-file-shared-dependency
  ---
  duration_ms: 323.70700
  severity: fail
  exitcode: 1
  stack: |-
    TAP version 13
    # Subtest: watch file with shared dependency
        # Subtest: should not remove shared dependencies when unfiltering an owner
        not ok 1 - should not remove shared dependencies when unfiltering an owner
          ---
          duration_ms: 1.698833
          location: '/private/tmp/nix-build-nodejs-22.14.0.drv-0/node-v22.14.0/test/parallel/test-watch-file-shared-dependency.mjs:33:3'
          failureType: 'uncaughtException'
          error: 'EMFILE: too many open files, watch'
          code: 'EMFILE'
          stack: |-
            FSWatcher._handle.onchange (node:internal/fs/watchers:207:21)
          ...
        1..1
    not ok 1 - watch file with shared dependency
...
Failed tests:
out/Release/node --expose-internals /private/tmp/nix-build-nodejs-22.14.0.drv-0/node-v22.14.0/test/parallel/test-runner-complex-dependencies.mjs
out/Release/node --expose-internals /private/tmp/nix-build-nodejs-22.14.0.drv-0/node-v22.14.0/test/parallel/test-watch-file-shared-dependency.mjs
```

Will rerun with lower concurrency... but it shouldn't be related to this change.
