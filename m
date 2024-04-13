From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotosocial: 0.14.2 -> 0.15.0
Date: Sat, 13 Apr 2024 07:18:20 +0000
Message-ID: <303321.c2053554549@nixpkgs.nixlore.dev>
In-Reply-To: <303321@nixpkgs.nixlore.dev>
References: <303321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303321#issuecomment-2053554549
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like another flaky test
```
ok      github.com/superseriousbusiness/gotosocial/internal/processing/polls    0.385s
timestamp="11/04/2024 15:23:30.311" func=dereferencing.(*Dereferencer).RefreshStatusAsync.func1 level=ERROR msg="error enriching remote status: enrichStatus: error dereferencing http://fossbros-anonymous.io/users/foss_satan/statuses/01FVW7JHQFSFK166WWKR8CBA6M: Dereference: GET request to http://fossbros-anonymous.io/users/foss_satan/statuses/01FVW7JHQFSFK166WWKR8CBA6M failed: status=\"\" body=\"{\"error\":\"404 not found\"}\""
--- FAIL: TestStatusCreateTestSuite (6.56s)
    --- FAIL: TestStatusCreateTestSuite/TestProcessReplyToUnthreadedRemoteStatus (0.88s)
        create_test.go:276: 
                Error Trace:    /build/source/internal/processing/status/create_test.go:276
                Error:          Received unexpected error:
                                GetAPIStatus: error converting status: statusToFrontend: error converting status author: AccountToAPIAccountPublic: error counting statuses: database table is locked (262)
                Test:           TestStatusCreateTestSuite/TestProcessReplyToUnthreadedRemoteStatus
        create_test.go:277: 
                Error Trace:    /build/source/internal/processing/status/create_test.go:277
                Error:          Expected value not to be nil.
                Test:           TestStatusCreateTestSuite/TestProcessReplyToUnthreadedRemoteStatus
        panic.go:261: test panicked: runtime error: invalid memory address or nil pointer dereference
            goroutine 557 [running]:
            runtime/debug.Stack()
                /nix/store/mzg3cka0bbr5jq96ysymwziw74fnk22m-go-1.22.1/share/go/src/runtime/debug/stack.go:24 +0x5e
            github.com/stretchr/testify/suite.failOnPanic(0xc000ed31e0, {0x21caac0, 0x3e7eea0})
                /build/source/vendor/github.com/stretchr/testify/suite/suite.go:89 +0x37
            github.com/stretchr/testify/suite.Run.func1.1()
                /build/source/vendor/github.com/stretchr/testify/suite/suite.go:188 +0x299
            panic({0x21caac0?, 0x3e7eea0?})
                /nix/store/mzg3cka0bbr5jq96ysymwziw74fnk22m-go-1.22.1/share/go/src/runtime/panic.go:770 +0x132
            github.com/superseriousbusiness/gotosocial/internal/processing/status_test.(*StatusCreateTestSuite).TestProcessReplyToUnthreadedRemoteStatus(0xc00026c608)
                /build/source/internal/processing/status/create_test.go:282 +0x20f
            reflect.Value.call({0xc001374000?, 0xc000615ea0?, 0xc009d2eb40?}, {0x2493284, 0x4}, {0xc00c007f28, 0x1, 0x21e1cc0?})
                /nix/store/mzg3cka0bbr5jq96ysymwziw74fnk22m-go-1.22.1/share/go/src/reflect/value.go:596 +0xce5
            reflect.Value.Call({0xc001374000?, 0xc000615ea0?, 0x37d2f50?}, {0xc00c007f28?, 0xf?, 0x0?})
                /nix/store/mzg3cka0bbr5jq96ysymwziw74fnk22m-go-1.22.1/share/go/src/reflect/value.go:380 +0xb9
            github.com/stretchr/testify/suite.Run.func1(0xc000ed31e0)
                /build/source/vendor/github.com/stretchr/testify/suite/suite.go:202 +0x4a5
            testing.tRunner(0xc000ed31e0, 0xc000cb5e60)
                /nix/store/mzg3cka0bbr5jq96ysymwziw74fnk22m-go-1.22.1/share/go/src/testing/testing.go:1689 +0xfb
            created by testing.(*T).Run in goroutine 350
                /nix/store/mzg3cka0bbr5jq96ysymwziw74fnk22m-go-1.22.1/share/go/src/testing/testing.go:1742 +0x390
FAIL
FAIL    github.com/superseriousbusiness/gotosocial/internal/processing/status   9.361s
FAIL
error: builder for '/nix/store/aw52fm9577jdl83zp4gvziadg66nbznj-gotosocial-0.15.0.drv' failed with exit code 1;
```

Builds fine on my machine
```
(finished: must succeed: curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^1$', in 0.06 seconds)
(finished: run the VM test script, in 17.70 seconds)
test script finished in 17.78s
cleanup
kill machine (pid 9)
qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python3.11)
(finished: cleanup, in 0.01 seconds)
kill vlan (pid 7)
/nix/store/frdz9vsrz72gbyk3jxnpndh2ns00gv6n-vm-test-run-gotosocial
```
