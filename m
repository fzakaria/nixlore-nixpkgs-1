From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-23.11] gotosocial: 0.14.1 -> 0.14.2
Date: Fri, 15 Mar 2024 03:06:44 +0000
Message-ID: <295584.c1998859121@nixpkgs.nixlore.dev>
In-Reply-To: <295584@nixpkgs.nixlore.dev>
References: <295584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295584#issuecomment-1998859121
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like these test failures might have something to do with building against golang `1.21.8` (what the latest `buildGoModule` in nixpkgs/23.11 is on right now). I can reliably get this validation email test to fail locally on golang 1.21.8 on an x86_64-linux machine. Tests seem to pass cleanly on golang 1.21.4.

Running tests locally with go 1.21.8:
```
$ go version
go version go1.21.8 linux/amd64
$ go test -run=TestValidationTestSuite/TestValidateEmail ./...
--- FAIL: TestValidationTestSuite (0.00s)
    --- FAIL: TestValidationTestSuite/TestValidateEmail (0.00s)
        formvalidation_test.go:147:
                Error Trace:    /home/blake/src/gotosocial/internal/validate/formvalidation_test.go:147
                Error:          Not equal:
                                expected: &errors.errorString{s:"mail: no angle-addr"}
                                actual  : &errors.errorString{s:"mail: missing word in phrase: mail: invalid string"}

                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1,3 +1,3 @@
                                 (*errors.errorString)({
                                - s: (string) (len=19) "mail: no angle-addr"
                                + s: (string) (len=50) "mail: missing word in phrase: mail: invalid string"
                                 })
                Test:           TestValidationTestSuite/TestValidateEmail
FAIL
```
Running tests locally on golang 1.21.4:
```
$ go version
go version go1.21.4 linux/amd64
$ go test -run=TestValidationTestSuite/TestValidateEmail ./...
<SNIP>
ok      github.com/superseriousbusiness/gotosocial/internal/validate    0.007s
```
Going to keep digging and see if I can find any suspicious changes, either in go itself, or in the go derivation. @misuzu Any ideas here?
