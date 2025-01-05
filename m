From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: fix build with libuv 1.48.0
Date: Sun, 05 Jan 2025 18:43:02 +0000
Message-ID: <371201.c2571716179@nixpkgs.nixlore.dev>
In-Reply-To: <371201@nixpkgs.nixlore.dev>
References: <371201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371201#issuecomment-2571716179
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aduh95 Unfortunately, on `x86_64-darwin`:

```
not ok 2411 parallel/test-runner-complex-dependencies
  ---
  duration_ms: 495.17300
  severity: fail
  exitcode: 1
  stack: |-
    TAP version 13
    # Subtest: test runner watch mode with more complex setup
        # Subtest: should re-run appropriate tests when dependencies change
        not ok 1 - should re-run appropriate tests when dependencies change
          ---
          duration_ms: 249.063667
          location: '/private/tmp/nix-build-nodejs-22.12.0.drv-0/node-v22.12.0/test/parallel/test-runner-complex-dependencies.mjs:37:3'
          failureType: 'cancelledByParent'
          error: 'Promise resolution is still pending but the event loop has already resolved'
          code: 'ERR_TEST_FAILURE'
          stack: |-
            process.emit (node:events:524:28)
          ...
        1..1
    not ok 1 - test runner watch mode with more complex setup
      ---
      duration_ms: 249.356709
      type: 'suite'
      location: '/private/tmp/nix-build-nodejs-22.12.0.drv-0/node-v22.12.0/test/parallel/test-runner-complex-dependencies.mjs:36:1'
      failureType: 'cancelledByParent'
      error: 'Promise resolution is still pending but the event loop has already resolved'
      code: 'ERR_TEST_FAILURE'
      stack: |-
        process.emit (node:events:524:28)
      ...
    1..1
    # tests 1
    # suites 1
    # pass 0
    # fail 0
    # cancelled 1
    # skipped 0
    # todo 0
    # duration_ms 252.832
  ...
```

```
not ok 3194 parallel/test-watch-file-shared-dependency
  ---
  duration_ms: 175.84200
  severity: fail
  exitcode: 1
  stack: |-
    TAP version 13
    # Subtest: watch file with shared dependency
        # Subtest: should not remove shared dependencies when unfiltering an owner
        ok 1 - should not remove shared dependencies when unfiltering an owner
          ---
          duration_ms: 1.625334
          ...
        1..1
    ok 1 - watch file with shared dependency
      ---
      duration_ms: 2.398416
      type: 'suite'
      ...
    1..1
    # Error: Test "should not remove shared dependencies when unfiltering an owner" at test/parallel/test-watch-file-shared-dependency.mjs:35:3 generated asynch>
    # tests 1
    # suites 1
    # pass 1
    # fail 0
    # cancelled 0
    # skipped 0
    # todo 0
    # duration_ms 9.825
  ...
```
