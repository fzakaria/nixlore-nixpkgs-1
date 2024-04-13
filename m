From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotosocial: 0.14.2 -> 0.15.0
Date: Sat, 13 Apr 2024 21:15:06 +0000
Message-ID: <303321.c2053763130@nixpkgs.nixlore.dev>
In-Reply-To: <303321@nixpkgs.nixlore.dev>
References: <303321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303321#issuecomment-2053763130
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I can get several tests to reliably fail in gotosocial's upstream test suite by running them repeatedly. Like I mentioned before, this seems like a broader issue with how the test suite runs via an in-memory sqlite database, which doesn't have the same concurrency semantics as when gotosocial runs on a real instance with sqlite, and WAL mode enabled.

With gotosocial checked out, you can pretty reliably get the test suite to fail by rerunning a test many times:

```
$ go test ./... -count=100 -run=TestStatusCreateTestSuite/TestProcessReplyToUnthreadedRemoteStatus
```

Leads to many test failures such as:

```
--- FAIL: TestStatusCreateTestSuite (0.90s)
    --- FAIL: TestStatusCreateTestSuite/TestProcessReplyToUnthreadedRemoteStatus (0.90s)
        create_test.go:276:
                Error Trace:    /home/blake/src/gotosocial/internal/processing/status/create_test.go:276
                Error:          Received unexpected error:
                                GetAPIStatus: error converting status: statusToFrontend: error converting status author: AccountToAPIAccountPublic: error counting statuses: database table is locked (262)
                Test:           TestStatusCreateTestSuite/TestProcessReplyToUnthreadedRemoteStatus
        create_test.go:277:
                Error Trace:    /home/blake/src/gotosocial/internal/processing/status/create_test.go:277
                Error:          Expected value not to be nil.
                Test:           TestStatusCreateTestSuite/TestProcessReplyToUnthreadedRemoteStatus
        panic.go:261: test panicked: runtime error: invalid memory address or nil pointer dereference
            goroutine 5830 [running]:
            runtime/debug.Stack()
                /nix/store/vxxlsbznhhkw1sb7qi5wki03d2sihpha-go-1.21.8/share/go/src/runtime/debug/stack.go:24 +0x5e
            github.com/stretchr/testify/suite.failOnPanic(0xc0a0a7cd00, {0x21370a0, 0x3ba7c80})
                /home/blake/src/gotosocial/vendor/github.com/stretchr/testify/suite/suite.go:89 +0x37
            github.com/stretchr/testify/suite.Run.func1.1()
                /home/blake/src/gotosocial/vendor/github.com/stretchr/testify/suite/suite.go:188 +0x25d
            panic({0x21370a0?, 0x3ba7c80?})
                /nix/store/vxxlsbznhhkw1sb7qi5wki03d2sihpha-go-1.21.8/share/go/src/runtime/panic.go:914 +0x21f
            github.com/superseriousbusiness/gotosocial/internal/processing/status_test.(*StatusCreateTestSuite).TestProcessReplyToUnthreadedRemoteStatus(0xc0a5080000)
                /home/blake/src/gotosocial/internal/processing/status/create_test.go:282 +0x22a
            reflect.Value.call({0xc000948880?, 0xc09d8f4a20?, 0xc0a72e1060?}, {0x23f5127, 0x4}, {0xc08f57be70, 0x1, 0xc08f57bd78?})
                /nix/store/vxxlsbznhhkw1sb7qi5wki03d2sihpha-go-1.21.8/share/go/src/reflect/value.go:596 +0xce7
            reflect.Value.Call({0xc000948880?, 0xc09d8f4a20?, 0xc0a5080000?}, {0xc08f57be70?, 0x535fad?, 0x357d5b0?})
                /nix/store/vxxlsbznhhkw1sb7qi5wki03d2sihpha-go-1.21.8/share/go/src/reflect/value.go:380 +0xb9
            github.com/stretchr/testify/suite.Run.func1(0xc0a0a7cd00)
                /home/blake/src/gotosocial/vendor/github.com/stretchr/testify/suite/suite.go:202 +0x467
            testing.tRunner(0xc0a0a7cd00, 0xc09d8cefc0)
                /nix/store/vxxlsbznhhkw1sb7qi5wki03d2sihpha-go-1.21.8/share/go/src/testing/testing.go:1595 +0xff
            created by testing.(*T).Run in goroutine 5829
                /nix/store/vxxlsbznhhkw1sb7qi5wki03d2sihpha-go-1.21.8/share/go/src/testing/testing.go:1648 +0x3ad
```

EDIT: However! I cannot get the tests to fail when running them with an actual sqlite database on the filesystem. This works:

```
GTS_DB_TYPE="sqlite" GTS_DB_ADDRESS="/tmp/test_gotosocial.db" go test ./... -count=100 -run=TestStatusCreateTestSuite/TestProcessReplyToUnthreadedRemoteStatus
```

@misuzu Does it make sense to run our check tests somehow with something temporary on the filesystem? I worry about portability, and state on the machine, but there might be other examples in nixpkgs that do something like this that I'm not aware of.

Will be digging into this more soon on the upstream side.
