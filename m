From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotosocial: 0.14.2 -> 0.15.0
Date: Sun, 14 Apr 2024 11:53:22 +0000
Message-ID: <303321.c2054023417@nixpkgs.nixlore.dev>
In-Reply-To: <303321@nixpkgs.nixlore.dev>
References: <303321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303321#issuecomment-2054023417
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like running the full test suite with a persistent, on-disk sqlite has other issues. Several tests that fail due to state being carried across tests. One example (amongst many):

```
   --- FAIL: TestTokenTestSuite/TestRetrieveClientCredentialsOK (0.99s)
        log.go:148: test panicked: already exists
            goroutine 116 [running]:
            runtime/debug.Stack()
                /nix/store/vxxlsbznhhkw1sb7qi5wki03d2sihpha-go-1.21.8/share/go/src/runtime/debug/stack.go:24 +0x5e
            github.com/stretchr/testify/suite.failOnPanic(0xc002020820, {0x21c7600, 0xc001b88460})
                /home/blake/src/gotosocial/vendor/github.com/stretchr/testify/suite/suite.go:89 +0x37
            github.com/stretchr/testify/suite.Run.func1.1()
                /home/blake/src/gotosocial/vendor/github.com/stretchr/testify/suite/suite.go:188 +0x25d
            panic({0x21c7600?, 0xc001b88460?})
                /nix/store/vxxlsbznhhkw1sb7qi5wki03d2sihpha-go-1.21.8/share/go/src/runtime/panic.go:914 +0x21f
            github.com/superseriousbusiness/gotosocial/internal/log.Panic.func1()
                /home/blake/src/gotosocial/internal/log/log.go:148 +0x25
            github.com/superseriousbusiness/gotosocial/internal/log.Panic({0x0, 0x0}, {0xc000700a20, 0x1, 0x1})
                /home/blake/src/gotosocial/internal/log/log.go:150 +0x117
            github.com/superseriousbusiness/gotosocial/testrig.StandardDBSetup({0x2ac74e8, 0xc00217e960}, 0xc00221b2f0)
                /home/blake/src/gotosocial/testrig/db.go:144 +0x151
            github.com/superseriousbusiness/gotosocial/internal/api/auth_test.(*AuthStandardTestSuite).SetupTest(0xc00020d900)
                /home/blake/src/gotosocial/internal/api/auth/auth_test.go:95 +0x32a
            github.com/stretchr/testify/suite.Run.func1(0xc002020820)
                /home/blake/src/gotosocial/vendor/github.com/stretchr/testify/suite/suite.go:192 +0x1ee
            testing.tRunner(0xc002020820, 0xc000acecf0)
                /nix/store/vxxlsbznhhkw1sb7qi5wki03d2sihpha-go-1.21.8/share/go/src/testing/testing.go:1595 +0xff
            created by testing.(*T).Run in goroutine 59
                /nix/store/vxxlsbznhhkw1sb7qi5wki03d2sihpha-go-1.21.8/share/go/src/testing/testing.go:1648 +0x3ad
```

So we're back to where we started.

@misuzu Are we at the point where we should skip the upstream test suite during derivation build? I have a sneaking suspicion we will continue to play wack-a-mole with flakey tests until we can help the upstream gotosocial team with broader test reliability improvements.
