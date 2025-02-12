From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.11 backport] nodejs_22: 22.13.1 -> 22.14.0
Date: Wed, 12 Feb 2025 02:39:10 +0000
Message-ID: <381155.c2652515780@nixpkgs.nixlore.dev>
In-Reply-To: <381155@nixpkgs.nixlore.dev>
References: <381155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381155#issuecomment-2652515780
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPD: nevermind, I think it fails even without this bump.

FYI I'm getting the following failure in `staging`, so I wonder if this should be backported as-is. Was the build attempted on `staging` for this version bump?
```
    # Subtest: conflict resolution
        # Subtest: database.applyChangeset() - SQLITE_CHANGESET_CONFLICT conflict with default behavior (abort)
        ok 1 - database.applyChangeset() - SQLITE_CHANGESET_CONFLICT conflict with default behavior (abort)
          ---
          duration_ms: 1.967981
          ...
        # Subtest: database.applyChangeset() - SQLITE_CHANGESET_CONFLICT conflict handled with SQLITE_CHANGESET_ABORT
        ok 2 - database.applyChangeset() - SQLITE_CHANGESET_CONFLICT conflict handled with SQLITE_CHANGESET_ABORT
          ---
          duration_ms: 1.453216
          ...
        # Subtest: database.applyChangeset() - SQLITE_CHANGESET_DATA conflict handled with SQLITE_CHANGESET_REPLACE
        ok 3 - database.applyChangeset() - SQLITE_CHANGESET_DATA conflict handled with SQLITE_CHANGESET_REPLACE
          ---
          duration_ms: 2.063462
          ...
        # Subtest: database.applyChangeset() - SQLITE_CHANGESET_NOTFOUND conflict with SQLITE_CHANGESET_OMIT
        ok 4 - database.applyChangeset() - SQLITE_CHANGESET_NOTFOUND conflict with SQLITE_CHANGESET_OMIT
          ---
          duration_ms: 1.964622
          ...
        # Subtest: database.applyChangeset() - SQLITE_CHANGESET_FOREIGN_KEY conflict
        not ok 5 - database.applyChangeset() - SQLITE_CHANGESET_FOREIGN_KEY conflict
          ---
          duration_ms: 2.72475
          location: '/build/node-v22.14.0/test/parallel/test-sqlite-session.js:296:3'
          failureType: 'testCodeFailure'
          error: 'constraint failed'
          code: 'ERR_SQLITE_ERROR'
          stack: |-
            TestContext.<anonymous> (/build/node-v22.14.0/test/parallel/test-sqlite-session.js:299:30)
            Test.runInAsyncScope (node:async_hooks:211:14)
            Test.run (node:internal/test_runner/test:979:25)
            Suite.processPendingSubtests (node:internal/test_runner/test:677:18)
            Test.postRun (node:internal/test_runner/test:1090:19)
            Test.run (node:internal/test_runner/test:1018:12)
            process.processTicksAndRejections (node:internal/process/task_queues:105:5)
            async Suite.processPendingSubtests (node:internal/test_runner/test:677:7)
          ...
        # Subtest: database.applyChangeset() - SQLITE_CHANGESET_CONSTRAINT conflict
        ok 6 - database.applyChangeset() - SQLITE_CHANGESET_CONSTRAINT conflict
          ---
          duration_ms: 1.378535
          ...
        # Subtest: conflict resolution handler returns invalid value
        ok 7 - conflict resolution handler returns invalid value
          ---
          duration_ms: 3.62796
          ...
        # Subtest: conflict resolution handler throws
        ok 8 - conflict resolution handler throws
          ---
          duration_ms: 1.323495
          ...
        1..8
[...]
    not ok 6 - conflict resolution
      ---
      duration_ms: 18.210801
      type: 'suite'
      location: '/build/node-v22.14.0/test/parallel/test-sqlite-session.js:130:1'
      failureType: 'subtestsFailed'
      error: '1 subtest failed'
      code: 'ERR_TEST_FAILURE'
      ...

[...]
Failed tests:
out/Release/node --experimental-sqlite /build/node-v22.14.0/test/parallel/test-sqlite-session.js
make: *** [Makefile:581: test-ci-js] Error 1
```
